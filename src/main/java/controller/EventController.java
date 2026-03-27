package controller;

import entities.Evenement;
import entities.Organisateur;
import service.EvenementService;
import jakarta.annotation.PostConstruct;
import jakarta.faces.application.FacesMessage;
import jakarta.faces.context.FacesContext;
import jakarta.faces.view.ViewScoped;
import jakarta.inject.Inject;
import jakarta.inject.Named;
import lombok.Data;
import java.io.Serializable;

@Named("eventController")
@ViewScoped
@Data
public class EventController implements Serializable {

    private static final long serialVersionUID = 1L;

    @Inject
    private EvenementService evenementService;

    @Inject
    private AuthController authController;

    private Evenement evenement;

    @PostConstruct
    public void init() {
        evenement = new Evenement();
    }

    public String creerEvenement() {
        try {
            // Set Organisateur from logged-in user
            if (authController.getUtilisateurConnecte() instanceof Organisateur) {
                evenement.setOrganisateur((Organisateur) authController.getUtilisateurConnecte());
            } else {
                FacesContext.getCurrentInstance().addMessage(null, 
                    new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Seul un organisateur peut créer un événement."));
                return null;
            }

            // Call service
            evenementService.creerEvenementAvecTickets(evenement);

            FacesContext.getCurrentInstance().getExternalContext().getFlash().setKeepMessages(true);
            FacesContext.getCurrentInstance().addMessage(null, 
                new FacesMessage(FacesMessage.SEVERITY_INFO, "Succès", "L'événement " + evenement.getTitre() + " a été créé !"));
            
            // Redirect to list events
            return "mes_evenements?faces-redirect=true";

        } catch (Exception e) {
            e.printStackTrace();
            String errorMsg = e.getMessage() != null ? e.getMessage() : e.toString();
            FacesContext.getCurrentInstance().addMessage(null, 
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Erreur lors de la création: " + errorMsg));
            return null;
        }
    }

    public Evenement.TypeEvenement[] getTypesEvenement() {
        return Evenement.TypeEvenement.values();
    }
}
