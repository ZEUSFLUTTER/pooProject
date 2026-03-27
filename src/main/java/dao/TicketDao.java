package dao;

import entities.Ticket;
import jakarta.ejb.Local;
import java.util.List;

@Local
public interface TicketDao {
    void enregistrer(Ticket ticket);
    Ticket trouverParId(Long id);
    Ticket trouverParReference(String reference);
    List<Ticket> trouverParEvenement(Long evenementId);
    long compterTicketsParEvenement(Long evenementId);
    long compterTicketsVendusParEvenement(Long evenementId);
    void enregistrerEnLot(List<Ticket> tickets);
}
