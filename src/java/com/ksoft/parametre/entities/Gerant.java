package com.ksoft.parametre.entities;

import java.io.Serializable;
import javax.persistence.Entity;
import javax.persistence.PrimaryKeyJoinColumn;
import javax.persistence.Table;

/**
 * Représente le gérant de la plateforme événementielle.
 * Le mot de passe est géré via Personne.passwordHash.
 *
 * @author projet-glsi3
 */
@Entity
@Table(name = "gerant")
@PrimaryKeyJoinColumn(name = "id")
public class Gerant extends Personne implements Serializable {

    private static final long serialVersionUID = 1L;

    public Gerant() {
        super();
    }

    public Gerant(String firstname, String lastname, String email, String passwordHash) {
        super(firstname, lastname, email);
        this.setPasswordHash(passwordHash);
    }
}