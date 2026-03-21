package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.utils.MarketUtils;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.ViewScoped;

import org.omnifaces.util.Ajax;
import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Managed Bean JSF pour la gestion des organisateurs.
 *
 * @author projet-glsi3
 */
@ManagedBean
@ViewScoped
public class OrganisateurMBean implements Serializable {

    private static final long serialVersionUID = 1L;

    @EJB
    private PersonneServiceBeanLocal personneService;

    private Organisateur formOrganisateur;
    private Organisateur selectedOrganisateur;
    private String motDePasse;

    public OrganisateurMBean() {
        formOrganisateur = new Organisateur();
        selectedOrganisateur = new Organisateur();
    }

    public void onRowSelect() {
        if (selectedOrganisateur != null && selectedOrganisateur.getId() != null) {
            formOrganisateur = selectedOrganisateur;
        }
    }

    public void nouveau() {
        formOrganisateur = new Organisateur();
        selectedOrganisateur = new Organisateur();
        motDePasse = null;
    }

    public void enregistrer() {
        MessageBean messageBean = new MessageBean();
        try {
            if (formOrganisateur.getId() != null) {
                if (motDePasse != null && !motDePasse.trim().isEmpty()) {
                    formOrganisateur.setPasswordHash(MarketUtils.codeCrypter(motDePasse));
                }
                personneService.modifier(formOrganisateur);
                messageBean.addMessageSucces("Organisateur modifie avec succes.");
            } else {
                if (personneService.findByEmail(formOrganisateur.getEmail()) != null) {
                    messageBean.addMessageWarn(
                            "Un compte existe deja avec l'email : " + formOrganisateur.getEmail());
                    return;
                }
                if (motDePasse != null && !motDePasse.trim().isEmpty()) {
                    formOrganisateur.setPasswordHash(MarketUtils.codeCrypter(motDePasse));
                }
                personneService.inscrireOrganisateur(formOrganisateur);
                messageBean.addMessageSucces("Organisateur cree avec succes.");
            }
            formOrganisateur = new Organisateur();
            selectedOrganisateur = new Organisateur();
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
        Ajax.oncomplete("PF('confirmSupprimerOrganisateur').show()");
    }

    public void supprimer() {
        MessageBean messageBean = new MessageBean();
        if (selectedOrganisateur == null || selectedOrganisateur.getId() == null) {
            messageBean.addMessageWarn("Aucun organisateur selectionne.");
            return;
        }
        try {
            personneService.supprimer(selectedOrganisateur.getId());
            messageBean.addMessageSucces("Organisateur supprime avec succes.");
            formOrganisateur = new Organisateur();
            selectedOrganisateur = new Organisateur();
        } catch (Exception e) {
            messageBean.addErrorMessage("Impossible de supprimer.");
        }
    }

    /**
     * Appel direct au service à chaque rendu — même pattern que DepartementMBean.
     * Garantit que JSF a toujours des données fraîches au moment du rendu.
     */
    public List<Organisateur> getListeOrganisateurs() {
        System.err.println("[MBEAN] personneService=" + personneService
                + " | bean instance=" + this.hashCode());
        if (personneService == null) {
            System.err.println("[MBEAN] INJECTION EJB NULLE !");
            return new ArrayList<>();
        }
        List<Organisateur> liste = personneService.findAllOrganisateurs();
        System.err.println("[MBEAN] liste.size()=" + liste.size());
        return liste;
    }

    public Organisateur getFormOrganisateur() {
        return formOrganisateur;
    }

    public void setFormOrganisateur(Organisateur o) {
        this.formOrganisateur = o;
    }

    public Organisateur getSelectedOrganisateur() {
        return selectedOrganisateur;
    }

    public void setSelectedOrganisateur(Organisateur o) {
        this.selectedOrganisateur = o;
    }

    public String getMotDePasse() {
        return motDePasse;
    }

    public void setMotDePasse(String motDePasse) {
        this.motDePasse = motDePasse;
    }
}