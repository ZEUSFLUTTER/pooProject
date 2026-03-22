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
 * <p>
 * Compatibilité JPA 1.x : createQuery(String) sans paramètre de type Class.
 * TypedQuery n'est pas disponible dans la version de l'API JPA du projet.
 * <p>
 * findAllOrganisateurs et findAllClients utilisent des requêtes JPQL
 * ciblant directement le sous-type concret. EclipseLink génère automatiquement
 * le filtre DTYPE et mappe tous les champs hérités — aucun risque d'ordre
 * de colonnes contrairement à l'ancienne approche native.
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
     * Retourne la liste des organisateurs via JPQL sur le type concret.
     * <p>
     * En ciblant Organisateur dans la clause FROM, EclipseLink génère
     * automatiquement le filtre DTYPE = 'Organisateur' et mappe tous
     * les champs hérités de Personne. Les objets retournés sont des
     * entités managées avec leurs champs correctement renseignés.
     */
    @Override
    @SuppressWarnings("unchecked")
    public List<Organisateur> findAllOrganisateurs() {
        try {
            Query query = em.createQuery(
                    "SELECT o FROM Organisateur o ORDER BY o.lastname, o.firstname");
            // Hint EclipseLink pour forcer le refresh et le bon type
            query.setHint("eclipselink.refresh", "true");
            List rawList = query.getResultList();
            List<Organisateur> result = new java.util.ArrayList<>();
            for (Object obj : rawList) {
                if (obj instanceof Organisateur) {
                    result.add((Organisateur) obj);
                }
            }
            return result;
        } catch (Exception e) {
            System.err.println("[PersonneServiceBean] findAllOrganisateurs erreur : "
                    + e.getMessage());
            return new java.util.ArrayList<>();
        }
    }

    /**
     * Retourne la liste des clients via JPQL sur le type concret.
     * Même approche que findAllOrganisateurs.
     */
    @Override
    @SuppressWarnings("unchecked")
    public List<Client> findAllClients() {
        try {
            Query query = em.createQuery(
                    "SELECT c FROM Client c ORDER BY c.lastname, c.firstname");
            return (List<Client>) query.getResultList();
        } catch (Exception e) {
            System.err.println("[PersonneServiceBean] findAllClients erreur : "
                    + e.getMessage());
            return new ArrayList<Client>();
        }
    }

    /**
     * {@inheritDoc}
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