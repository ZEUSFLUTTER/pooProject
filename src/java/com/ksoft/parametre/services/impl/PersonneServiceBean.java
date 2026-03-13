package com.ksoft.parametre.services.impl;

import com.ksoft.servicegeneric.impl.BaseServiceBean;
import com.ksoft.parametre.entities.Client;
import com.ksoft.parametre.entities.Gerant;
import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.parametre.entities.Personne;

import javax.ejb.Stateless;
import javax.persistence.NoResultException;
import javax.persistence.Query;
import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Implémentation EJB Stateless du service de gestion des personnes.
 *
 * Gère l'inscription des différents types d'utilisateurs de la plateforme
 * et les recherches communes (ex : par email pour l'authentification).
 *
 * @author projet-glsi3
 */
@Stateless
public class PersonneServiceBean
        extends BaseServiceBean<Personne, Long>
        implements PersonneServiceBeanLocal {

    public PersonneServiceBean() {
        super(Personne.class);
    }

    /**
     * {@inheritDoc}
     *
     * Utilise une Query JPQL sur le champ email de Personne.
     * Retourne null plutôt que de lever une exception si l'email est introuvable,
     * car c'est un cas courant lors d'une tentative de connexion.
     */
    @Override
    public Personne findByEmail(String email) {
        try {
            Query query = em.createQuery(
                    "SELECT p FROM Personne p WHERE p.email = :email");
            query.setParameter("email", email);
            return (Personne) query.getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    /**
     * {@inheritDoc}
     *
     * On persiste directement l'Organisateur (sous-type de Personne).
     * JPA gère l'insertion dans les deux tables : "personne" et "organisateur".
     */
    @Override
    public void inscrireOrganisateur(Organisateur organisateur) {
        em.persist(organisateur);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public void inscrireClient(Client client) {
        em.persist(client);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public void inscrireGerant(Gerant gerant) {
        em.persist(gerant);
    }
}