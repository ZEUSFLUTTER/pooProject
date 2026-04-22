package controller;

import entities.Evenement;
import service.EvenementService;
import jakarta.annotation.PostConstruct;
import jakarta.faces.context.FacesContext;
import jakarta.faces.view.ViewScoped;
import jakarta.inject.Inject;
import jakarta.inject.Named;
import lombok.Data;
import java.io.Serializable;
import java.util.List;
import java.util.stream.Collectors;

/**
 * Controller pour la page d'accueil publique (index.xhtml).
 * Charge les événements réels depuis la base de données.
 */
@Named("indexController")
@ViewScoped
@Data
public class IndexController implements Serializable {

    private static final long serialVersionUID = 1L;

    @Inject
    private EvenementService evenementService;

    @Inject
    private AuthController authController;

    private List<Evenement> evenements;
    private List<Evenement> evenementsAffiches;
    private String rechercheTexte;

    // Événement sélectionné pour détail/achat
    private Evenement evenementDetail;

    @PostConstruct
    public void init() {
        chargerEvenements();
    }

    private void chargerEvenements() {
        evenements = evenementService.trouverTous();
        evenementsAffiches = evenements;
    }

    public void rechercher() {
        if (rechercheTexte == null || rechercheTexte.trim().isEmpty()) {
            evenementsAffiches = evenements;
            return;
        }
        String kw = rechercheTexte.toLowerCase().trim();
        evenementsAffiches = evenements.stream()
            .filter(e -> e.getTitre().toLowerCase().contains(kw)
                      || e.getLieu().toLowerCase().contains(kw)
                      || (e.getDescription() != null && e.getDescription().toLowerCase().contains(kw)))
            .collect(Collectors.toList());
    }

    public String voirDetails(Evenement event) {
        FacesContext.getCurrentInstance()
            .getExternalContext().getSessionMap().put("evenementDetail", event);
        // Si connecté en tant que client -> page d'achat
        if (authController.getUtilisateurConnecte() != null &&
            authController.getUtilisateurConnecte().getRole() == entities.Personne.Role.CLIENT) {
            return "acheter_billet?faces-redirect=true";
        }
        return "detail_evenement?faces-redirect=true";
    }

    /** Icône PrimeIcons selon le type d'événement. */
    public String getIcone(Evenement e) {
        if (e.getTypeEvenement() == null) return "pi pi-calendar";
        switch (e.getTypeEvenement()) {
            case CONCERT:     return "pi pi-volume-up";
            case CONFERENCE:  return "pi pi-desktop";
            case FESTIVAL:    return "pi pi-star";
            case SPORT:       return "pi pi-flag";
            case ETUDE:       return "pi pi-book";
            default:          return "pi pi-calendar";
        }
    }
}
