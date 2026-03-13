package com.ksoft.parametre.entities;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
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
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import com.ksoft.parametre.entities.Organisateur;

/**
 * Représente un événement dans la plateforme.
 * <p>
 * Un événement est créé et publié par un Organisateur.
 * Il contient 1 ou plusieurs billets disponibles à l'achat.
 * <p>
 * Cardinalités du diagramme :
 * - Organisateur 1 ---- 0..* Evenement  (un organisateur peut avoir plusieurs événements)
 * - Evenement 1 ---- 1..* Billet        (un événement a au moins un billet)
 *
 * @author projet-glsi3
 */
@Entity
@Table(name = "evenement")
@NamedQueries({
        @NamedQuery(name = "Evenement.findAll",
                query = "SELECT e FROM Evenement e"),
        @NamedQuery(name = "Evenement.findPublies",
                query = "SELECT e FROM Evenement e WHERE e.publie = true"),
        @NamedQuery(name = "Evenement.findByOrganisateur",
                query = "SELECT e FROM Evenement e WHERE e.organisateur.id = :organisateurId")
})
public class Evenement implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @NotNull
    @Size(min = 1, max = 200)
    @Column(name = "titre", nullable = false, length = 200)
    private String titre;

    @Size(max = 2000)
    @Column(name = "description", length = 2000)
    private String description;

    /**
     * Prix de base d'un billet pour cet événement, en centimes (évite les
     * problèmes de virgule flottante). Ex : 500 = 5,00 FCFA/EUR/etc.
     */
    @Min(0)
    @Column(name = "prix_unitaire", nullable = false)
    private int prixUnitaire;

    @NotNull
    @Basic(optional = false)
    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "date_evenement", nullable = false)
    private Date dateEvenement;

    @Size(max = 255)
    @Column(name = "lieu", length = 255)
    private String lieu;

    /**
     * Nombre de places disponibles à la création.
     * Decrementé à chaque achat de billet.
     */
    @Min(0)
    @Column(name = "capacite", nullable = false)
    private int capacite;

    /**
     * Indique si l'événement a été publié et est visible par les clients.
     * Initialisé à false : un événement n'est pas publié par défaut.
     */
    @Column(name = "publie", nullable = false)
    private boolean publie = false;

    /**
     * L'organisateur qui a créé cet événement.
     * Clé étrangère : organisateur_id dans la table evenement.
     */
    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "organisateur_id", nullable = false)
    private Organisateur organisateur;

    /**
     * Liste des billets générés pour cet événement.
     * CascadeType.ALL : les billets sont créés/supprimés avec l'événement.
     */
    @OneToMany(mappedBy = "evenement", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Billet> billets = new ArrayList<>();

    /**
     * Constructeur par défaut requis par JPA.
     */
    public Evenement() {
    }

    /**
     * Constructeur principal pour créer un événement.
     *
     * @param titre         titre de l'événement
     * @param prixUnitaire  prix d'un billet en centimes
     * @param dateEvenement date et heure de l'événement
     * @param capacite      nombre de places disponibles
     * @param organisateur  l'organisateur responsable
     */
    public Evenement(String titre, int prixUnitaire, Date dateEvenement,
                     int capacite, Organisateur organisateur) {
        this.titre = titre;
        this.prixUnitaire = prixUnitaire;
        this.dateEvenement = dateEvenement;
        this.capacite = capacite;
        this.organisateur = organisateur;
    }

    /**
     * Publie l'événement pour le rendre visible aux clients.
     * Un événement publié ne peut pas revenir en brouillon dans cette version.
     */
    public void publier() {
        this.publie = true;
    }

    /**
     * Retourne le nombre de billets encore disponibles (non achetés).
     *
     * @return nombre de billets disponibles
     */
    public long getNombreBilletsDisponibles() {
        if (billets == null) {
            return 0;
        }
        return billets.stream()
                .filter(b -> b.getBuyer() == null)
                .count();
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        Evenement other = (Evenement) obj;
        return this.id != null && this.id.equals(other.id);
    }

    @Override
    public int hashCode() {
        return id != null ? id.hashCode() : 0;
    }

    @Override
    public String toString() {
        return "Evenement{id=" + id + ", titre=" + titre + ", publie=" + publie + "}";
    }

    // --- Getters & Setters ---

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitre() {
        return titre;
    }

    public void setTitre(String titre) {
        this.titre = titre;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getPrixUnitaire() {
        return prixUnitaire;
    }

    public void setPrixUnitaire(int prixUnitaire) {
        this.prixUnitaire = prixUnitaire;
    }

    public Date getDateEvenement() {
        return dateEvenement;
    }

    public void setDateEvenement(Date dateEvenement) {
        this.dateEvenement = dateEvenement;
    }

    public String getLieu() {
        return lieu;
    }

    public void setLieu(String lieu) {
        this.lieu = lieu;
    }

    public int getCapacite() {
        return capacite;
    }

    public void setCapacite(int capacite) {
        this.capacite = capacite;
    }

    public boolean isPublie() {
        return publie;
    }

    public void setPublie(boolean publie) {
        this.publie = publie;
    }

    public Organisateur getOrganisateur() {
        return organisateur;
    }

    public void setOrganisateur(Organisateur organisateur) {
        this.organisateur = organisateur;
    }

    public List<Billet> getBillets() {
        return billets;
    }

    public void setBillets(List<Billet> billets) {
        this.billets = billets;
    }
}