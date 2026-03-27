package controller;

import entities.Evenement;
import service.EvenementService;
import jakarta.annotation.PostConstruct;
import jakarta.faces.application.FacesMessage;
import jakarta.faces.context.FacesContext;
import jakarta.faces.view.ViewScoped;
import jakarta.inject.Inject;
import jakarta.inject.Named;
import lombok.Data;
import java.io.Serializable;
import java.util.List;

@Named("manageEventsController")
@ViewScoped
@Data
public class ManageEventsController implements Serializable {

    private static final long serialVersionUID = 1L;

    @Inject
    private EvenementService evenementService;

    @Inject
    private AuthController authController;

    private List<Evenement> evenements;

    private Evenement evenementSelectionne;

    @PostConstruct
    public void init() {
        if (authController.getUtilisateurConnecte() != null && authController.getUtilisateurConnecte().getId() != null) {
            evenements = evenementService.trouverEvenementsParOrganisateur(authController.getUtilisateurConnecte().getId());
        }
    }

    public void sauvegarderModification() {
        try {
            if (evenementSelectionne != null) {
                evenementService.mettreAJour(evenementSelectionne);
                FacesContext.getCurrentInstance().addMessage(null, 
                    new FacesMessage(FacesMessage.SEVERITY_INFO, "Succès", "L'événement " + evenementSelectionne.getTitre() + " a été mis à jour."));
                // Rafraîchir la liste
                evenements = evenementService.trouverEvenementsParOrganisateur(authController.getUtilisateurConnecte().getId());
            }
        } catch (Exception e) {
            String errorMsg = e.getMessage() != null ? e.getMessage() : e.toString();
            FacesContext.getCurrentInstance().addMessage(null, 
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Erreur de mise à jour: " + errorMsg));
        }
    }
    
    /**
     * Fournit la date courante pour les comparaisons dans la vue
     */
    public java.util.Date getCurrentDate() {
        return new java.util.Date();
    }
}
