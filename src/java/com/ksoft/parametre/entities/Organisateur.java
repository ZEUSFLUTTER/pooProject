package com.ksoft.parametre.entities;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.persistence.CascadeType;
import javax.persistence.DiscriminatorValue;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.OneToMany;

/**
 * Représente un organisateur d'événements.
 * DTYPE = 'Organisateur' dans la table personne.
 *
 * @author projet-glsi3
 */
@Entity
@DiscriminatorValue("Organisateur")
public class Organisateur extends Personne implements Serializable {

    private static final long serialVersionUID = 1L;

    @OneToMany(mappedBy = "organisateur", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Evenement> evenements = new ArrayList<>();

    public Organisateur() {
        super();
    }

    public Organisateur(String firstname, String lastname, String email) {
        super(firstname, lastname, email);
    }

    public List<Evenement> getEvenements() {
        return evenements;
    }

    public void setEvenements(List<Evenement> evenements) {
        this.evenements = evenements;
    }
}