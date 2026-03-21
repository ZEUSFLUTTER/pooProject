package com.ksoft.parametre.managedbeans;

import com.admin.managedbeans.MessageBean;
import com.ksoft.utils.MarketUtils;
import com.ksoft.parametre.entities.Client;
import com.ksoft.parametre.entities.Gerant;
import com.ksoft.parametre.entities.Organisateur;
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
 * <p>
 * Portée SessionScoped : ce bean vit pendant toute la session HTTP
 * de l'utilisateur connecté.
 * <p>
 * Rôles supportés et destinations post-connexion :
 * - Gerant      -> /admin/organisateur.xhtml
 * - Organisateur -> /admin/evenement.xhtml
 * - Client      -> /admin/evenement.xhtml
 *
 * @author projet-glsi3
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
     * Authentifie l'utilisateur par email et mot de passe.
     * <p>
     * Le mot de passe saisi est hashé en SHA-256 via MarketUtils.codeCrypter
     * puis comparé au hash stocké en base. En cas de succès, redirige vers
     * la page d'accueil correspondant au rôle de l'utilisateur.
     *
     * @return la navigation string JSF avec faces-redirect, ou null en cas d'échec
     */
    public String connecter() {
        MessageBean messageBean = new MessageBean();

        try {
            Personne personne = personneService.findByEmail(this.email);

            if (personne == null) {
                messageBean.addErrorMessage("Email ou mot de passe incorrect.");
                return null;
            }

            String hash = MarketUtils.codeCrypter(this.motDePasse);

            if (personne.getPasswordHash() == null
                    || !hash.equals(personne.getPasswordHash())) {
                messageBean.addErrorMessage("Email ou mot de passe incorrect.");
                return null;
            }

            // Connexion réussie : on conserve l'objet complet en session
            this.utilisateurConnecte = personne;
            this.motDePasse = null;

            // Redirection selon le rôle
            if (personne instanceof Gerant) {
                return "/admin/organisateur.xhtml?faces-redirect=true";
            } else if (personne instanceof Organisateur) {
                return "/admin/evenement.xhtml?faces-redirect=true";
            } else {
                // Client ou tout autre rôle futur
                return "/admin/evenement.xhtml?faces-redirect=true";
            }

        } catch (Exception e) {
            Throwable cause = e;
            while (cause.getCause() != null) {
                cause = cause.getCause();
            }
            messageBean.addErrorMessage("Erreur : " + cause.getMessage());
            return null;
        }
    }

    /**
     * Déconnecte l'utilisateur en invalidant la session HTTP,
     * puis redirige vers la page de connexion.
     */
    public void deconnecter() {
        try {
            ExternalContext ec = FacesContext.getCurrentInstance().getExternalContext();
            ec.invalidateSession();
            ec.redirect(ec.getRequestContextPath() + "/login.xhtml");
        } catch (IOException e) {
            // JSF gère la redirection si une exception survient ici
        }
    }

    /**
     * Indique si l'utilisateur connecté est un Gérant.
     * Utilisé dans layoutmenu.xhtml pour afficher les menus réservés au gérant.
     *
     * @return true si l'utilisateur connecté est une instance de Gerant
     */
    public boolean isGerant() {
        return utilisateurConnecte instanceof Gerant;
    }

    /**
     * Indique si l'utilisateur connecté est un Organisateur.
     * Peut être utilisé dans les vues pour conditionner l'affichage.
     *
     * @return true si l'utilisateur connecté est une instance de Organisateur
     */
    public boolean isOrganisateur() {
        return utilisateurConnecte instanceof Organisateur;
    }

    /**
     * Indique si l'utilisateur connecté est un Client.
     *
     * @return true si l'utilisateur connecté est une instance de Client
     */
    public boolean isClient() {
        return utilisateurConnecte instanceof Client;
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