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
 * Représente un organisateur d'événements dans le système.
 * <p>
 * Un organisateur est une Personne qui peut créer et publier des événements.
 * Relation avec Evenement : un organisateur peut gérer 0 ou plusieurs événements.
 * <p>
 * Table JPA : la table "organisateur" contiendra uniquement l'id (clé étrangère
 * vers "personne") et les champs spécifiques à l'organisateur.
 *
 * @author projet-glsi3
 */
@Entity
@Table(name = "organisateur")
@PrimaryKeyJoinColumn(name = "id")
public class Organisateur extends Personne implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * Liste des événements créés par cet organisateur.
     * mappedBy = "organisateur" : c'est Evenement qui porte la clé étrangère.
     * CascadeType.ALL : si on supprime l'organisateur, ses événements sont supprimés.
     * FetchType.LAZY : les événements ne sont chargés que si on les demande explicitement.
     */
    @OneToMany(mappedBy = "organisateur", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Evenement> evenements = new ArrayList<>();

    /**
     * Constructeur par défaut requis par JPA.
     */
    public Organisateur() {
        super();
    }

    /**
     * Constructeur avec les champs obligatoires hérités.
     *
     * @param firstname prénom
     * @param lastname  nom
     * @param email     email (unique)
     */
    public Organisateur(String firstname, String lastname, String email) {
        super(firstname, lastname, email);
    }

    // --- Getters & Setters ---

    public List<Evenement> getEvenements() {
        return evenements;
    }

    public void setEvenements(List<Evenement> evenements) {
        this.evenements = evenements;
    }
}