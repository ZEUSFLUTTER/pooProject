package dao;

import entities.Client;
import entities.Ticket;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.util.List;

@Stateless
public class TicketDaoImpl implements TicketDao {

    @PersistenceContext(unitName = "EventPU")
    private EntityManager em;

    @Override
    public void enregistrer(Ticket ticket) {
        em.persist(ticket);
        em.flush();
    }

    @Override
    public Ticket trouverParId(Long id) {
        return em.find(Ticket.class, id);
    }

    @Override
    public Ticket trouverParReference(String reference) {
        try {
            return em.createQuery(
                "SELECT t FROM Ticket t WHERE t.reference = :ref", Ticket.class)
                .setParameter("ref", reference)
                .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    @Override
    public List<Ticket> trouverParEvenement(Long evenementId) {
        return em.createQuery(
            "SELECT t FROM Ticket t WHERE t.evenement.id = :eid ORDER BY t.typeTicket, t.id",
            Ticket.class)
            .setParameter("eid", evenementId)
            .getResultList();
    }

    @Override
    public List<Ticket> trouverDisponiblesParEvenement(Long evenementId, Ticket.TypeTicket type) {
        return em.createQuery(
            "SELECT t FROM Ticket t WHERE t.evenement.id = :eid " +
            "AND t.typeTicket = :type AND t.estVendu = false ORDER BY t.id",
            Ticket.class)
            .setParameter("eid", evenementId)
            .setParameter("type", type)
            .getResultList();
    }

    @Override
    public List<Ticket> trouverParClient(Long clientId) {
        return em.createQuery(
            "SELECT t FROM Ticket t WHERE t.client.id = :cid ORDER BY t.dateAchat DESC",
            Ticket.class)
            .setParameter("cid", clientId)
            .getResultList();
    }

    @Override
    public long compterTicketsParEvenement(Long evenementId) {
        return em.createQuery(
            "SELECT COUNT(t) FROM Ticket t WHERE t.evenement.id = :eid", Long.class)
            .setParameter("eid", evenementId)
            .getSingleResult();
    }

    @Override
    public long compterTicketsVendusParEvenement(Long evenementId) {
        return em.createQuery(
            "SELECT COUNT(t) FROM Ticket t WHERE t.evenement.id = :eid AND t.estVendu = true",
            Long.class)
            .setParameter("eid", evenementId)
            .getSingleResult();
    }

    @Override
    public long compterTicketsDisponiblesParEvenement(Long evenementId, Ticket.TypeTicket type) {
        return em.createQuery(
            "SELECT COUNT(t) FROM Ticket t WHERE t.evenement.id = :eid " +
            "AND t.typeTicket = :type AND t.estVendu = false", Long.class)
            .setParameter("eid", evenementId)
            .setParameter("type", type)
            .getSingleResult();
    }

    @Override
    public void enregistrerEnLot(List<Ticket> tickets) {
        int batchSize = 500;
        for (int i = 0; i < tickets.size(); i++) {
            em.persist(tickets.get(i));
            if (i > 0 && i % batchSize == 0) {
                em.flush();
                em.clear();
            }
        }
        em.flush();
    }

    @Override
    public Ticket mettreAJour(Ticket ticket) {
        Ticket updated = em.merge(ticket);
        em.flush();
        return updated;
    }
}
