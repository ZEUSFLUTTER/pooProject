package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.parametre.entities.Organisateur;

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
 * Accessible depuis le back-office du gérant.
 * Permet de créer, modifier, supprimer et lister les organisateurs
 * qui pourront ensuite créer des événements sur la plateforme.
 *
 * @author projet-glsi3
 */
@ManagedBean
@ViewScoped
public class OrganisateurMBean implements Serializable {

    private static final long serialVersionUID = 1L;

    @EJB
    private PersonneServiceBeanLocal personneService;

    /**
     * Formulaire lié aux champs de la page.
     */
    private Organisateur formOrganisateur;

    /**
     * Ligne sélectionnée dans le tableau.
     */
    private Organisateur selectedOrganisateur;

    /**
     * Liste affichée dans le tableau.
     */
    private List<Organisateur> listeOrganisateurs = new ArrayList<>();

    public OrganisateurMBean() {
        formOrganisateur = new Organisateur();
        selectedOrganisateur = new Organisateur();
    }

    @PostConstruct
    public void init() {
        // Rien à précharger ici, la liste est chargée via le getter.
    }

    /**
     * Synchronise le formulaire avec la ligne cliquée dans le tableau.
     */
    public void onRowSelect() {
        if (selectedOrganisateur != null && selectedOrganisateur.getId() != null) {
            formOrganisateur = selectedOrganisateur;
        }
    }

    /**
     * Vide le formulaire pour une nouvelle saisie.
     */
    public void nouveau() {
        formOrganisateur = new Organisateur();
        selectedOrganisateur = new Organisateur();
    }

    /**
     * Crée ou met à jour un organisateur.
     * <p>
     * Avant création, vérifie qu'aucun compte n'existe déjà avec le même email
     * pour éviter les doublons (l'email est unique en base).
     */
    public void enregistrer() {
        MessageBean messageBean = new MessageBean();

        try {
            if (formOrganisateur.getId() != null) {
                // Modification
                personneService.modifier(formOrganisateur);
                messageBean.addMessageSucces("Organisateur modifié avec succès.");
            } else {
                // Vérification doublon email avant création
                if (personneService.findByEmail(formOrganisateur.getEmail()) != null) {
                    messageBean.addMessageWarn(
                            "Un compte existe déjà avec l'email : "
                                    + formOrganisateur.getEmail());
                    return;
                }
                personneService.inscrireOrganisateur(formOrganisateur);
                messageBean.addMessageSucces("Organisateur créé avec succès.");
            }

            formOrganisateur = new Organisateur();
            selectedOrganisateur = new Organisateur();

        } catch (Exception e) {
            messageBean.addErrorMessage("Erreur : " + e.getMessage());
        }
    }

    /**
     * Affiche la boîte de dialogue de confirmation avant suppression.
     */
    public void confirmSupprimer() {
        Ajax.oncomplete("PF('confirmSupprimerOrganisateur').show()");
    }

    /**
     * Supprime l'organisateur sélectionné.
     * <p>
     * Note : si l'organisateur a des événements en base, EclipseLink
     * lèvera une exception (CascadeType.ALL supprimera aussi ses événements).
     * Le message d'erreur informe l'utilisateur dans ce cas.
     */
    public void supprimer() {
        MessageBean messageBean = new MessageBean();

        if (selectedOrganisateur == null || selectedOrganisateur.getId() == null) {
            messageBean.addMessageWarn("Aucun organisateur sélectionné.");
            return;
        }

        try {
            personneService.supprimer(selectedOrganisateur.getId());
            messageBean.addMessageSucces("Organisateur supprimé avec succès.");
            formOrganisateur = new Organisateur();
            selectedOrganisateur = new Organisateur();
        } catch (Exception e) {
            messageBean.addErrorMessage(
                    "Impossible de supprimer cet organisateur. "
                            + "Il possède peut-être des événements en cours.");
        }
    }

    // --- Getters & Setters ---

    /**
     * Filtre les Personne pour ne retourner que les Organisateurs.
     * Interroge la base à chaque rendu JSF.
     */
    public List<Organisateur> getListeOrganisateurs() {
        listeOrganisateurs.clear();
        personneService.selectionnerTout().forEach(p -> {
            if (p instanceof Organisateur) {
                listeOrganisateurs.add((Organisateur) p);
            }
        });
        return listeOrganisateurs;
    }

    public void setListeOrganisateurs(List<Organisateur> listeOrganisateurs) {
        this.listeOrganisateurs = listeOrganisateurs;
    }

    public Organisateur getFormOrganisateur() {
        return formOrganisateur;
    }

    public void setFormOrganisateur(Organisateur formOrganisateur) {
        this.formOrganisateur = formOrganisateur;
    }

    public Organisateur getSelectedOrganisateur() {
        return selectedOrganisateur;
    }

    public void setSelectedOrganisateur(Organisateur selectedOrganisateur) {
        this.selectedOrganisateur = selectedOrganisateur;
    }
}