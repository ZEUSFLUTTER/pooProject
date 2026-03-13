package com.ksoft.parametre.entities;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.persistence.CascadeType;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.OneToMany;
import javax.persistence.PrimaryKeyJoinColumn;
import javax.persistence.Table;

/**
 * Représente un client (participant) dans le système.
 * <p>
 * Un client est une Personne qui peut acheter des billets pour des événements.
 * Relation avec Billet : un client peut acheter 0 ou plusieurs billets
 * (cardinalité 0..1 côté Client dans le diagramme signifie qu'un billet
 * peut ne pas encore avoir d'acheteur).
 *
 * @author projet-glsi3
 */
@Entity
@Table(name = "client")
@PrimaryKeyJoinColumn(name = "id")
public class Client extends Personne implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * Liste des billets achetés par ce client.
     * mappedBy = "buyer" : c'est Billet qui porte la clé étrangère (buyer_id).
     */
    @OneToMany(mappedBy = "buyer", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Billet> billets = new ArrayList<>();

    /**
     * Constructeur par défaut requis par JPA.
     */
    public Client() {
        super();
    }

    /**
     * Constructeur avec les champs obligatoires hérités.
     *
     * @param firstname prénom
     * @param lastname  nom
     * @param email     email (unique)
     */
    public Client(String firstname, String lastname, String email) {
        super(firstname, lastname, email);
    }

    // --- Getters & Setters ---

    public List<Billet> getBillets() {
        return billets;
    }

    public void setBillets(List<Billet> billets) {
        this.billets = billets;
    }
}