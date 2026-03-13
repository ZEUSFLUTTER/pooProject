package com.ksoft.parametre.services.impl;

import com.ksoft.servicegeneric.impl.BaseServiceBean;
import com.ksoft.parametre.entities.Billet;
import com.ksoft.parametre.entities.Evenement;

import java.util.List;
import java.util.UUID;
import javax.ejb.Stateless;
import javax.persistence.TypedQuery;

import com.ksoft.parametre.services.EvenementServiceBeanLocal;

/**
 * Implémentation EJB Stateless du service de gestion des événements.
 * <p>
 * Hérite de BaseServiceBean pour toutes les opérations CRUD génériques.
 * Implémente la logique métier spécifique aux événements.
 *
 * @author projet-glsi3
 * @Stateless : pas d'état conservé entre les appels, géré par le conteneur GlassFish.
 */
@Stateless
public class EvenementServiceBean
        extends BaseServiceBean<Evenement, Long>
        implements EvenementServiceBeanLocal {

    public EvenementServiceBean() {
        super(Evenement.class);
    }

    /**
     * {@inheritDoc}
     * <p>
     * Utilise la NamedQuery "Evenement.findPublies" définie sur l'entité.
     */
    @Override
    public List<Evenement> findEvenementsPublies() {
        TypedQuery<Evenement> query = em.createNamedQuery(
                "Evenement.findPublies", Evenement.class);
        return query.getResultList();
    }

    /**
     * {@inheritDoc}
     * <p>
     * Utilise la NamedQuery "Evenement.findByOrganisateur" définie sur l'entité.
     */
    @Override
    public List<Evenement> findByOrganisateur(Long organisateurId) {
        TypedQuery<Evenement> query = em.createNamedQuery(
                "Evenement.findByOrganisateur", Evenement.class);
        query.setParameter("organisateurId", organisateurId);
        return query.getResultList();
    }

    /**
     * {@inheritDoc}
     * <p>
     * Génère autant de billets que la capacité déclarée sur l'événement.
     * Chaque billet reçoit un UUID comme token QR code.
     * <p>
     * La transaction est gérée par le conteneur (CMT - Container Managed Transaction).
     * Si une erreur survient pendant la génération des billets, tout est annulé.
     */
    @Override
    public void publierEvenement(Long evenementId) {
        Evenement evenement = this.selectionner(evenementId);

        if (evenement == null) {
            throw new IllegalArgumentException(
                    "Aucun evenement trouve avec l'id : " + evenementId);
        }

        if (evenement.isPublie()) {
            throw new IllegalStateException(
                    "L'evenement '" + evenement.getTitre() + "' est deja publie.");
        }

        // Publication de l'événement
        evenement.publier();
        this.modifier(evenement);

        // Génération des billets selon la capacité déclarée
        int capacite = evenement.getCapacite();
        for (int i = 0; i < capacite; i++) {
            Billet billet = new Billet(
                    evenement,
                    evenement.getPrixUnitaire(),
                    UUID.randomUUID().toString()
            );
            em.persist(billet);
        }
    }
}