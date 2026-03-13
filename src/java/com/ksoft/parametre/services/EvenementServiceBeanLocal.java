package com.ksoft.parametre.services;

import com.ksoft.servicegeneric.BaseServiceBeanLocal;
import com.ksoft.parametre.entities.Evenement;

import java.util.List;
import javax.ejb.Local;

/**
 * Interface locale du service de gestion des événements.
 * <p>
 * Hérite de toutes les opérations CRUD génériques via BaseServiceBeanLocal.
 * On y ajoute uniquement les requêtes métier spécifiques aux événements.
 *
 * @author projet-glsi3
 */
@Local
public interface EvenementServiceBeanLocal extends BaseServiceBeanLocal<Evenement, Long> {

    /**
     * Retourne uniquement les événements publiés (visibles par les clients).
     *
     * @return liste des événements publiés, triés par date
     */
    List<Evenement> findEvenementsPublies();

    /**
     * Retourne tous les événements créés par un organisateur donné.
     *
     * @param organisateurId identifiant de l'organisateur
     * @return liste des événements de cet organisateur
     */
    List<Evenement> findByOrganisateur(Long organisateurId);

    /**
     * Publie un événement et génère automatiquement ses billets.
     * <p>
     * Cette méthode :
     * 1. Marque l'événement comme publié
     * 2. Génère autant de billets que la capacité de l'événement
     * 3. Chaque billet reçoit un QR code token unique (UUID)
     *
     * @param evenementId identifiant de l'événement à publier
     * @throws IllegalStateException si l'événement est déjà publié
     */
    void publierEvenement(Long evenementId);
}