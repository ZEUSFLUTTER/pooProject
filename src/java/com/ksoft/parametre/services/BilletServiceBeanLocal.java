package com.ksoft.parametre.services;

import com.ksoft.servicegeneric.BaseServiceBeanLocal;
import com.ksoft.parametre.entities.Billet;

import java.util.List;
import javax.ejb.Local;

/**
 * Interface locale du service de gestion des billets.
 * <p>
 * Les opérations CRUD de base sont héritées de BaseServiceBeanLocal.
 * On y ajoute la logique métier liée à l'achat et à la vérification des billets.
 *
 * @author projet-glsi3
 */
@Local
public interface BilletServiceBeanLocal extends BaseServiceBeanLocal<Billet, Long> {

    /**
     * Retourne les billets disponibles (non achetés) pour un événement donné.
     *
     * @param evenementId identifiant de l'événement
     * @return liste des billets dont le buyer est null
     */
    List<Billet> findBilletsDisponibles(Long evenementId);

    /**
     * Retourne tous les billets achetés par un client donné.
     *
     * @param clientId identifiant du client
     * @return liste des billets du client
     */
    List<Billet> findBilletsByClient(Long clientId);

    /**
     * Effectue l'achat d'un billet par un client (relation "Acheter" du diagramme).
     * <p>
     * Cette méthode :
     * 1. Vérifie que le billet n'est pas déjà acheté
     * 2. Associe le client au billet
     * 3. Enregistre la date d'achat
     *
     * @param billetId identifiant du billet à acheter
     * @param clientId identifiant du client acheteur
     * @return le billet mis à jour
     * @throws IllegalStateException si le billet est déjà acheté
     */
    Billet acheter(Long billetId, Long clientId);

    /**
     * Vérifie l'authenticité d'un billet via son QR code token.
     * Utilisé à l'entrée d'un événement pour valider le billet présenté.
     *
     * @param qrCodeToken le token extrait du QR code scanné
     * @return le billet correspondant, ou null si le token est invalide
     */
    Billet verifierQrCode(String qrCodeToken);
}