package service;

import dao.EvenementDao;
import dao.TicketDao;
import entities.Evenement;
import entities.Ticket;
import jakarta.ejb.Stateless;
import jakarta.inject.Inject;
import java.util.List;

@Stateless
public class EvenementService {

    @Inject
    private EvenementDao evenementDao;

    @Inject
    private TicketDao ticketDao;

    /**
     * Crée un événement et génère automatiquement les tickets associés via batch.
     */
    public void creerEvenementAvecTickets(Evenement evenement) {
        // Enregistrer l'événement
        evenementDao.enregistrer(evenement);

        java.util.List<Ticket> listTickets = new java.util.ArrayList<>();

        // Préparer les tickets VIP
        for (int i = 0; i < evenement.getCapaciteVip(); i++) {
            Ticket vipTicket = new Ticket();
            vipTicket.setEvenement(evenement);
            vipTicket.setTypeTicket(Ticket.TypeTicket.VIP);
            vipTicket.setPrix(evenement.getPrixVip());
            listTickets.add(vipTicket);
        }

        // Préparer les tickets Standards
        int capaciteStandard = evenement.getCapaciteTotale() - evenement.getCapaciteVip();
        if (capaciteStandard < 0) capaciteStandard = 0;
        
        for (int i = 0; i < capaciteStandard; i++) {
            Ticket stdTicket = new Ticket();
            stdTicket.setEvenement(evenement);
            stdTicket.setTypeTicket(Ticket.TypeTicket.STANDARD);
            stdTicket.setPrix(evenement.getPrixStandard());
            listTickets.add(stdTicket);
        }

        // Insérer en lot pour éviter le timeout
        if (!listTickets.isEmpty()) {
            ticketDao.enregistrerEnLot(listTickets);
        }
    }

    public List<Evenement> trouverEvenementsParOrganisateur(Long organisateurId) {
        return evenementDao.trouverParOrganisateur(organisateurId);
    }

    public long compterBilletsVendusParOrganisateur(Long organisateurId) {
        long totalVendus = 0;
        List<Evenement> evenements = trouverEvenementsParOrganisateur(organisateurId);
        for (Evenement evt : evenements) {
            totalVendus += ticketDao.compterTicketsVendusParEvenement(evt.getId());
        }
        return totalVendus;
    }
    
    public long compterEvenementsParOrganisateur(Long organisateurId) {
        List<Evenement> evenements = trouverEvenementsParOrganisateur(organisateurId);
        return evenements != null ? evenements.size() : 0;
    }
    
    public Evenement mettreAJour(Evenement evenement) {
        return evenementDao.mettreAJour(evenement);
    }
}
