package com.ksoft.parametre.entities;

import java.io.Serializable;
import java.util.Date;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 * Représente un billet d'entrée pour un événement.
 * <p>
 * Un billet est lié à un Evenement (obligatoire) et peut être acheté
 * par un Client (nullable tant qu'il n'est pas vendu).
 * <p>
 * Cardinalités du diagramme :
 * - Evenement 1 ---- 1..* Billet  (un billet appartient à exactement un événement)
 * - Client 0..1 ---- 0..* Billet  (relation "Acheter" : un billet peut n'avoir aucun acheteur)
 * <p>
 * Le QR code est stocké sous forme de chaîne unique (UUID ou hash) qui
 * sera encodée en image QR code côté présentation.
 *
 * @author projet-glsi3
 */
@Entity
@Table(name = "billet")
@NamedQueries({
        @NamedQuery(name = "Billet.findAll",
                query = "SELECT b FROM Billet b"),
        @NamedQuery(name = "Billet.findDisponibles",
                query = "SELECT b FROM Billet b WHERE b.buyer IS NULL"),
        @NamedQuery(name = "Billet.findByEvenement",
                query = "SELECT b FROM Billet b WHERE b.evenement.id = :evenementId"),
        @NamedQuery(name = "Billet.findByClient",
                query = "SELECT b FROM Billet b WHERE b.buyer.id = :clientId"),
        @NamedQuery(name = "Billet.findByQrCode",
                query = "SELECT b FROM Billet b WHERE b.qrCodeToken = :token")
})
public class Billet implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    /**
     * Prix effectif payé au moment de l'achat (peut différer de
     * l'événement si une promo a été appliquée).
     * Stocké en centimes pour éviter les imprécisions flottantes.
     */
    @Column(name = "prix_paye", nullable = false)
    private int prixPaye;

    /**
     * Token unique utilisé pour générer le QR code.
     * Généré à la création du billet (UUID recommandé).
     * Unique en base pour garantir l'authenticité à la vérification.
     */
    @NotNull
    @Size(min = 1, max = 255)
    @Column(name = "qr_code_token", nullable = false, unique = true, length = 255)
    private String qrCodeToken;

    /**
     * Date et heure de l'achat. Null si le billet n'a pas encore été acheté.
     */
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "date_achat")
    private Date dateAchat;

    /**
     * L'événement auquel ce billet donne accès. Obligatoire.
     * Clé étrangère : evenement_id dans la table billet.
     */
    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "evenement_id", nullable = false)
    private Evenement evenement;

    /**
     * L'acheteur du billet. Nullable : un billet peut être créé
     * sans acheteur (billet disponible à la vente).
     * Clé étrangère : buyer_id dans la table billet.
     */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "buyer_id", nullable = true)
    private Client buyer;

    /**
     * Constructeur par défaut requis par JPA.
     */
    public Billet() {
    }

    /**
     * Constructeur pour créer un billet disponible (pas encore acheté).
     *
     * @param evenement   l'événement associé
     * @param prixPaye    prix unitaire (copié depuis l'événement au moment de la création)
     * @param qrCodeToken token unique pour le QR code (UUID)
     */
    public Billet(Evenement evenement, int prixPaye, String qrCodeToken) {
        this.evenement = evenement;
        this.prixPaye = prixPaye;
        this.qrCodeToken = qrCodeToken;
    }

    /**
     * Indique si ce billet a déjà été acheté.
     *
     * @return true si un acheteur est associé
     */
    public boolean isAchete() {
        return this.buyer != null;
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        Billet other = (Billet) obj;
        return this.id != null && this.id.equals(other.id);
    }

    @Override
    public int hashCode() {
        return id != null ? id.hashCode() : 0;
    }

    @Override
    public String toString() {
        return "Billet{id=" + id + ", evenement=" + evenement + ", achete=" + isAchete() + "}";
    }

    // --- Getters & Setters ---

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public int getPrixPaye() {
        return prixPaye;
    }

    public void setPrixPaye(int prixPaye) {
        this.prixPaye = prixPaye;
    }

    public String getQrCodeToken() {
        return qrCodeToken;
    }

    public void setQrCodeToken(String qrCodeToken) {
        this.qrCodeToken = qrCodeToken;
    }

    public Date getDateAchat() {
        return dateAchat;
    }

    public void setDateAchat(Date dateAchat) {
        this.dateAchat = dateAchat;
    }

    public Evenement getEvenement() {
        return evenement;
    }

    public void setEvenement(Evenement evenement) {
        this.evenement = evenement;
    }

    public Client getBuyer() {
        return buyer;
    }

    public void setBuyer(Client buyer) {
        this.buyer = buyer;
    }
}