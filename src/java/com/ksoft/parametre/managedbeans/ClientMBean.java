package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.parametre.entities.Client;
import com.ksoft.utils.MarketUtils;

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

    /**
     * Mot de passe en clair saisi dans le formulaire.
     */
    private String motDePasse;

    public ClientMBean() {
        formClient = new Client();
        selectedClient = new Client();
    }

    @PostConstruct
    public void init() {
    }

    /**
     * Charge selectedClient dans formClient pour modification.
     */
    public void onRowSelect() {
        if (selectedClient != null && selectedClient.getId() != null) {
            formClient = selectedClient;
        }
    }

    public void nouveau() {
        formClient = new Client();
        selectedClient = new Client();
        motDePasse = null;
    }

    public void enregistrer() {
        MessageBean messageBean = new MessageBean();
        try {
            if (formClient.getId() != null) {
                if (motDePasse != null && !motDePasse.trim().isEmpty()) {
                    formClient.setPasswordHash(MarketUtils.codeCrypter(motDePasse));
                }
                personneService.modifier(formClient);
                messageBean.addMessageSucces("Client modifie avec succes.");
            } else {
                if (personneService.findByEmail(formClient.getEmail()) != null) {
                    messageBean.addMessageWarn(
                            "Un compte existe deja avec l'email : " + formClient.getEmail());
                    return;
                }
                if (motDePasse != null && !motDePasse.trim().isEmpty()) {
                    formClient.setPasswordHash(MarketUtils.codeCrypter(motDePasse));
                }
                personneService.inscrireClient(formClient);
                messageBean.addMessageSucces("Client cree avec succes.");
            }
            formClient = new Client();
            selectedClient = new Client();
            motDePasse = null;
        } catch (Exception e) {
            Throwable cause = e;
            while (cause.getCause() != null) {
                cause = cause.getCause();
            }
            messageBean.addErrorMessage("Erreur : " + cause.getMessage());
        }
    }

    public void confirmSupprimer() {
        Ajax.oncomplete("PF('confirmSupprimerClient').show()");
    }

    public void supprimer() {
        MessageBean messageBean = new MessageBean();
        if (selectedClient == null || selectedClient.getId() == null) {
            messageBean.addMessageWarn("Aucun client selectionne.");
            return;
        }
        try {
            personneService.supprimer(selectedClient.getId());
            messageBean.addMessageSucces("Client supprime avec succes.");
            formClient = new Client();
            selectedClient = new Client();
        } catch (Exception e) {
            messageBean.addErrorMessage(
                    "Impossible de supprimer. Il possede peut-etre des billets.");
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

    public void setListeClients(List<Client> l) {
        this.listeClients = l;
    }

    public Client getFormClient() {
        return formClient;
    }

    public void setFormClient(Client c) {
        this.formClient = c;
    }

    public Client getSelectedClient() {
        return selectedClient;
    }

    public void setSelectedClient(Client c) {
        this.selectedClient = c;
    }

    public String getMotDePasse() {
        return motDePasse;
    }

    public void setMotDePasse(String motDePasse) {
        this.motDePasse = motDePasse;
    }
}