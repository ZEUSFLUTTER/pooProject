package com.ksoft.parametre.entities;

import java.io.Serializable;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Inheritance;
import javax.persistence.InheritanceType;
import javax.persistence.Table;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 * Classe de base représentant une personne dans le système.
 * <p>
 * Utilise la stratégie d'héritage JOINED : chaque sous-classe (Organisateur,
 * Client, Gerant) aura sa propre table liée à cette table via la clé primaire.
 * C'est la stratégie la plus propre pour ce type de hiérarchie.
 *
 * @author projet-glsi3
 */
@Entity
@Table(name = "personne")
@Inheritance(strategy = InheritanceType.JOINED)
public class Personne implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @NotNull
    @Size(min = 1, max = 100)
    @Column(name = "firstname", nullable = false, length = 100)
    private String firstname;

    @NotNull
    @Size(min = 1, max = 100)
    @Column(name = "lastname", nullable = false, length = 100)
    private String lastname;

    @NotNull
    @Size(min = 1, max = 150)
    @Column(name = "email", nullable = false, unique = true, length = 150)
    private String email;

    @Size(max = 20)
    @Column(name = "telephone", length = 20)
    private String telephone;

    /**
     * Constructeur par défaut requis par JPA.
     */
    public Personne() {
    }

    /**
     * Constructeur avec les champs obligatoires.
     *
     * @param firstname prénom de la personne
     * @param lastname  nom de la personne
     * @param email     adresse email (unique dans le système)
     */
    public Personne(String firstname, String lastname, String email) {
        this.firstname = firstname;
        this.lastname = lastname;
        this.email = email;
    }

    /*
     * Equals et hashCode basés sur l'id (identité JPA).
     */

    @Override
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        Personne other = (Personne) obj;
        return this.id != null && this.id.equals(other.id);
    }

    @Override
    public int hashCode() {
        return id != null ? id.hashCode() : 0;
    }

    @Override
    public String toString() {
        return "Personne{id=" + id + ", firstname=" + firstname + ", lastname=" + lastname + "}";
    }

    // --- Getters & Setters ---

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getFirstname() {
        return firstname;
    }

    public void setFirstname(String firstname) {
        this.firstname = firstname;
    }

    public String getLastname() {
        return lastname;
    }

    public void setLastname(String lastname) {
        this.lastname = lastname;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getTelephone() {
        return telephone;
    }

    public void setTelephone(String telephone) {
        this.telephone = telephone;
    }
}