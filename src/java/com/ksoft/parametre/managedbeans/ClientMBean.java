package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.parametre.entities.Client;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.annotation.PostConstruct;
import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.ViewScoped;

import org.omnifaces.util.Ajax;
import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Managed Bean JSF pour la gestion des clients.
 * <p>
 * Accessible depuis le back-office du gérant.
 * Un client est une personne inscrite sur la plateforme
 * qui peut acheter des billets pour des événements.
 *
 * @author projet-glsi3
 */
@ManagedBean
@ViewScoped
public class ClientMBean implements Serializable {

    private static final long serialVersionUID = 1L;

    @EJB
    private PersonneServiceBeanLocal personneService;

    private Client formClient;
    private Client selectedClient;
    private List<Client> listeClients = new ArrayList<>();

    public ClientMBean() {
        formClient = new Client();
        selectedClient = new Client();
    }

    @PostConstruct
    public void init() {
        // La liste est chargée via le getter à chaque rendu.
    }

    public void onRowSelect() {
        if (selectedClient != null && selectedClient.getId() != null) {
            formClient = selectedClient;
        }
    }

    public void nouveau() {
        formClient = new Client();
        selectedClient = new Client();
    }

    /**
     * Crée ou met à jour un client.
     * Vérifie l'unicité de l'email avant toute création.
     */
    public void enregistrer() {
        MessageBean messageBean = new MessageBean();

        try {
            if (formClient.getId() != null) {
                personneService.modifier(formClient);
                messageBean.addMessageSucces("Client modifié avec succès.");
            } else {
                if (personneService.findByEmail(formClient.getEmail()) != null) {
                    messageBean.addMessageWarn(
                            "Un compte existe déjà avec l'email : "
                                    + formClient.getEmail());
                    return;
                }
                personneService.inscrireClient(formClient);
                messageBean.addMessageSucces("Client créé avec succès.");
            }

            formClient = new Client();
            selectedClient = new Client();

        } catch (Exception e) {
            messageBean.addErrorMessage("Erreur : " + e.getMessage());
        }
    }

    public void confirmSupprimer() {
        Ajax.oncomplete("PF('confirmSupprimerClient').show()");
    }

    public void supprimer() {
        MessageBean messageBean = new MessageBean();

        if (selectedClient == null || selectedClient.getId() == null) {
            messageBean.addMessageWarn("Aucun client sélectionné.");
            return;
        }

        try {
            personneService.supprimer(selectedClient.getId());
            messageBean.addMessageSucces("Client supprimé avec succès.");
            formClient = new Client();
            selectedClient = new Client();
        } catch (Exception e) {
            messageBean.addErrorMessage(
                    "Impossible de supprimer ce client. "
                            + "Il possède peut-être des billets associés.");
        }
    }

    // --- Getters & Setters ---

    public List<Client> getListeClients() {
        listeClients.clear();
        personneService.selectionnerTout().forEach(p -> {
            if (p instanceof Client) {
                listeClients.add((Client) p);
            }
        });
        return listeClients;
    }

    public void setListeClients(List<Client> listeClients) {
        this.listeClients = listeClients;
    }

    public Client getFormClient() {
        return formClient;
    }

    public void setFormClient(Client formClient) {
        this.formClient = formClient;
    }

    public Client getSelectedClient() {
        return selectedClient;
    }

    public void setSelectedClient(Client selectedClient) {
        this.selectedClient = selectedClient;
    }
}