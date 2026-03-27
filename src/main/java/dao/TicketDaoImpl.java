package dao;

import entities.Ticket;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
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
            TypedQuery<Ticket> query = em.createQuery("SELECT t FROM Ticket t WHERE t.reference = :ref", Ticket.class);
            query.setParameter("ref", reference);
            return query.getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    @Override
    public List<Ticket> trouverParEvenement(Long evenementId) {
        TypedQuery<Ticket> query = em.createQuery("SELECT t FROM Ticket t WHERE t.evenement.id = :eventId", Ticket.class);
        query.setParameter("eventId", evenementId);
        return query.getResultList();
    }

    @Override
    public long compterTicketsParEvenement(Long evenementId) {
        TypedQuery<Long> query = em.createQuery("SELECT COUNT(t) FROM Ticket t WHERE t.evenement.id = :eventId", Long.class);
        query.setParameter("eventId", evenementId);
        return query.getSingleResult();
    }

    @Override
    public long compterTicketsVendusParEvenement(Long evenementId) {
        TypedQuery<Long> query = em.createQuery("SELECT COUNT(t) FROM Ticket t WHERE t.evenement.id = :eventId AND t.estVendu = true", Long.class);
        query.setParameter("eventId", evenementId);
        return query.getSingleResult();
    }

    @Override
    public void enregistrerEnLot(List<Ticket> tickets) {
        int batchSize = 1000;
        for (int i = 0; i < tickets.size(); i++) {
            em.persist(tickets.get(i));
            if (i > 0 && i % batchSize == 0) {
                em.flush();
            }
        }
        em.flush();
    }
}
