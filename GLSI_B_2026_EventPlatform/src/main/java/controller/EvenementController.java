package controller;

import entities.Evenement;
import entities.Organisateur;
import service.EvenementService;
import jakarta.annotation.PostConstruct;
import jakarta.faces.view.ViewScoped;
import jakarta.inject.Inject;
import jakarta.inject.Named;
import java.io.Serializable;
import java.util.List;
import java.util.Date;

/**
 * Contrôleur pour la gestion des événements par l'admin
 */
@Named("evenementController")
@ViewScoped
public class EvenementController implements Serializable {

    @Inject
    private EvenementService evenementService;

    @Inject
    private AuthController authController;

    @Inject
    private SecurityHelper securityHelper;

    // Propriétés pour la création/modification d'événement
    private Evenement nouvelEvenement;
    private Evenement evenementSelectionne;
    private List<Evenement> evenements;
    private String message;
    private boolean modeCreation = true;

    @PostConstruct
    public void init() {
        // SÉCURITÉ : Vérifier que l'utilisateur est ORGANISATEUR
        if (!securityHelper.isOrganisateur()) {
            securityHelper.redirectToUnauthorized();
            return;
        }
        
        nouvelEvenement = new Evenement();
        chargerEvenements();
    }

    /**
     * Charge tous les événements
     */
    public void chargerEvenements() {
        try {
            evenements = evenementService.trouverTousEvenements();
        } catch (Exception e) {
            message = "Erreur lors du chargement des événements: " + e.getMessage();
        }
    }

    /**
     * Prépare la création d'un nouvel événement
     */
    public void preparerCreation() {
        modeCreation = true;
        nouvelEvenement = new Evenement();
        nouvelEvenement.setDateCreation(new Date());
        message = null;
    }

    /**
     * Prépare la modification d'un événement
     */
    public void preparerModification(Evenement evenement) {
        modeCreation = false;
        evenementSelectionne = evenement;
        nouvelEvenement = new Evenement();
        nouvelEvenement.setId(evenement.getId());
        nouvelEvenement.setTitre(evenement.getTitre());
        nouvelEvenement.setDescription(evenement.getDescription());
        nouvelEvenement.setDateEvenement(evenement.getDateEvenement());
        nouvelEvenement.setLieu(evenement.getLieu());
        nouvelEvenement.setPrixTicket(evenement.getPrixTicket());
        nouvelEvenement.setNombreTicketsTotal(evenement.getNombreTicketsTotal());
        nouvelEvenement.setStatut(evenement.getStatut());
        nouvelEvenement.setOrganisateur(evenement.getOrganisateur());
        message = null;
    }

    /**
     * Sauvegarde un événement (création ou modification)
     */
    public void sauvegarderEvenement() {
        try {
            if (modeCreation) {
                // Créer un nouvel événement
                nouvelEvenement.setOrganisateur((Organisateur) authController.getUtilisateurConnecte());
                evenementService.creerEvenement(nouvelEvenement);
                message = "Événement créé avec succès !";
            } else {
                // Modifier un événement existant
                nouvelEvenement.setDateModification(new Date());
                evenementService.mettreAJourEvenement(nouvelEvenement);
                message = "Événement modifié avec succès !";
            }

            chargerEvenements();
            preparerCreation();

        } catch (Exception e) {
            message = "Erreur lors de la sauvegarde: " + e.getMessage();
        }
    }

    /**
     * Publie un événement
     */
    public void publierEvenement(Evenement evenement) {
        try {
            evenementService.publierEvenement(evenement.getId());
            message = "Événement publié avec succès !";
            chargerEvenements();
        } catch (Exception e) {
            message = "Erreur lors de la publication: " + e.getMessage();
        }
    }

    /**
     * Annule un événement
     */
    public void annulerEvenement(Evenement evenement) {
        try {
            evenementService.annulerEvenement(evenement.getId());
            message = "Événement annulé avec succès !";
            chargerEvenements();
        } catch (Exception e) {
            message = "Erreur lors de l'annulation: " + e.getMessage();
        }
    }

    /**
     * Supprime un événement
     */
    public void supprimerEvenement(Evenement evenement) {
        try {
            evenementService.supprimerEvenement(evenement.getId());
            message = "Événement supprimé avec succès !";
            chargerEvenements();
        } catch (Exception e) {
            message = "Erreur lors de la suppression: " + e.getMessage();
        }
    }

    // Getters et Setters
    public Evenement getNouvelEvenement() {
        return nouvelEvenement;
    }

    public void setNouvelEvenement(Evenement nouvelEvenement) {
        this.nouvelEvenement = nouvelEvenement;
    }

    public Evenement getEvenementSelectionne() {
        return evenementSelectionne;
    }

    public void setEvenementSelectionne(Evenement evenementSelectionne) {
        this.evenementSelectionne = evenementSelectionne;
    }

    public List<Evenement> getEvenements() {
        return evenements;
    }

    public void setEvenements(List<Evenement> evenements) {
        this.evenements = evenements;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public boolean isModeCreation() {
        return modeCreation;
    }

    public void setModeCreation(boolean modeCreation) {
        this.modeCreation = modeCreation;
    }
}