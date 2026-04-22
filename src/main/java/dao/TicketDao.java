package dao;

import entities.Client;
import entities.Ticket;
import jakarta.ejb.Local;
import java.util.List;

@Local
public interface TicketDao {
    void enregistrer(Ticket ticket);
    Ticket trouverParId(Long id);
    Ticket trouverParReference(String reference);
    List<Ticket> trouverParEvenement(Long evenementId);
    List<Ticket> trouverDisponiblesParEvenement(Long evenementId, Ticket.TypeTicket type);
    List<Ticket> trouverParClient(Long clientId);
    long compterTicketsParEvenement(Long evenementId);
    long compterTicketsVendusParEvenement(Long evenementId);
    long compterTicketsDisponiblesParEvenement(Long evenementId, Ticket.TypeTicket type);
    void enregistrerEnLot(List<Ticket> tickets);
    Ticket mettreAJour(Ticket ticket);
}
