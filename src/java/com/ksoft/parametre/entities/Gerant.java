package com.ksoft.parametre.entities;

import java.io.Serializable;
import javax.persistence.DiscriminatorValue;
import javax.persistence.Entity;

/**
 * Représente le gérant de la plateforme.
 * DTYPE = 'Gerant' dans la table personne.
 *
 * @author projet-glsi3
 */
@Entity
@DiscriminatorValue("Gerant")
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