package com.ksoft.parametre.services.impl;

import com.ksoft.servicegeneric.impl.BaseServiceBean;
import com.ksoft.parametre.entities.Client;
import com.ksoft.parametre.entities.Gerant;
import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.parametre.entities.Personne;

import java.util.ArrayList;
import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.NoResultException;
import javax.persistence.Query;

import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Implémentation EJB Stateless du service de gestion des personnes.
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
     * Récupère les organisateurs via SQL natif.
     * <p>
     * Les colonnes sont sélectionnées dans un ordre fixe et explicite
     * pour garantir un mapping correct indépendamment de l'ordre physique
     * des colonnes dans la table MySQL.
     * <p>
     * Ordre : id[0], firstname[1], lastname[2], email[3], telephone[4], password_hash[5]
     */
    @Override
    public List<Organisateur> findAllOrganisateurs() {
        List<Organisateur> result = new ArrayList<>();
        try {
            Query query = em.createNativeQuery(
                    "SELECT id, firstname, lastname, email, telephone, password_hash " +
                            "FROM personne WHERE DTYPE = 'Organisateur' ORDER BY id");

            List<Object[]> rows = query.getResultList();
            for (Object[] row : rows) {
                Organisateur o = new Organisateur();
                o.setId(row[0] != null ? Long.parseLong(row[0].toString()) : null);
                o.setFirstname(row[1] != null ? row[1].toString() : "");
                o.setLastname(row[2] != null ? row[2].toString() : "");
                o.setEmail(row[3] != null ? row[3].toString() : "");
                o.setTelephone(row[4] != null ? row[4].toString() : null);
                o.setPasswordHash(row[5] != null ? row[5].toString() : null);
                result.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    /**
     * Récupère les clients via SQL natif.
     * Même ordre de colonnes que findAllOrganisateurs.
     */
    @Override
    public List<Client> findAllClients() {
        List<Client> result = new ArrayList<>();
        try {
            Query query = em.createNativeQuery(
                    "SELECT id, firstname, lastname, email, telephone, password_hash " +
                            "FROM personne WHERE DTYPE = 'Client' ORDER BY id");

            List<Object[]> rows = query.getResultList();
            for (Object[] row : rows) {
                Client c = new Client();
                c.setId(row[0] != null ? Long.parseLong(row[0].toString()) : null);
                c.setFirstname(row[1] != null ? row[1].toString() : "");
                c.setLastname(row[2] != null ? row[2].toString() : "");
                c.setEmail(row[3] != null ? row[3].toString() : "");
                c.setTelephone(row[4] != null ? row[4].toString() : null);
                c.setPasswordHash(row[5] != null ? row[5].toString() : null);
                result.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    @Override
    public void inscrireOrganisateur(Organisateur organisateur) {
        em.persist(organisateur);
    }

    @Override
    public void inscrireClient(Client client) {
        em.persist(client);
    }

    @Override
    public void inscrireGerant(Gerant gerant) {
        em.persist(gerant);
    }
}