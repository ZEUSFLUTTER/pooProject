package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.parametre.entities.Billet;
import com.ksoft.parametre.entities.Evenement;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.ViewScoped;

import com.ksoft.parametre.services.BilletServiceBeanLocal;
import com.ksoft.parametre.services.EvenementServiceBeanLocal;

/**
 * Managed Bean JSF pour la gestion des billets.
 * <p>
 * Deux usages principaux :
 * 1. Côté client : voir les billets disponibles d'un événement et en acheter un.
 * 2. Côté gérant : consulter tous les billets vendus, vérifier un QR code.
 *
 * @author projet-glsi3
 */
@ManagedBean
@ViewScoped
public class BilletMBean implements Serializable {

    private static final long serialVersionUID = 1L;

    @EJB
    private BilletServiceBeanLocal billetService;

    @EJB
    private EvenementServiceBeanLocal evenementService;

    /**
     * Billet sélectionné dans le tableau.
     */
    private Billet selectedBillet;

    /**
     * Liste affichée selon le contexte (tous les billets, ou billets d'un événement).
     */
    private List<Billet> listeBillets = new ArrayList<>();

    /**
     * Événement actuellement sélectionné pour filtrer les billets.
     */
    private Evenement evenementSelectionne;

    /**
     * Token saisi manuellement pour la vérification QR code côté gérant.
     * En pratique ce champ sera rempli automatiquement par le scan.
     */
    private String tokenVerification;

    /**
     * Résultat de la vérification du QR code (null = pas encore vérifié).
     */
    private Billet billetVerifie;

    public BilletMBean() {
        selectedBillet = new Billet();
    }

    /**
     * Retourne les billets disponibles pour l'événement sélectionné.
     * Appelé depuis la page client lors de la sélection d'un événement.
     */
    public void chargerBilletsDisponibles() {
        if (evenementSelectionne != null && evenementSelectionne.getId() != null) {
            listeBillets = billetService.findBilletsDisponibles(
                    evenementSelectionne.getId());
        }
    }

    /**
     * Effectue l'achat du billet sélectionné par le client connecté.
     * <p>
     * Dans cette version, l'id du client est passé en paramètre.
     * Quand la gestion de session sera en place, il sera récupéré
     * depuis la session (ex : via Util.getUserId()).
     *
     * @param clientId identifiant du client acheteur
     */
    public void acheter(Long clientId) {
        MessageBean messageBean = new MessageBean();

        if (selectedBillet == null || selectedBillet.getId() == null) {
            messageBean.addMessageWarn("Aucun billet sélectionné.");
            return;
        }

        try {
            Billet billetAchete = billetService.acheter(
                    selectedBillet.getId(), clientId);
            messageBean.addMessageSucces(
                    "Billet acheté avec succès. QR code : "
                            + billetAchete.getQrCodeToken());

            // Recharge la liste pour retirer le billet acheté
            chargerBilletsDisponibles();

        } catch (IllegalStateException e) {
            messageBean.addMessageWarn(e.getMessage());
        } catch (Exception e) {
            messageBean.addErrorMessage("Erreur lors de l'achat : " + e.getMessage());
        }
    }

    /**
     * Vérifie l'authenticité d'un billet via son token QR code.
     * Utilisé à l'entrée de l'événement par le gérant ou l'organisateur.
     * Le résultat est stocké dans billetVerifie pour affichage dans la page.
     */
    public void verifierQrCode() {
        MessageBean messageBean = new MessageBean();

        if (tokenVerification == null || tokenVerification.trim().isEmpty()) {
            messageBean.addMessageWarn("Veuillez saisir ou scanner un token.");
            return;
        }

        billetVerifie = billetService.verifierQrCode(tokenVerification.trim());

        if (billetVerifie == null) {
            messageBean.addErrorMessage(
                    "Billet invalide. Ce QR code n'est pas reconnu.");
        } else if (!billetVerifie.isAchete()) {
            messageBean.addMessageWarn(
                    "Ce billet existe mais n'a pas encore été acheté.");
        } else {
            messageBean.addMessageSucces("Billet valide.");
        }
    }

    // --- Getters & Setters ---

    public List<Billet> getListeBillets() {
        return listeBillets;
    }

    public void setListeBillets(List<Billet> listeBillets) {
        this.listeBillets = listeBillets;
    }

    public Billet getSelectedBillet() {
        return selectedBillet;
    }

    public void setSelectedBillet(Billet selectedBillet) {
        this.selectedBillet = selectedBillet;
    }

    public Evenement getEvenementSelectionne() {
        return evenementSelectionne;
    }

    public void setEvenementSelectionne(Evenement evenementSelectionne) {
        this.evenementSelectionne = evenementSelectionne;
    }

    public String getTokenVerification() {
        return tokenVerification;
    }

    public void setTokenVerification(String tokenVerification) {
        this.tokenVerification = tokenVerification;
    }

    public Billet getBilletVerifie() {
        return billetVerifie;
    }

    public void setBilletVerifie(Billet billetVerifie) {
        this.billetVerifie = billetVerifie;
    }
}