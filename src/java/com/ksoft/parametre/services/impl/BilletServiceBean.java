package com.ksoft.parametre.services.impl;

import com.ksoft.servicegeneric.impl.BaseServiceBean;
import com.ksoft.parametre.entities.Billet;
import com.ksoft.parametre.entities.Client;

import java.util.Date;
import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.NoResultException;
import javax.persistence.Query;
import com.ksoft.parametre.services.BilletServiceBeanLocal;

/**
 * Implémentation EJB Stateless du service de gestion des billets.
 *
 * Contient la logique métier de la relation "Acheter" du diagramme de classes,
 * ainsi que la vérification des QR codes à l'entrée des événements.
 *
 * @author projet-glsi3
 */
@Stateless
public class BilletServiceBean
        extends BaseServiceBean<Billet, Long>
        implements BilletServiceBeanLocal {

    public BilletServiceBean() {
        super(Billet.class);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public List<Billet> findBilletsDisponibles(Long evenementId) {
        Query query = em.createNamedQuery("Billet.findDisponibles");
        query.setParameter("evenementId", evenementId);
        return query.getResultList();
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public List<Billet> findBilletsByClient(Long clientId) {
        Query query = em.createNamedQuery("Billet.findByClient");
        query.setParameter("clientId", clientId);
        return query.getResultList();
    }

    /**
     * {@inheritDoc}
     *
     * Implémentation de la relation "Acheter" du diagramme.
     * La transaction est gérée par le conteneur GlassFish (CMT).
     */
    @Override
    public Billet acheter(Long billetId, Long clientId) {
        Billet billet = this.selectionner(billetId);

        if (billet == null) {
            throw new IllegalArgumentException(
                    "Billet introuvable : id=" + billetId);
        }

        if (billet.isAchete()) {
            throw new IllegalStateException(
                    "Ce billet a deja ete achete par un autre client.");
        }

        Client client = em.find(Client.class, clientId);

        if (client == null) {
            throw new IllegalArgumentException(
                    "Client introuvable : id=" + clientId);
        }

        // Association du client et enregistrement de la date d'achat
        billet.setBuyer(client);
        billet.setDateAchat(new Date());

        return this.modifierRet(billet);
    }

    /**
     * {@inheritDoc}
     *
     * Recherche par token unique. Retourne null si le token est invalide
     * plutôt que de lever une exception, car c'est un cas normal (scan frauduleux).
     */
    @Override
    public Billet verifierQrCode(String qrCodeToken) {
        try {
            Query query = em.createNamedQuery("Billet.findByQrCode");
            query.setParameter("token", qrCodeToken);
            return (Billet) query.getSingleResult();
        } catch (NoResultException e) {
            // Token inconnu : billet frauduleux ou mal scanné
            return null;
        }
    }
}