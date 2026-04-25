package services;

import java.util.List;

import entities.Reservation;

public interface ReservationService {
    Reservation acheterBillet(Integer clientId, Integer billetId, Integer quantite);
    Reservation marquerCommeUtilisee(String numeroRecu);
    Reservation trouver(Integer id);
    Reservation trouverParNumeroRecu(String numeroRecu);
    List<Reservation> listerParClient(Integer clientId);
    List<Reservation> listerTout();
}
