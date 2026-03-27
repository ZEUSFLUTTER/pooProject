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
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "ticket")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Ticket implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 100)
    private String reference;

    @ManyToOne(optional = false)
    @JoinColumn(name = "evenement_id", nullable = false)
    private Evenement evenement;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private TypeTicket typeTicket;

    @Column(nullable = false)
    private double prix;

    @Column(nullable = false)
    private boolean estVendu = false;

    @PrePersist
    protected void onCreate() {
        if (reference == null || reference.isEmpty()) {
            reference = UUID.randomUUID().toString().toUpperCase().substring(0, 13); // Simple ref like UUID snippet
        }
    }

    public enum TypeTicket {
        STANDARD, VIP
    }
}
