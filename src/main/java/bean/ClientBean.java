package bean;

import entities.Billet;
import entities.Client;
import entities.Evenement;
import entities.Notification;
import entities.Personne;
import entities.Reservation;
import jakarta.annotation.PostConstruct;
import jakarta.faces.application.FacesMessage;
import jakarta.faces.context.FacesContext;
import jakarta.faces.model.SelectItem;
import jakarta.faces.view.ViewScoped;
import jakarta.inject.Inject;
import jakarta.inject.Named;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import services.BilletService;
import services.ClientService;
import services.EvenementService;
import services.NotificationService;
import services.ReservationService;
import com.google.zxing.BarcodeFormat;
import com.google.zxing.qrcode.QRCodeWriter;
import com.google.zxing.common.BitMatrix;

import javax.imageio.ImageIO;
import java.io.ByteArrayOutputStream;
import java.util.Base64;
import java.awt.image.BufferedImage;

@Named("clientBean")
@ViewScoped
public class ClientBean implements Serializable {
    
    @Inject
    private ClientService service;

    @Inject
    private EvenementService evenementService;

    @Inject
    private BilletService billetService;

    @Inject
    private ReservationService reservationService;

    @Inject
    private NotificationService notificationService;

    private Client client;
    private List<Client> listeClients;
    private String motCle;

    // Espace client
    private Client clientSelectionne;
    private List<Evenement> evenementsPublies;
    private List<Billet> billetsDisponibles;
    private List<Reservation> reservationsClient;
    
    private Integer evenementId;
    private Integer billetId;
    private Integer quantite = 1;

    private Reservation derniereReservation;
    private boolean afficherRecu = false;

    // Notifications
    private List<Notification> notificationsClient;
    private long nbNotificationsNonLues = 0;
    
    private String qrCodeBase64;

public String getQrCodeBase64() {
    return qrCodeBase64;
}


    @PostConstruct
    public void init() {
        preparerNouveau();
        chargerClients();
    }

    public void preparerNouveau() {
        client = new Client();
        client.setPersonne(new Personne()); 
    }

    public void chargerClients() {
        listeClients = service.lister();
    }
    
    public void rechercherClients() {
        if (motCle == null || motCle.trim().isEmpty()) {
            chargerClients();
        } else {
            listeClients = service.rechercher(motCle);
        }
    }
    
    public void ajouter() {
        try {
            if (client.getId() == null) {
                service.ajouter(client);
                FacesContext.getCurrentInstance().addMessage(null, 
                    new FacesMessage(FacesMessage.SEVERITY_INFO, "Succes", "Client enregistre avec succes."));
            } else {
                service.modifier(client);
                FacesContext.getCurrentInstance().addMessage(null, 
                    new FacesMessage(FacesMessage.SEVERITY_INFO, "Succes", "Client mis a jour."));
            }
            preparerNouveau();
            this.motCle = null; 
            chargerClients();
        } catch (Exception e) {
            FacesContext.getCurrentInstance().addMessage(null, 
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Erreur : " + e.getMessage()));
        }
    }

    public void supprimer(int id) {
        try {
            service.supprimer(id);
            FacesContext.getCurrentInstance().addMessage(null, 
                new FacesMessage(FacesMessage.SEVERITY_INFO, "Succes", "Client supprime."));
            if (clientSelectionne != null && clientSelectionne.getId() != null && clientSelectionne.getId().equals(id)) {
                fermerEspaceClient();
            }
            rechercherClients(); 
        } catch (Exception e) {
            FacesContext.getCurrentInstance().addMessage(null, 
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Impossible de supprimer."));
        }
    }
    
    public void modifier(Client c) {
       this.client = c;
       if (this.client.getPersonne() == null) {
           this.client.setPersonne(new Personne());
       }
    }

    
    // ESPACE CLIENT
  

    public void ouvrirEspaceClient(Client c) {
        this.clientSelectionne = c;
        this.evenementsPublies = evenementService.listerPublies();
        this.reservationsClient = reservationService.listerParClient(c.getId());
        this.billetsDisponibles = null;
        this.evenementId = null;
        this.billetId = null;
        this.quantite = 1;
        this.afficherRecu = false;
        this.derniereReservation = null;
        // Charger les notifications
        this.notificationsClient = notificationService.listerParClient(c.getId());
        this.nbNotificationsNonLues = notificationService.compterNonLues(c.getId());
    }

    public void fermerEspaceClient() {
        this.clientSelectionne = null;
        this.evenementsPublies = null;
        this.reservationsClient = null;
        this.billetsDisponibles = null;
        this.afficherRecu = false;
        this.derniereReservation = null;
        this.notificationsClient = null;
        this.nbNotificationsNonLues = 0;
    }

//    public void chargerBillets() {
//        if (evenementId != null) {
//            billetsDisponibles = billetService.listerDisponibles(evenementId);
//        } else {
//            billetsDisponibles = null;
//        }
//        billetId = null;
//    }
    
    public void genererQRCode(Reservation r) {
        try {
            String contenu = r.getNumeroRecu();

            QRCodeWriter qrCodeWriter = new QRCodeWriter();
            BitMatrix bitMatrix = qrCodeWriter.encode(contenu, BarcodeFormat.QR_CODE, 200, 200);

            BufferedImage image = new BufferedImage(200, 200, BufferedImage.TYPE_INT_RGB);

            for (int x = 0; x < 200; x++) {
                for (int y = 0; y < 200; y++) {
                    image.setRGB(x, y, bitMatrix.get(x, y) ? 0x000000 : 0xFFFFFF);
                }
            }
            
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            ImageIO.write(image, "png", baos);
            byte[] bytes = baos.toByteArray();

            qrCodeBase64 = Base64.getEncoder().encodeToString(bytes);

        } catch (Exception e) {
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Impossible de generer le QR Code"));
        }
    }
    
    public void chargerBillets() {
    if (evenementId != null) {
        billetsDisponibles = billetService.listerDisponibles(evenementId);
        if (billetsDisponibles.isEmpty()) {
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_WARN, "Info", "Aucun billet disponible pour cet événement."));
        }
    } else {
        billetsDisponibles = null;
    }
    billetId = null;
}
    
    

    public void acheterBillet() {
        try {
            if (clientSelectionne == null) {
                FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Aucun client selectionne."));
                return;
            }
            if (evenementId == null) {
                FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Veuillez selectionner un evenement."));
                return;
            }
            if (billetId == null) {
                FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Veuillez selectionner un type de billet."));
                return;
            }
            if (quantite == null || quantite < 1) {
                FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "La quantite doit etre au moins 1."));
                return;
            }

            derniereReservation = reservationService.acheterBillet(clientSelectionne.getId(), billetId, quantite);
            afficherRecu = true;
            genererQRCode(derniereReservation);

            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_INFO, "Succes",
                    "Paiement confirme ! Recu : " + derniereReservation.getNumeroRecu()));

            // Rafraichir
            evenementsPublies = evenementService.listerPublies();
            reservationsClient = reservationService.listerParClient(clientSelectionne.getId());
            if (evenementId != null) {
                billetsDisponibles = billetService.listerDisponibles(evenementId);
            }

        } catch (Exception e) {
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", e.getMessage()));
            afficherRecu = false;
        }
    }
    
    public void reserverBillet() {
    try {
        if (clientSelectionne == null) {
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Aucun client sélectionné."));
            return;
        }
        if (evenementId == null) {
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Veuillez sélectionner un événement."));
            return;
        }
        if (billetId == null) {
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Veuillez sélectionner un type de billet."));
            return;
        }
        if (quantite == null || quantite < 1) {
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "La quantité doit être au moins 1."));
            return;
        }

        // Appel à la méthode réservation
        derniereReservation = reservationService.reserverBillet(clientSelectionne.getId(), billetId, quantite);
        afficherRecu = true;
        genererQRCode(derniereReservation);

        FacesContext.getCurrentInstance().addMessage(null,
            new FacesMessage(FacesMessage.SEVERITY_INFO, "Succès",
                "Réservation enregistrée ! Votre numéro de reçu : " + derniereReservation.getNumeroRecu()
                + " (valable 7 jours pour paiement)"));

        // Rafraîchir les données
        evenementsPublies = evenementService.listerPublies();
        reservationsClient = reservationService.listerParClient(clientSelectionne.getId());
        if (evenementId != null) {
            billetsDisponibles = billetService.listerDisponibles(evenementId);
        }

    } catch (Exception e) {
        FacesContext.getCurrentInstance().addMessage(null,
            new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", e.getMessage()));
        afficherRecu = false;
    }
}

    public void voirRecu(Reservation r) {
        this.derniereReservation = r;
        this.afficherRecu = true;
        // Generer le QR code automatiquement
        genererQRCode(r);
    }

    public void fermerRecu() {
        this.afficherRecu = false;
        this.derniereReservation = null;
        this.qrCodeBase64 = null;
    }
    
    public void payerReservation(Reservation r) {
        try {
            if (r == null || r.getId() == null) {
                FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", "Reservation invalide."));
                return;
            }
            
            // Appeler le service pour payer la reservation
            reservationService.payerReservation(r.getId());
            
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_INFO, "Succes", 
                    "Paiement effectue avec succes ! Reservation confirmee."));
            
            // Rafraichir les reservations
            if (clientSelectionne != null) {
                reservationsClient = reservationService.listerParClient(clientSelectionne.getId());
            }
            
        } catch (Exception e) {
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Erreur", e.getMessage()));
        }
    }
    
    
    

    // =============================================
    // SELECTITEMS pour les menus deroulants JSF
    // =============================================

    public List<SelectItem> getEvenementItems() {
        List<SelectItem> items = new ArrayList<>();
        if (evenementsPublies != null) {
            for (Evenement ev : evenementsPublies) {
                items.add(new SelectItem(ev.getId(), ev.getTitre() + " (" + ev.getPlacesRestantes() + " places)"));
            }
        }
        return items;
    }

    public List<SelectItem> getBilletItems() {
        List<SelectItem> items = new ArrayList<>();
        if (billetsDisponibles != null) {
            for (Billet b : billetsDisponibles) {
                String prixFormate = String.format("%,.0f", b.getPrix());
                items.add(new SelectItem(b.getId(), b.getTypeBillet() + " - " + prixFormate + " FCFA (" + b.getNbPlacesRestantes() + " dispo)"));
            }
        }
        return items;
    }

    // =============================================
    // GETTERS & SETTERS
    // =============================================

    public List<Client> getListe() { return listeClients; }
    public Client getClient() { return client; }
    public void setClient(Client client) { this.client = client; }
    public String getMotCle() { return motCle; }
    public void setMotCle(String motCle) { this.motCle = motCle; }

    public Client getClientSelectionne() { return clientSelectionne; }
    public List<Evenement> getEvenementsPublies() { return evenementsPublies; }
    public List<Billet> getBilletsDisponibles() { return billetsDisponibles; }
    public List<Reservation> getReservationsClient() { return reservationsClient; }

    public Integer getEvenementId() { return evenementId; }
    public void setEvenementId(Integer id) { this.evenementId = id; }
    public Integer getBilletId() { return billetId; }
    public void setBilletId(Integer id) { this.billetId = id; }
    public Integer getQuantite() { return quantite; }
    public void setQuantite(Integer q) { this.quantite = q; }

    public Reservation getDerniereReservation() { return derniereReservation; }
    public boolean isAfficherRecu() { return afficherRecu; }

    // --- Notifications ---

    public void marquerNotificationsLues() {
        if (clientSelectionne != null) {
            notificationService.marquerToutesCommeLues(clientSelectionne.getId());
            this.notificationsClient = notificationService.listerParClient(clientSelectionne.getId());
            this.nbNotificationsNonLues = 0;
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_INFO, "Info", "Toutes les notifications ont ete marquees comme lues."));
        }
    }

    public List<Notification> getNotificationsClient() { return notificationsClient; }
    public long getNbNotificationsNonLues() { return nbNotificationsNonLues; }
}