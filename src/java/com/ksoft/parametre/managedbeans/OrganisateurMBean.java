package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.utils.MarketUtils;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.annotation.PostConstruct;
import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.ViewScoped;

import org.omnifaces.util.Ajax;
import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Managed Bean JSF pour la gestion des organisateurs.
 * <p>
 * ViewScoped : le bean est conservé tant que l'utilisateur reste sur la même
 * vue (même page sans navigation). Détruit au premier faces-redirect ou
 * changement de page.
 *
 * @author projet-glsi3
 */
@ManagedBean
@ViewScoped
public class OrganisateurMBean implements Serializable {

    private static final long serialVersionUID = 1L;

    @EJB
    private PersonneServiceBeanLocal personneService;

    private Organisateur formOrganisateur;
    private Organisateur selectedOrganisateur;

    /**
     * Liste chargée une seule fois dans @PostConstruct puis rafraîchie
     * explicitement après chaque opération (enregistrer, supprimer).
     * Ne jamais faire d'appel service dans un getter JSF : cela provoque
     * des requêtes en boucle pendant le rendu du composant.
     */
    private List<Organisateur> listeOrganisateurs = new ArrayList<>();

    /**
     * Mot de passe en clair saisi dans le formulaire.
     * Jamais stocké dans l'entité directement — hashé avant persistance.
     */
    private String motDePasse;

    public OrganisateurMBean() {
        formOrganisateur = new Organisateur();
        selectedOrganisateur = new Organisateur();
    }

    /**
     * Chargement initial de la liste au moment de la création du bean.
     * Appelé automatiquement par JSF après injection des EJB.
     */
    @PostConstruct
    public void init() {
        chargerListe();
    }

    /**
     * Recharge la liste des organisateurs depuis la base.
     * Appelé après chaque opération CUD pour maintenir la cohérence de l'affichage.
     */
    private void chargerListe() {
        listeOrganisateurs = personneService.findAllOrganisateurs();
    }

    /**
     * Charge selectedOrganisateur dans formOrganisateur pour modification.
     * Appelé via actionListener après que f:setPropertyActionListener
     * a rempli selectedOrganisateur.
     */
    public void onRowSelect() {
        if (selectedOrganisateur != null && selectedOrganisateur.getId() != null) {
            formOrganisateur = selectedOrganisateur;
        }
    }

    /**
     * Réinitialise le formulaire pour une création.
     */
    public void nouveau() {
        formOrganisateur = new Organisateur();
        selectedOrganisateur = new Organisateur();
        motDePasse = null;
    }

    /**
     * Crée ou met à jour un organisateur.
     * Hash le mot de passe avant persistance via SHA-256 (MarketUtils.codeCrypter).
     * Recharge la liste après succès pour refléter les changements dans le tableau.
     */
    public void enregistrer() {
        MessageBean messageBean = new MessageBean();
        try {
            if (formOrganisateur.getId() != null) {
                // Modification : met à jour le mot de passe seulement si un nouveau est saisi
                if (motDePasse != null && !motDePasse.trim().isEmpty()) {
                    formOrganisateur.setPasswordHash(MarketUtils.codeCrypter(motDePasse));
                }
                personneService.modifier(formOrganisateur);
                messageBean.addMessageSucces("Organisateur modifie avec succes.");
            } else {
                // Création : vérification doublon email avant persistance
                if (personneService.findByEmail(formOrganisateur.getEmail()) != null) {
                    messageBean.addMessageWarn(
                            "Un compte existe deja avec l'email : " + formOrganisateur.getEmail());
                    return;
                }
                if (motDePasse != null && !motDePasse.trim().isEmpty()) {
                    formOrganisateur.setPasswordHash(MarketUtils.codeCrypter(motDePasse));
                }
                personneService.inscrireOrganisateur(formOrganisateur);
                messageBean.addMessageSucces("Organisateur cree avec succes.");
            }
            // Réinitialisation du formulaire et rechargement de la liste
            formOrganisateur = new Organisateur();
            selectedOrganisateur = new Organisateur();
            motDePasse = null;
            chargerListe();
        } catch (Exception e) {
            Throwable cause = e;
            while (cause.getCause() != null) {
                cause = cause.getCause();
            }
            messageBean.addErrorMessage("Erreur : " + cause.getMessage());
        }
    }

    /**
     * Affiche la dialog de confirmation de suppression via PrimeFaces widget.
     */
    public void confirmSupprimer() {
        Ajax.oncomplete("PF('confirmSupprimerOrganisateur').show()");
    }

    /**
     * Supprime l'organisateur sélectionné après confirmation.
     * Recharge la liste si la suppression réussit.
     */
    public void supprimer() {
        MessageBean messageBean = new MessageBean();
        if (selectedOrganisateur == null || selectedOrganisateur.getId() == null) {
            messageBean.addMessageWarn("Aucun organisateur selectionne.");
            return;
        }
        try {
            personneService.supprimer(selectedOrganisateur.getId());
            messageBean.addMessageSucces("Organisateur supprime avec succes.");
            formOrganisateur = new Organisateur();
            selectedOrganisateur = new Organisateur();
            chargerListe();
        } catch (Exception e) {
            messageBean.addErrorMessage(
                    "Impossible de supprimer. Il possede peut-etre des evenements.");
        }
    }

    // --- Getters & Setters ---

    /**
     * Retourne la liste déjà chargée en mémoire.
     * Ne fait PAS d'appel service — la liste est chargée dans @PostConstruct
     * et rechargée explicitement après chaque CUD.
     */
    public List<Organisateur> getListeOrganisateurs() {
        return listeOrganisateurs;
    }

    public void setListeOrganisateurs(List<Organisateur> l) {
        this.listeOrganisateurs = l;
    }

    public Organisateur getFormOrganisateur() {
        return formOrganisateur;
    }

    public void setFormOrganisateur(Organisateur o) {
        this.formOrganisateur = o;
    }

    public Organisateur getSelectedOrganisateur() {
        return selectedOrganisateur;
    }

    public void setSelectedOrganisateur(Organisateur o) {
        this.selectedOrganisateur = o;
    }

    public String getMotDePasse() {
        return motDePasse;
    }

    public void setMotDePasse(String motDePasse) {
        this.motDePasse = motDePasse;
    }
}