package service;

import dao.EvenementDao;
import dao.TicketDao;
import entities.Client;
import entities.Evenement;
import entities.Ticket;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.inject.Inject;
import utils.QRCodeGenerator;
import java.util.Date;
import java.util.List;

@Stateless
public class EvenementService {

    @Inject private EvenementDao evenementDao;
    @Inject private TicketDao    ticketDao;

    // ---- Création événement + génération tickets en lot ----
    public void creerEvenementAvecTickets(Evenement evenement) {
        evenementDao.enregistrer(evenement);

        java.util.List<Ticket> liste = new java.util.ArrayList<>();

        for (int i = 0; i < evenement.getCapaciteVip(); i++) {
            Ticket t = new Ticket();
            t.setEvenement(evenement);
            t.setTypeTicket(Ticket.TypeTicket.VIP);
            t.setPrix(evenement.getPrixVip());
            liste.add(t);
        }

        int standard = Math.max(0, evenement.getCapaciteTotale() - evenement.getCapaciteVip());
        for (int i = 0; i < standard; i++) {
            Ticket t = new Ticket();
            t.setEvenement(evenement);
            t.setTypeTicket(Ticket.TypeTicket.STANDARD);
            t.setPrix(evenement.getPrixStandard());
            liste.add(t);
        }

        if (!liste.isEmpty()) ticketDao.enregistrerEnLot(liste);
    }

    // ---- Achat de billet : atomique, avec génération QR ----
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public Ticket acheterTicket(Long evenementId, Ticket.TypeTicket type, Client client)
            throws Exception {

        // Chercher un ticket disponible (premier disponible du type demandé)
        List<Ticket> disponibles =
            ticketDao.trouverDisponiblesParEvenement(evenementId, type);

        if (disponibles.isEmpty()) {
            throw new IllegalStateException(
                "Plus de tickets " + type.name() + " disponibles pour cet événement.");
        }

        Ticket ticket = disponibles.get(0);
        ticket.setClient(client);
        ticket.setEstVendu(true);
        ticket.setDateAchat(new Date());

        // Générer le QR code sécurisé
        byte[] qr = QRCodeGenerator.generer(ticket.getReference(), 300);
        ticket.setQrCodeData(qr);

        return ticketDao.mettreAJour(ticket);
    }

    // ---- Validation QR à l'entrée ----
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public String validerQR(String contenuScan) {
        String reference = QRCodeGenerator.validerEtExtraireReference(contenuScan);
        if (reference == null) return "QR invalide ou falsifié.";

        Ticket ticket = ticketDao.trouverParReference(reference);
        if (ticket == null)    return "Billet introuvable.";
        if (!ticket.isEstVendu()) return "Ce billet n'a pas été acheté.";
        if (ticket.isEstUtilise()) return "Billet déjà utilisé le " + ticket.getDateUtilisation() + ".";

        ticket.setEstUtilise(true);
        ticket.setDateUtilisation(new Date());
        ticketDao.mettreAJour(ticket);

        return "OK:" + ticket.getEvenement().getTitre() + "|" +
               (ticket.getClient() != null
                   ? ticket.getClient().getPrenom() + " " + ticket.getClient().getNom()
                   : "N/A") + "|" + ticket.getTypeTicket().name();
    }

    // ---- Queries organisateur ----
    public List<Evenement> trouverEvenementsParOrganisateur(Long organisateurId) {
        return evenementDao.trouverParOrganisateur(organisateurId);
    }

    public List<Evenement> trouverTous() {
        return evenementDao.trouverTous();
    }

    public Evenement trouverParId(Long id) {
        return evenementDao.trouverParId(id);
    }

    public long compterBilletsVendusParOrganisateur(Long organisateurId) {
        long total = 0;
        for (Evenement e : trouverEvenementsParOrganisateur(organisateurId))
            total += ticketDao.compterTicketsVendusParEvenement(e.getId());
        return total;
    }

    public long compterEvenementsParOrganisateur(Long organisateurId) {
        List<Evenement> list = trouverEvenementsParOrganisateur(organisateurId);
        return list != null ? list.size() : 0;
    }

    public long compterTicketsDisponibles(Long evenementId, Ticket.TypeTicket type) {
        return ticketDao.compterTicketsDisponiblesParEvenement(evenementId, type);
    }

    public long compterTicketsVendus(Long evenementId) {
        return ticketDao.compterTicketsVendusParEvenement(evenementId);
    }

    public List<Ticket> trouverTicketsParClient(Long clientId) {
        return ticketDao.trouverParClient(clientId);
    }

    public List<Ticket> trouverTicketsParEvenement(Long evenementId) {
        return ticketDao.trouverParEvenement(evenementId);
    }

    public Evenement mettreAJour(Evenement evenement) {
        return evenementDao.mettreAJour(evenement);
    }
}
