package services.impl;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.QRCodeWriter;
import dao.BilletDAO;
import dao.ReservationDAO;
import entities.Billet;
import entities.Client;
import entities.Reservation;
import entities.StatutReservation;
import jakarta.ejb.Stateless;
import jakarta.inject.Inject;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.security.SecureRandom;
import java.util.Base64;
import java.util.Date;
import java.util.List;
import javax.imageio.ImageIO;
import services.ReservationService;

@Stateless
public class ReservationServiceImpl implements ReservationService {

    @Inject
    private ReservationDAO reservationDAO;

    @Inject
    private BilletDAO billetDAO;

    @PersistenceContext(unitName = "EventGestPU")
    private EntityManager em;

    @Override
    public Reservation acheterBillet(Integer clientId, Integer billetId, Integer quantite) {
        Billet billet = billetDAO.trouver(billetId);
        if (billet == null) {
            throw new RuntimeException("Billet introuvable.");
        }
        if (billet.getNbPlacesRestantes() < quantite) {
            throw new RuntimeException("Pas assez de places disponibles. Restantes : " + billet.getNbPlacesRestantes());
        }

        Client client = em.find(Client.class, clientId);
        if (client == null) {
            throw new RuntimeException("Client introuvable.");
        }

        // Décrémenter les places
        billet.setNbPlacesRestantes(billet.getNbPlacesRestantes() - quantite);
        billetDAO.modifier(billet);

        // Créer la réservation
        Reservation reservation = new Reservation();
        reservation.setClient(client);
        reservation.setBillet(billet);
        reservation.setQuantite(quantite);
        reservation.setMontantTotal(billet.getPrix() * quantite);
        reservation.setDateReservation(new Date());
        reservation.setStatut(StatutReservation.CONFIRMEE);

        reservationDAO.ajouter(reservation);

        return reservation;
    }

public Reservation reserverBillet(Integer clientId, Integer billetId, Integer quantite) {
    // 1️⃣ récupérer le billet
    Billet billet = billetDAO.trouver(billetId);
    if (billet == null) {
        throw new RuntimeException("Billet introuvable.");
    }

    if (billet.getNbPlacesRestantes() < quantite) {
        throw new RuntimeException("Pas assez de places disponibles. Restantes : " + billet.getNbPlacesRestantes());
    }

    // 2️⃣ récupérer le client
    Client client = em.find(Client.class, clientId);
    if (client == null) {
        throw new RuntimeException("Client introuvable.");
    }

    // 3️⃣ bloquer les places
    billet.setNbPlacesRestantes(billet.getNbPlacesRestantes() - quantite);
    billetDAO.modifier(billet);

    // 4️⃣ créer la réservation
    Reservation reservation = new Reservation();
    reservation.setClient(client);
    reservation.setBillet(billet);
    reservation.setQuantite(quantite);
    reservation.setMontantTotal(billet.getPrix() * quantite);
    reservation.setDateReservation(new Date());
    reservation.setStatut(StatutReservation.EN_ATTENTE);

    // 5️⃣ définir la date d'expiration (+7 jours)
    Date expiration = new Date(System.currentTimeMillis() + 7L * 24 * 60 * 60 * 1000);
    reservation.setDateExpiration(expiration);

    // 6️⃣ générer un numéro de reçu
SecureRandom random = new SecureRandom();
String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
StringBuilder sb = new StringBuilder();
for (int i = 0; i < 8; i++) {
    sb.append(chars.charAt(random.nextInt(chars.length())));
}
reservation.setNumeroRecu("REC-" + sb.toString());

// 7️⃣ persister
    reservationDAO.ajouter(reservation);

    return reservation;
}

public String genererQRCode(Reservation r) {
    try {
        String contenu = r.getNumeroRecu();

        QRCodeWriter writer = new QRCodeWriter();
        BitMatrix matrix = writer.encode(contenu, BarcodeFormat.QR_CODE, 200, 200);

        BufferedImage image = new BufferedImage(200, 200, BufferedImage.TYPE_INT_RGB);

        for (int x = 0; x < 200; x++) {
            for (int y = 0; y < 200; y++) {
                image.setRGB(x, y, matrix.get(x, y) ? 0x000000 : 0xFFFFFF);
            }
        }

        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        ImageIO.write(image, "png", baos);

        return Base64.getEncoder().encodeToString(baos.toByteArray());

    } catch (Exception e) {
        throw new RuntimeException("Erreur génération QR Code");
    }
}

    
    @Override
    public Reservation trouver(Integer id) {
        return reservationDAO.trouver(id);
    }

    @Override
    public Reservation trouverParNumeroRecu(String numeroRecu) {
        return reservationDAO.trouverParNumeroRecu(numeroRecu);
    }

    @Override
    public List<Reservation> listerParClient(Integer clientId) {
        return reservationDAO.listerParClient(clientId);
    }

    @Override
    public List<Reservation> listerTout() {
        return reservationDAO.listerTout();
    }
    
    @Override
    public void payerReservation(Integer reservationId) {
        Reservation reservation = reservationDAO.trouver(reservationId);
        if (reservation == null) {
            throw new RuntimeException("Reservation introuvable.");
        }
        
        if (reservation.getStatut() == StatutReservation.CONFIRMEE) {
            throw new RuntimeException("Cette reservation est deja payee.");
        }
        
        if (reservation.getStatut() == StatutReservation.ANNULEE || reservation.getStatut() == StatutReservation.REMBOURSEE) {
            throw new RuntimeException("Cette reservation ne peut pas etre payee (statut : " + reservation.getStatut() + ").");
        }
        
        // Verifier si la reservation n'est pas expiree
        if (reservation.getDateExpiration() != null && reservation.getDateExpiration().before(new Date())) {
            // Liberer les places
            Billet billet = reservation.getBillet();
            billet.setNbPlacesRestantes(billet.getNbPlacesRestantes() + reservation.getQuantite());
            billetDAO.modifier(billet);
            
            // Annuler la reservation
            reservation.setStatut(StatutReservation.ANNULEE);
            reservationDAO.modifier(reservation);
            
            throw new RuntimeException("Cette reservation a expire. Les places ont ete liberees.");
        }
        
        // Confirmer le paiement
        reservation.setStatut(StatutReservation.CONFIRMEE);
        reservationDAO.modifier(reservation);
    }
}
