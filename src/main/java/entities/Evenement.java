package entities;

import java.io.Serializable;
import java.util.Date;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.PositiveOrZero;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "evenement")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Evenement implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Le titre est obligatoire")
    @Column(nullable = false, length = 100)
    private String titre;

    @Column(columnDefinition = "TEXT")
    private String description;

    @NotNull(message = "Le type d'événement est obligatoire")
    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private TypeEvenement typeEvenement;

    @NotNull(message = "La date de l'événement est obligatoire")
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "date_evenement", nullable = false)
    private Date dateEvenement;

    @NotBlank(message = "Le lieu est obligatoire")
    @Column(nullable = false, length = 150)
    private String lieu;

    @Positive(message = "La capacité totale doit être un nombre positif")
    @Column(name = "capacite_totale", nullable = false)
    private int capaciteTotale;

    @PositiveOrZero(message = "La capacité VIP doit être nulle ou positive")
    @Column(name = "capacite_vip", nullable = false)
    private int capaciteVip;

    @PositiveOrZero(message = "Le prix standard doit être nul ou positif")
    @Column(name = "prix_standard", nullable = false)
    private double prixStandard;

    @PositiveOrZero(message = "Le prix VIP doit être nul ou positif")
    @Column(name = "prix_vip", nullable = false)
    private double prixVip;

    @ManyToOne(optional = false)
    @JoinColumn(name = "organisateur_id", nullable = false)
    private Organisateur organisateur;

    public enum TypeEvenement {
        CONCERT, CONFERENCE, FESTIVAL, SPORT, ETUDE, AUTRE
    }
}
