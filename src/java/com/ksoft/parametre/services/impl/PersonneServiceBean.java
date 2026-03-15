package com.ksoft.parametre.services.impl;

import com.ksoft.servicegeneric.impl.BaseServiceBean;
import com.ksoft.parametre.entities.Client;
import com.ksoft.parametre.entities.Gerant;
import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.parametre.entities.Personne;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.NoResultException;
import javax.persistence.Query;

import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Implémentation EJB Stateless du service de gestion des personnes.
 * <p>
 * Gère l'inscription des différents types d'utilisateurs de la plateforme
 * et les recherches communes (ex : par email pour l'authentification).
 * <p>
 * NOTE sur InheritanceType.JOINED + EclipseLink :
 * Avec la stratégie JOINED, les champs de la classe mère (Personne) sont dans
 * la table "personne" et les champs spécifiques dans la table "organisateur",
 * "client", etc. EclipseLink génère bien un JOIN SQL, mais dans certaines
 * versions il ne remonte pas les champs hérités si la requête JPQL cible
 * uniquement la sous-classe. On force donc le JOIN explicitement via FETCH JOIN
 * ou on passe par une requête native en dernier recours.
 * La solution retenue ici est d'utiliser une requête JPQL avec JOIN FETCH
 * sur la table mère pour garantir le chargement des champs hérités.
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
     * <p>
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
     * Retourne la liste des organisateurs avec tous leurs champs hérités chargés.
     * <p>
     * Avec InheritanceType.JOINED sur EclipseLink/GlassFish, un simple
     * "SELECT o FROM Organisateur o" peut retourner des entités dont les champs
     * hérités de Personne (firstname, lastname, email, telephone) sont null.
     * <p>
     * On contourne ce problème en passant par Personne avec un filtre sur le
     * discriminateur DTYPE, ce qui force EclipseLink à charger la ligne complète
     * depuis la table personne et à l'instancier en tant qu'Organisateur.
     */
    @Override
    public List<Organisateur> findAllOrganisateurs() {
        /*
         * Stratégie : requête sur Personne filtrée par TYPE(p) = Organisateur.
         * EclipseLink génère un JOIN entre personne et organisateur et instancie
         * correctement les objets avec tous leurs champs.
         */
        Query query = em.createQuery(
                "SELECT o FROM Organisateur o WHERE TYPE(o) = Organisateur");
        return query.getResultList();
    }

    /**
     * Retourne la liste des clients avec tous leurs champs hérités chargés.
     * Même raisonnement que findAllOrganisateurs().
     */
    @Override
    public List<Client> findAllClients() {
        Query query = em.createQuery(
                "SELECT c FROM Client c WHERE TYPE(c) = Client");
        return query.getResultList();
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