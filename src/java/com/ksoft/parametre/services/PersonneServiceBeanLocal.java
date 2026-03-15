package com.ksoft.parametre.services;

import com.ksoft.servicegeneric.BaseServiceBeanLocal;
import com.ksoft.parametre.entities.Client;
import com.ksoft.parametre.entities.Gerant;
import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.parametre.entities.Personne;

import java.util.List;
import javax.ejb.Local;

/**
 * Interface locale du service de gestion des personnes.
 *
 * @author projet-glsi3
 */
@Local
public interface PersonneServiceBeanLocal extends BaseServiceBeanLocal<Personne, Long> {

    /**
     * Recherche une personne par son adresse email.
     * Utile pour l'authentification et pour éviter les doublons.
     *
     * @param email adresse email à rechercher
     * @return la personne correspondante, ou null si introuvable
     */
    Personne findByEmail(String email);

    /**
     * Retourne uniquement les organisateurs.
     * Requête directe sur la table organisateur — plus fiable que filtrer
     * selectionnerTout() avec instanceof.
     */
    List<Organisateur> findAllOrganisateurs();

    /**
     * Retourne uniquement les clients.
     */
    List<Client> findAllClients();

    void inscrireOrganisateur(Organisateur organisateur);

    /**
     * Crée et persiste un nouveau compte Client.
     *
     * @param client le client à enregistrer
     */
    void inscrireClient(Client client);

    /**
     * Crée et persiste un compte Gerant.
     * Réservé à l'initialisation ou à l'administration interne.
     *
     * @param gerant le gérant à enregistrer
     */
    void inscrireGerant(Gerant gerant);
}