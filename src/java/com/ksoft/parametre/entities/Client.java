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
 * Représente un client de la plateforme.
 * DTYPE = 'Client' dans la table personne.
 *
 * @author projet-glsi3
 */
@Entity
@DiscriminatorValue("Client")
public class Client extends Personne implements Serializable {

    private static final long serialVersionUID = 1L;

    @OneToMany(mappedBy = "buyer", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Billet> billets = new ArrayList<>();

    public Client() {
        super();
    }

    public Client(String firstname, String lastname, String email) {
        super(firstname, lastname, email);
    }

    public List<Billet> getBillets() {
        return billets;
    }

    public void setBillets(List<Billet> billets) {
        this.billets = billets;
    }
}