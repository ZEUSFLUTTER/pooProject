package com.ksoft.parametre.services.impl;

import com.ksoft.servicegeneric.impl.BaseServiceBean;
import com.ksoft.parametre.entities.Client;
import com.ksoft.parametre.entities.Gerant;
import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.parametre.entities.Personne;

import java.math.BigInteger;
import java.util.ArrayList;
import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.NoResultException;
import javax.persistence.Query;

import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Implémentation EJB Stateless du service de gestion des personnes.
 * <p>
 * Note sur findAllOrganisateurs / findAllClients :
 * EclipseLink 2.7 avec createNativeQuery sans ResultClass peut retourner
 * les colonnes dans un ordre imprévisible. Pour contourner ce comportement,
 * chaque colonne est sélectionnée séparément avec un alias numéroté, et
 * le mapping est fait par position dans le SELECT.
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
     * Retourne la liste des organisateurs.
     * <p>
     * Utilise une requête SQL native avec sélection explicite colonne par colonne.
     * Les alias col0..col5 forcent l'ordre de retour indépendamment du comportement
     * interne d'EclipseLink.
     * <p>
     * Mapping : col0=id, col1=firstname, col2=lastname, col3=email,
     * col4=telephone, col5=password_hash
     */
    @Override
    public List<Organisateur> findAllOrganisateurs() {
        List<Organisateur> result = new ArrayList<>();
        try {
            /*
             * Les alias col0..col5 sont volontairement distincts des noms
             * de colonnes réels pour forcer EclipseLink à ne pas tenter
             * un remapping automatique basé sur les noms de colonnes.
             */
            Query query = em.createNativeQuery(
                    "SELECT " +
                            "  p.id        AS col0, " +
                            "  p.firstname AS col1, " +
                            "  p.lastname  AS col2, " +
                            "  p.email     AS col3, " +
                            "  p.telephone AS col4, " +
                            "  p.password_hash AS col5 " +
                            "FROM personne p " +
                            "WHERE p.DTYPE = 'Organisateur' " +
                            "ORDER BY p.id");

            List rows = query.getResultList();

            for (Object rawRow : rows) {
                Object[] row = (Object[]) rawRow;

                Organisateur o = new Organisateur();

                if (row[0] != null) {
                    o.setId(((Number) row[0]).longValue());
                }
                o.setFirstname(row[1] != null ? row[1].toString() : "");
                o.setLastname(row[2] != null ? row[2].toString() : "");
                o.setEmail(row[3] != null ? row[3].toString() : "");
                o.setTelephone(row[4] != null ? row[4].toString() : null);
                o.setPasswordHash(row[5] != null ? row[5].toString() : null);

                System.err.println("[CHECK] Organisateur construit : id=" + o.getId()
                        + " | firstname=" + o.getFirstname()
                        + " | lastname=" + o.getLastname()
                        + " | class=" + o.getClass().getName());
                result.add(o);

                result.add(o);
            }

        } catch (Exception e) {
            System.err.println("[PersonneServiceBean] findAllOrganisateurs erreur : " + e.getMessage());
            e.printStackTrace();
        }
        return result;
    }

    /**
     * Retourne la liste des clients.
     * Même approche que findAllOrganisateurs.
     */
    @Override
    public List<Client> findAllClients() {
        List<Client> result = new ArrayList<>();
        try {
            Query query = em.createNativeQuery(
                    "SELECT " +
                            "  p.id        AS col0, " +
                            "  p.firstname AS col1, " +
                            "  p.lastname  AS col2, " +
                            "  p.email     AS col3, " +
                            "  p.telephone AS col4, " +
                            "  p.password_hash AS col5 " +
                            "FROM personne p " +
                            "WHERE p.DTYPE = 'Client' " +
                            "ORDER BY p.id");

            List rows = query.getResultList();

            for (Object rawRow : rows) {
                Object[] row = (Object[]) rawRow;

                Client c = new Client();

                if (row[0] != null) {
                    c.setId(((Number) row[0]).longValue());
                }
                c.setFirstname(row[1] != null ? row[1].toString() : "");
                c.setLastname(row[2] != null ? row[2].toString() : "");
                c.setEmail(row[3] != null ? row[3].toString() : "");
                c.setTelephone(row[4] != null ? row[4].toString() : null);
                c.setPasswordHash(row[5] != null ? row[5].toString() : null);

                result.add(c);
            }

        } catch (Exception e) {
            System.err.println("[PersonneServiceBean] findAllClients erreur : " + e.getMessage());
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