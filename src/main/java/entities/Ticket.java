package entities;

import java.io.Serializable;
import java.util.Date;
import java.util.UUID;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.Lob;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Entité Ticket — représente un billet physique/numérique.
 * Chaque ticket est lié à un Evenement et à un Client (acheteur).
 * Le QR code PNG est stocké en BLOB et encodable en Base64 pour l'affichage JSF.
 */
@Entity
@Table(name = "ticket")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Ticket implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** Référence unique lisible — affichée sur le billet. */
    @Column(nullable = false, unique = true, length = 100)
    private String reference;

    @ManyToOne(optional = false)
    @JoinColumn(name = "evenement_id", nullable = false)
    private Evenement evenement;

    /** Client qui a acheté ce ticket. Null si non encore vendu. */
    @ManyToOne
    @JoinColumn(name = "client_id")
    private Client client;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private TypeTicket typeTicket;

    @Column(nullable = false)
    private double prix;

    @Column(nullable = false)
    private boolean estVendu = false;

    /** Horodatage de l'achat — null si non vendu. */
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "date_achat")
    private Date dateAchat;

    /** Image PNG du QR code (BLOB). Générée à l'achat. */
    @Lob
    @Column(name = "qr_code_data")
    private byte[] qrCodeData;

    /** Statut de validation à l'entrée de l'événement. */
    @Column(name = "est_utilise", nullable = false)
    private boolean estUtilise = false;

    /** Horodatage du scan à l'entrée. */
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "date_utilisation")
    private Date dateUtilisation;

    @PrePersist
    protected void onCreate() {
        if (reference == null || reference.isEmpty()) {
            // Format : EVT-XXXXXXXXXXXX (12 chars hex majuscules)
            reference = "EVT-" + UUID.randomUUID()
                .toString().replace("-", "").toUpperCase().substring(0, 12);
        }
    }

    /** Renvoie le QR code en Base64 pour affichage inline dans les XHTML. */
    public String getQrCodeBase64() {
        if (qrCodeData == null || qrCodeData.length == 0) return "";
        return java.util.Base64.getEncoder().encodeToString(qrCodeData);
    }

    public enum TypeTicket {
        STANDARD, VIP
    }
}
