package com.ksoft.parametre.entities;

import java.io.Serializable;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.PrimaryKeyJoinColumn;
import javax.persistence.Table;
import javax.validation.constraints.Size;

/**
 * Représente le gérant de la plateforme événementielle.
 * <p>
 * Le gérant est une Personne avec des droits d'administration sur la plateforme.
 * Il peut valider des événements, gérer les utilisateurs, etc.
 *
 * @author projet-glsi3
 */
@Entity
@Table(name = "gerant")
@PrimaryKeyJoinColumn(name = "id")
public class Gerant extends Personne implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * Mot de passe hashé du gérant pour l'authentification.
     * Ce champ n'est pas sur Personne car seul le gérant (admin) a un accès back-office.
     */
    @Size(max = 255)
    @Column(name = "password_hash", length = 255)
    private String passwordHash;

    /**
     * Constructeur par défaut requis par JPA.
     */
    public Gerant() {
        super();
    }

    /**
     * Constructeur avec les champs obligatoires hérités.
     *
     * @param firstname    prénom
     * @param lastname     nom
     * @param email        email (unique)
     * @param passwordHash mot de passe déjà hashé (SHA-256 par exemple via MarketUtils)
     */
    public Gerant(String firstname, String lastname, String email, String passwordHash) {
        super(firstname, lastname, email);
        this.passwordHash = passwordHash;
    }

    // --- Getters & Setters ---

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }
}