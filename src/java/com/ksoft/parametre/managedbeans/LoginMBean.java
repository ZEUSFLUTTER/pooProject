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
 * @SessionScoped : ce bean vit pendant toute la session HTTP de l'utilisateur.
 * C'est le seul bean qui doit être SessionScoped — les autres sont ViewScoped.
 *
 * Gère :
 *   - La connexion par email + mot de passe hashé
 *   - Le stockage de l'utilisateur connecté en session
 *   - La déconnexion et l'invalidation de session
 *   - La redirection selon le rôle (Gerant ou Organisateur)
 *
 * @author projet-glsi3
 */
@ManagedBean(name = "loginMBean")
@SessionScoped
public class LoginMBean implements Serializable {

    private static final long serialVersionUID = 1L;

    @EJB
    private PersonneServiceBeanLocal personneService;

    /** Email saisi dans le formulaire de login. */
    private String email;

    /** Mot de passe en clair saisi dans le formulaire (jamais stocké en base). */
    private String motDePasse;

    /** Personne actuellement connectée, stockée en session. */
    private Personne utilisateurConnecte;

    /**
     * Tente de connecter l'utilisateur avec l'email et le mot de passe saisis.
     *
     * Le mot de passe est hashé en SHA-256 via MarketUtils.codeCrypter()
     * avant comparaison avec le hash stocké en base.
     *
     * Redirection :
     *   - Gerant      → /admin/evenement.xhtml
     *   - Organisateur → /admin/evenement.xhtml
     *   - Inconnu      → message d'erreur, reste sur login.xhtml
     *
     * @return la navigation JSF, ou null si échec
     */
    public String connecter() {
        MessageBean messageBean = new MessageBean();

        try {
            // Recherche de la personne par email
            Personne personne = personneService.findByEmail(this.email);

            if (personne == null) {
                messageBean.addErrorMessage("Email ou mot de passe incorrect.");
                return null;
            }

            // Vérification du mot de passe : on hash le saisi et on compare
            String motDePasseHash = MarketUtils.codeCrypter(this.motDePasse);

            // Seul le Gerant a un mot de passe en base dans notre modèle
            if (personne instanceof Gerant) {
                Gerant gerant = (Gerant) personne;
                if (!motDePasseHash.equals(gerant.getPasswordHash())) {
                    messageBean.addErrorMessage("Email ou mot de passe incorrect.");
                    return null;
                }
            }
            // Pour Organisateur et Client : pas de mot de passe dans ce modèle.
            // À compléter si l'authentification par mot de passe est requise pour eux.

            // Connexion réussie : on stocke l'utilisateur en session
            this.utilisateurConnecte = personne;
            this.motDePasse = null; // on efface le mot de passe de la mémoire

            // Redirection vers la page principale
            return "/admin/evenement.xhtml?faces-redirect=true";

        } catch (Exception e) {
            messageBean.addErrorMessage("Erreur lors de la connexion : " + e.getMessage());
            return null;
        }
    }

    /**
     * Déconnecte l'utilisateur, invalide la session HTTP et redirige vers login.
     */
    public void deconnecter() {
        try {
            ExternalContext externalContext = FacesContext.getCurrentInstance().getExternalContext();
            // Invalidation complète de la session : efface tous les beans SessionScoped
            externalContext.invalidateSession();
            externalContext.redirect(externalContext.getRequestContextPath() + "/login.xhtml");
        } catch (IOException e) {
            // En cas d'erreur de redirection, on laisse JSF gérer
        }
    }

    /**
     * Indique si l'utilisateur connecté est un Gérant (admin).
     * Utilisé dans les pages pour afficher/masquer des sections réservées au gérant.
     *
     * @return true si l'utilisateur connecté est une instance de Gerant
     */
    public boolean isGerant() {
        return utilisateurConnecte instanceof Gerant;
    }

    /**
     * Appelée au chargement de index.xhtml.
     * Si l'utilisateur est déjà connecté, redirige vers le tableau de bord.
     * Sinon redirige vers login.xhtml.
     */
    public void redirigerSiConnecte() {
        try {
            ExternalContext ec = FacesContext.getCurrentInstance().getExternalContext();
            if (utilisateurConnecte != null) {
                ec.redirect(ec.getRequestContextPath() + "/admin/evenement.xhtml");
            } else {
                ec.redirect(ec.getRequestContextPath() + "/login.xhtml");
            }
        } catch (IOException e) {
            // Laisse JSF gérer
        }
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

    public void setUtilisateurConnecte(Personne utilisateurConnecte) {
        this.utilisateurConnecte = utilisateurConnecte;
    }
}