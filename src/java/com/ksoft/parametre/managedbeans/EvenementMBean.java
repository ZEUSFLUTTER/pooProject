package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.parametre.entities.Evenement;
import com.ksoft.parametre.entities.Organisateur;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.annotation.PostConstruct;
import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.ViewScoped;

import org.omnifaces.util.Ajax;
import com.ksoft.parametre.services.EvenementServiceBeanLocal;
import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Managed Bean JSF pour la gestion des événements.
 *
 * @author projet-glsi3
 */
@ManagedBean
@ViewScoped
public class EvenementMBean implements Serializable {

    private static final long serialVersionUID = 1L;

    @EJB
    private EvenementServiceBeanLocal evenementService;

    @EJB
    private PersonneServiceBeanLocal personneService;

    private Evenement formEvenement;
    private Evenement selectedEvenement;
    private List<Evenement> listeEvenements = new ArrayList<>();
    private List<Organisateur> listeOrganisateurs = new ArrayList<>();

    public EvenementMBean() {
        formEvenement = new Evenement();
        selectedEvenement = new Evenement();
    }

    @PostConstruct
    public void init() {
        chargerOrganisateurs();
    }

    private void chargerOrganisateurs() {
        listeOrganisateurs.clear();
        personneService.selectionnerTout().forEach(p -> {
            if (p instanceof Organisateur) {
                listeOrganisateurs.add((Organisateur) p);
            }
        });
    }

    /**
     * Charge selectedEvenement dans formEvenement pour modification.
     * Appelé par le bouton Modifier via actionListener après
     * que f:setPropertyActionListener a rempli selectedEvenement.
     */
    public void onRowSelect() {
        if (selectedEvenement != null && selectedEvenement.getId() != null) {
            formEvenement = selectedEvenement;
        }
    }

    public void nouveau() {
        formEvenement = new Evenement();
        selectedEvenement = new Evenement();
    }

    public void enregistrer() {
        MessageBean messageBean = new MessageBean();
        try {
            if (formEvenement.getId() != null) {
                evenementService.modifier(formEvenement);
                messageBean.addMessageSucces("Evenement modifie avec succes.");
            } else {
                evenementService.ajouter(formEvenement);
                messageBean.addMessageSucces("Evenement cree avec succes.");
            }
            formEvenement = new Evenement();
            selectedEvenement = new Evenement();
            chargerOrganisateurs();
        } catch (Exception e) {
            Throwable cause = e;
            while (cause.getCause() != null) {
                cause = cause.getCause();
            }
            messageBean.addErrorMessage("Erreur : " + cause.getMessage());
        }
    }

    public void confirmSupprimer() {
        Ajax.oncomplete("PF('confirmSupprimerEvenement').show()");
    }

    public void supprimer() {
        MessageBean messageBean = new MessageBean();
        if (selectedEvenement == null || selectedEvenement.getId() == null) {
            messageBean.addMessageWarn("Aucun evenement selectionne.");
            return;
        }
        if (selectedEvenement.isPublie()) {
            messageBean.addMessageWarn("Impossible de supprimer un evenement deja publie.");
            return;
        }
        try {
            evenementService.supprimer(selectedEvenement.getId());
            messageBean.addMessageSucces("Evenement supprime avec succes.");
            formEvenement = new Evenement();
            selectedEvenement = new Evenement();
        } catch (Exception e) {
            messageBean.addErrorMessage("Erreur lors de la suppression.");
        }
    }

    public void publier() {
        MessageBean messageBean = new MessageBean();
        if (selectedEvenement == null || selectedEvenement.getId() == null) {
            messageBean.addMessageWarn("Aucun evenement selectionne.");
            return;
        }
        try {
            evenementService.publierEvenement(selectedEvenement.getId());
            messageBean.addMessageSucces(
                    "Evenement publie. " + selectedEvenement.getCapacite() + " billets generes.");
            selectedEvenement = evenementService.selectionner(selectedEvenement.getId());
        } catch (IllegalStateException e) {
            messageBean.addMessageWarn(e.getMessage());
        } catch (Exception e) {
            Throwable cause = e;
            while (cause.getCause() != null) {
                cause = cause.getCause();
            }
            messageBean.addErrorMessage("Erreur lors de la publication : " + cause.getMessage());
        }
    }

    // --- Getters & Setters ---

    public List<Evenement> getListeEvenements() {
        listeEvenements = evenementService.selectionnerTout();
        return listeEvenements;
    }

    public void setListeEvenements(List<Evenement> listeEvenements) {
        this.listeEvenements = listeEvenements;
    }

    public Evenement getFormEvenement() {
        return formEvenement;
    }

    public void setFormEvenement(Evenement formEvenement) {
        this.formEvenement = formEvenement;
    }

    public Evenement getSelectedEvenement() {
        return selectedEvenement;
    }

    public void setSelectedEvenement(Evenement selectedEvenement) {
        this.selectedEvenement = selectedEvenement;
    }

    public List<Organisateur> getListeOrganisateurs() {
        return listeOrganisateurs;
    }

    public void setListeOrganisateurs(List<Organisateur> listeOrganisateurs) {
        this.listeOrganisateurs = listeOrganisateurs;
    }
}