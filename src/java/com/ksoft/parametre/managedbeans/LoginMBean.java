package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.utils.MarketUtils;
import com.ksoft.parametre.entities.Gerant;
import com.ksoft.parametre.entities.Personne;

import java.io.IOException;
import java.io.Serializable;
import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.SessionScoped;
import javax.faces.context.ExternalContext;
import javax.faces.context.FacesContext;

import com.ksoft.parametre.services.PersonneServiceBeanLocal;

/**
 * Managed Bean de gestion de la session utilisateur.
 *
 * @author projet-glsi3
 * @SessionScoped : ce bean vit pendant toute la session HTTP de l'utilisateur.
 */
@ManagedBean(name = "loginMBean")
@SessionScoped
public class LoginMBean implements Serializable {

    private static final long serialVersionUID = 1L;

    @EJB
    private PersonneServiceBeanLocal personneService;

    private String email;
    private String motDePasse;
    private Personne utilisateurConnecte;

    /**
     * Connexion par email + mot de passe.
     * <p>
     * Lit le password_hash depuis personne (champ commun à tous les types).
     * Retourne la page de destination ou null en cas d'échec.
     */
    public String connecter() {
        MessageBean messageBean = new MessageBean();

        try {
            Personne personne = personneService.findByEmail(this.email);

            if (personne == null) {
                messageBean.addErrorMessage("Email ou mot de passe incorrect.");
                return null;
            }

            // Hash du mot de passe saisi pour comparaison
            String hash = MarketUtils.codeCrypter(this.motDePasse);

            // Comparaison avec le hash stocké sur Personne
            if (personne.getPasswordHash() == null
                    || !hash.equals(personne.getPasswordHash())) {
                messageBean.addErrorMessage("Email ou mot de passe incorrect.");
                return null;
            }

            // Connexion réussie
            this.utilisateurConnecte = personne;
            this.motDePasse = null;

            return "/admin/evenement.xhtml?faces-redirect=true";

        } catch (Exception e) {
            // Remonte jusqu'à la vraie cause (EJBException encapsule)
            Throwable cause = e;
            while (cause.getCause() != null) {
                cause = cause.getCause();
            }
            messageBean.addErrorMessage("Erreur : " + cause.getMessage());
            return null;
        }
    }

    /**
     * Déconnecte l'utilisateur et invalide la session.
     */
    public void deconnecter() {
        try {
            ExternalContext ec = FacesContext.getCurrentInstance().getExternalContext();
            ec.invalidateSession();
            ec.redirect(ec.getRequestContextPath() + "/login.xhtml");
        } catch (IOException e) {
            // Laisse JSF gérer
        }
    }

    /**
     * Indique si l'utilisateur connecté est un Gérant.
     * Utilisé dans layoutmenu.xhtml pour afficher/masquer les menus admin.
     */
    public boolean isGerant() {
        return utilisateurConnecte instanceof Gerant;
    }

    // --- Getters & Setters ---

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getMotDePasse() {
        return motDePasse;
    }

    public void setMotDePasse(String motDePasse) {
        this.motDePasse = motDePasse;
    }

    public Personne getUtilisateurConnecte() {
        return utilisateurConnecte;
    }

    public void setUtilisateurConnecte(Personne p) {
        this.utilisateurConnecte = p;
    }
}