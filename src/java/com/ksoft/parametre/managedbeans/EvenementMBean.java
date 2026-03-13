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
 * <p>
 * Couvre le CRUD complet d'un événement par un organisateur,
 * ainsi que l'action de publication qui génère les billets.
 *
 * @author projet-glsi3
 * @ViewScoped : le bean vit le temps que l'utilisateur reste sur la page.
 * C'est le scope adapté pour les formulaires avec tableau de sélection.
 */
@ManagedBean
@ViewScoped
public class EvenementMBean implements Serializable {

    private static final long serialVersionUID = 1L;

    @EJB
    private EvenementServiceBeanLocal evenementService;

    @EJB
    private PersonneServiceBeanLocal personneService;

    /**
     * Formulaire lié aux champs de la page (création et modification).
     */
    private Evenement formEvenement;

    /**
     * Ligne sélectionnée dans le tableau de la page.
     */
    private Evenement selectedEvenement;

    /**
     * Liste affichée dans le tableau.
     */
    private List<Evenement> listeEvenements = new ArrayList<>();

    /**
     * Liste des organisateurs pour le menu déroulant du formulaire.
     */
    private List<Organisateur> listeOrganisateurs = new ArrayList<>();

    /**
     * Constructeur : initialise les objets pour éviter les NullPointerException
     * dans les champs du formulaire JSF avant tout chargement.
     */
    public EvenementMBean() {
        formEvenement = new Evenement();
        selectedEvenement = new Evenement();
    }

    /**
     * Appelé automatiquement après l'injection des EJB.
     * Charge la liste des organisateurs pour le menu déroulant.
     */
    @PostConstruct
    public void init() {
        chargerOrganisateurs();
    }

    /**
     * Charge la liste des organisateurs depuis la base.
     * Appelé à l'init et après chaque modification d'organisateur.
     */
    private void chargerOrganisateurs() {
        listeOrganisateurs.clear();
        // On filtre les Personne pour ne récupérer que les Organisateurs
        personneService.selectionnerTout().forEach(p -> {
            if (p instanceof Organisateur) {
                listeOrganisateurs.add((Organisateur) p);
            }
        });
    }

    /**
     * Appelé quand l'utilisateur clique sur une ligne du tableau.
     * Charge la ligne dans le formulaire pour modification.
     */
    public void onRowSelect() {
        if (selectedEvenement != null && selectedEvenement.getId() != null) {
            formEvenement = selectedEvenement;
        }
    }

    /**
     * Réinitialise le formulaire pour une nouvelle saisie.
     * Appelé par le bouton "Nouveau" de la page.
     */
    public void nouveau() {
        formEvenement = new Evenement();
        selectedEvenement = new Evenement();
    }

    /**
     * Enregistre ou met à jour un événement selon l'état du formulaire.
     * <p>
     * Si l'événement a déjà un id → modification.
     * Sinon → création.
     */
    public void enregistrer() {
        MessageBean messageBean = new MessageBean();

        try {
            if (formEvenement.getId() != null) {
                // Modification d'un événement existant
                evenementService.modifier(formEvenement);
                messageBean.addMessageSucces("Événement modifié avec succès.");
            } else {
                // Création d'un nouvel événement
                evenementService.ajouter(formEvenement);
                messageBean.addMessageSucces("Événement créé avec succès.");
            }

            // Réinitialisation du formulaire après succès
            formEvenement = new Evenement();
            selectedEvenement = new Evenement();

        } catch (Exception e) {
            messageBean.addErrorMessage("Erreur lors de l'enregistrement : " + e.getMessage());
        }
    }

    /**
     * Affiche la boîte de dialogue de confirmation avant suppression.
     * Utilise PrimeFaces via OmniFaces Ajax.
     */
    public void confirmSupprimer() {
        Ajax.oncomplete("PF('confirmSupprimerEvenement').show()");
    }

    /**
     * Supprime l'événement sélectionné après confirmation.
     * Un événement publié ne peut pas être supprimé (protection métier).
     */
    public void supprimer() {
        MessageBean messageBean = new MessageBean();

        if (selectedEvenement == null || selectedEvenement.getId() == null) {
            messageBean.addMessageWarn("Aucun événement sélectionné.");
            return;
        }

        if (selectedEvenement.isPublie()) {
            messageBean.addMessageWarn(
                    "Impossible de supprimer un événement déjà publié.");
            return;
        }

        try {
            evenementService.supprimer(selectedEvenement.getId());
            messageBean.addMessageSucces("Événement supprimé avec succès.");
            formEvenement = new Evenement();
            selectedEvenement = new Evenement();
        } catch (Exception e) {
            messageBean.addErrorMessage("Erreur lors de la suppression : " + e.getMessage());
        }
    }

    /**
     * Publie l'événement sélectionné et génère ses billets.
     * Délègue à EvenementService.publierEvenement() qui gère
     * la transaction et la génération des QR codes.
     */
    public void publier() {
        MessageBean messageBean = new MessageBean();

        if (selectedEvenement == null || selectedEvenement.getId() == null) {
            messageBean.addMessageWarn("Aucun événement sélectionné.");
            return;
        }

        try {
            evenementService.publierEvenement(selectedEvenement.getId());
            messageBean.addMessageSucces(
                    "Événement publié. " + selectedEvenement.getCapacite()
                            + " billets générés.");
            // Recharge la ligne pour refléter publie=true dans le tableau
            selectedEvenement = evenementService.selectionner(
                    selectedEvenement.getId());
        } catch (IllegalStateException e) {
            messageBean.addMessageWarn(e.getMessage());
        } catch (Exception e) {
            messageBean.addErrorMessage("Erreur lors de la publication : " + e.getMessage());
        }
    }

    // --- Getters & Setters ---

    /**
     * Getter de la liste : interroge la base à chaque rendu JSF.
     * Pattern identique à DepartementMBean du projet existant.
     */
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