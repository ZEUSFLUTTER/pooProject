package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.utils.MarketUtils;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.ViewScoped;

import org.omnifaces.util.Ajax;
import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Managed Bean JSF pour la gestion des organisateurs.
 * Portée ViewScoped : le bean est recréé à chaque nouvelle vue.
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
    private String motDePasse;

    public OrganisateurMBean() {
        formOrganisateur = new Organisateur();
        selectedOrganisateur = new Organisateur();
    }

    /**
     * Charge l'organisateur sélectionné dans le formulaire pour modification.
     */
    public void onRowSelect() {
        if (selectedOrganisateur != null && selectedOrganisateur.getId() != null) {
            formOrganisateur = selectedOrganisateur;
        }
    }

    /**
     * Réinitialise le formulaire pour la création d'un nouvel organisateur.
     */
    public void nouveau() {
        formOrganisateur = new Organisateur();
        selectedOrganisateur = new Organisateur();
        motDePasse = null;
    }

    /**
     * Enregistre ou met à jour l'organisateur selon la présence d'un id.
     * En modification, le mot de passe n'est mis à jour que s'il est renseigné.
     */
    public void enregistrer() {
        MessageBean messageBean = new MessageBean();
        try {
            if (formOrganisateur.getId() != null) {
                if (motDePasse != null && !motDePasse.trim().isEmpty()) {
                    formOrganisateur.setPasswordHash(MarketUtils.codeCrypter(motDePasse));
                }
                personneService.modifier(formOrganisateur);
                messageBean.addMessageSucces("Organisateur modifie avec succes.");
            } else {
                if (personneService.findByEmail(formOrganisateur.getEmail()) != null) {
                    messageBean.addMessageWarn(
                            "Un compte existe deja avec l'email : "
                                    + formOrganisateur.getEmail());
                    return;
                }
                if (motDePasse != null && !motDePasse.trim().isEmpty()) {
                    formOrganisateur.setPasswordHash(MarketUtils.codeCrypter(motDePasse));
                }
                personneService.inscrireOrganisateur(formOrganisateur);
                messageBean.addMessageSucces("Organisateur cree avec succes.");
            }
            formOrganisateur = new Organisateur();
            selectedOrganisateur = new Organisateur();
            motDePasse = null;
        } catch (Exception e) {
            Throwable cause = e;
            while (cause.getCause() != null) {
                cause = cause.getCause();
            }
            messageBean.addErrorMessage("Erreur : " + cause.getMessage());
        }
    }

    /**
     * Affiche la boîte de confirmation de suppression.
     */
    public void confirmSupprimer() {
        Ajax.oncomplete("PF('confirmSupprimerOrganisateur').show()");
    }

    /**
     * Supprime l'organisateur sélectionné.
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
        } catch (Exception e) {
            messageBean.addErrorMessage("Impossible de supprimer.");
        }
    }

    /**
     * Retourne la liste des organisateurs depuis le service.
     * Appelé directement par JSF à chaque rendu du dataTable.
     */
    public List<Organisateur> getListeOrganisateurs() {
        List<Organisateur> liste = personneService.findAllOrganisateurs();
        if (liste != null && !liste.isEmpty()) {
            System.err.println("[DEBUG] type réel : "
                    + liste.get(0).getClass().getName()
                    + " | firstname=" + liste.get(0).getFirstname());
        }
        return liste;
    }

    // --- Getters & Setters ---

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