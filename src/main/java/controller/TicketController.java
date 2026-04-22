package controller;

import entities.Client;
import entities.Evenement;
import entities.Personne;
import entities.Ticket;
import service.EvenementService;
import jakarta.annotation.PostConstruct;
import jakarta.faces.application.FacesMessage;
import jakarta.faces.context.FacesContext;
import jakarta.faces.view.ViewScoped;
import jakarta.inject.Inject;
import jakarta.inject.Named;
import lombok.Data;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 * Contrôleur JSF pour la billetterie client :
 *   - Achat de billets
 *   - Affichage des billets + QR codes
 *   - Validation QR manuelle (organisateur / employé)
 *
 * CORRECTION CDI : @ViewScoped ne peut pas injecter directement un bean @SessionScoped
 * via @Inject en Jakarta EE 10 quand on récupère la valeur dans @PostConstruct.
 * On passe par FacesContext.getCurrentInstance() pour lire la session de façon sûre.
 */
@Named("ticketController")
@ViewScoped
@Data
public class TicketController implements Serializable {

    private static final long serialVersionUID = 1L;

    @Inject
    private EvenementService evenementService;

    /* NOTE : AuthController est @SessionScoped — l'injection @Inject dans un
       @ViewScoped est légale mais on ne l'appelle qu'en action, jamais dans
       @PostConstruct (qui peut tourner avant que la session soit pleinement
       initialisée après un redirect). */
    @Inject
    private AuthController authController;

    // ---- Données page client ----
    private List<Ticket>    mesTickets          = new ArrayList<>();
    private Ticket          ticketSelectionne;
    private int             nbBilletsValides    = 0;
    private String          prochainEvenement   = "—";

    // ---- Données pour achat ----
    private List<Evenement> evenementsDisponibles = new ArrayList<>();
    private Long            evenementChoisiId;
    private String          typeTicketChoisi    = "";

    // ---- Validation QR (organisateur / employé) ----
    private String  contenuQRSaisi;
    private String  resultatValidation;
    private boolean validationOK  = false;
    private boolean validationFaite = false;

    @PostConstruct
    public void init() {
        Personne user = getUser();
        if (user == null) return;

        if (user.getRole() == Personne.Role.CLIENT) {
            chargerMesTickets();
            chargerEvenementsDisponibles();
        }
        // ORGANISATEUR et EMPLOYE : rien à précharger, page scan
    }

    // ---- Utilitaire : récupérer l'utilisateur courant de façon sûre ----
    private Personne getUser() {
        try {
            return authController.getUtilisateurConnecte();
        } catch (Exception e) {
            return null;
        }
    }

    // ---- Chargement billets ----
    public void chargerMesTickets() {
        Personne user = getUser();
        if (user == null || user.getId() == null) {
            mesTickets = new ArrayList<>();
            return;
        }
        try {
            mesTickets = evenementService.trouverTicketsParClient(user.getId());
            if (mesTickets == null) mesTickets = new ArrayList<>();

            // Calculer les KPIs sans stream lambda (compatibilité EL JSF)
            nbBilletsValides = 0;
            for (Ticket t : mesTickets) {
                if (!t.isEstUtilise()) nbBilletsValides++;
            }
            if (!mesTickets.isEmpty()) {
                prochainEvenement = mesTickets.get(0).getEvenement().getTitre();
            } else {
                prochainEvenement = "Aucun billet";
            }
        } catch (Exception e) {
            System.err.println("Erreur chargement tickets : " + e.getMessage());
            mesTickets = new ArrayList<>();
        }
    }

    private void chargerEvenementsDisponibles() {
        try {
            evenementsDisponibles = evenementService.trouverTous();
            if (evenementsDisponibles == null) evenementsDisponibles = new ArrayList<>();
        } catch (Exception e) {
            evenementsDisponibles = new ArrayList<>();
        }
    }

    // ---- Achat de billet ----
    public String acheter() {
        Personne user = getUser();
        if (user == null) {
            addError("Vous devez être connecté.");
            return null;
        }
        if (!(user instanceof Client)) {
            addError("Seul un client peut acheter un billet.");
            return null;
        }
        if (evenementChoisiId == null) {
            addError("Veuillez sélectionner un événement.");
            return null;
        }
        if (typeTicketChoisi == null || typeTicketChoisi.isEmpty()) {
            addError("Veuillez choisir un type de billet.");
            return null;
        }

        try {
            Ticket.TypeTicket type = Ticket.TypeTicket.valueOf(typeTicketChoisi);
            Ticket ticket = evenementService.acheterTicket(
                evenementChoisiId, type, (Client) user);

            addInfo("Billet acheté avec succès ! Référence : " + ticket.getReference());
            chargerMesTickets();
            evenementChoisiId = null;
            typeTicketChoisi = "";
            return null; // Rester sur la page, le tableau se met à jour

        } catch (IllegalStateException e) {
            addError(e.getMessage());
        } catch (Exception e) {
            addError("Erreur lors de l'achat : " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    // ---- Sélectionner un ticket pour afficher son QR ----
    public void selectionnerTicket(Ticket t) {
        this.ticketSelectionne = t;
    }

    // ---- Achat depuis la page détail (événement passé en paramètre) ----
    public String acheterDepuisDetail(Long evenementId) {
        this.evenementChoisiId = evenementId;
        return acheter();
    }

    /**
     * Compte les places disponibles pour un événement et un type donné.
     * Utilisé dans acheter_billet.xhtml via EL.
     * @param evenementId ID de l'événement
     * @param type        "STANDARD" ou "VIP" (String pour compatibilité EL)
     */
    public long compterDisponibles(Long evenementId, String type) {
        if (evenementId == null || type == null) return 0;
        try {
            return evenementService.compterTicketsDisponibles(
                evenementId, Ticket.TypeTicket.valueOf(type));
        } catch (Exception e) {
            return 0;
        }
    }

    // ---- Nombre de places disponibles (utilisé dans dashboard_client + acheter_billet) ----
    public long placesStandardDisponibles() {
        Long eid = resolveEvenementId();
        if (eid == null) return 0;
        return evenementService.compterTicketsDisponibles(eid, Ticket.TypeTicket.STANDARD);
    }

    public long placesVIPDisponibles() {
        Long eid = resolveEvenementId();
        if (eid == null) return 0;
        return evenementService.compterTicketsDisponibles(eid, Ticket.TypeTicket.VIP);
    }

    /**
     * Résout l'ID de l'événement à utiliser :
     *  1. Depuis evenementChoisiId (dropdown dashboard_client)
     *  2. Sinon depuis sessionScope.evenementDetail (page acheter_billet)
     */
    private Long resolveEvenementId() {
        if (evenementChoisiId != null) return evenementChoisiId;
        try {
            Object detail = FacesContext.getCurrentInstance()
                .getExternalContext().getSessionMap().get("evenementDetail");
            if (detail instanceof entities.Evenement) {
                return ((entities.Evenement) detail).getId();
            }
        } catch (Exception ignored) {}
        return null;
    }

    // ---- Validation QR (organisateur / employé) ----
    public void validerQR() {
        resultatValidation = null;
        validationOK  = false;
        validationFaite = false;

        if (contenuQRSaisi == null || contenuQRSaisi.trim().isEmpty()) {
            addError("Veuillez saisir ou coller le contenu du QR code.");
            return;
        }

        try {
            String res = evenementService.validerQR(contenuQRSaisi.trim());
            validationFaite = true;

            if (res.startsWith("OK:")) {
                validationOK = true;
                String[] parts = res.substring(3).split("\\|");
                resultatValidation =
                    "VALIDE — Événement : " + (parts.length > 0 ? parts[0] : "?")
                    + " | Titulaire : " + (parts.length > 1 ? parts[1] : "?")
                    + " | Type : " + (parts.length > 2 ? parts[2] : "?");
            } else {
                validationOK = false;
                resultatValidation = "REFUSÉ — " + res;
            }
        } catch (Exception e) {
            validationFaite = true;
            validationOK = false;
            resultatValidation = "Erreur système : " + e.getMessage();
        }
        contenuQRSaisi = "";
    }

    // ---- Helpers UI ----
    private void addInfo(String msg) {
        FacesContext.getCurrentInstance().addMessage(null,
            new FacesMessage(FacesMessage.SEVERITY_INFO, "Succès", msg));
    }

    private void addError(String msg) {
        FacesContext.getCurrentInstance().addMessage(null,
            new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", msg));
    }

    public Ticket.TypeTicket[] getTypesTicket() {
        return Ticket.TypeTicket.values();
    }
}
