package controller;

import entities.Personne;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.enterprise.inject.Instance;
import jakarta.faces.application.FacesMessage;
import jakarta.faces.context.FacesContext;
import jakarta.inject.Inject;
import jakarta.inject.Named;
import java.io.IOException;

/**
 * Helper de sécurité RBAC.
 *
 * CORRECTION : SecurityHelper est @ApplicationScoped (singleton).
 * Il ne peut PAS injecter directement AuthController @SessionScoped via @Inject simple :
 * cela provoquerait une erreur WELD-001303 (portée plus longue ne peut pas
 * contenir une portée plus courte sans proxy).
 *
 * Solution : jakarta.enterprise.inject.Instance<AuthController> — le conteneur CDI
 * crée un proxy contextuel qui résout la bonne instance de session à chaque appel.
 */
@Named("securityHelper")
@ApplicationScoped
public class SecurityHelper {

    @Inject
    private Instance<AuthController> authInstance;

    private AuthController auth() {
        return authInstance.get();
    }

    public boolean isAuthenticated() {
        try {
            return auth() != null && auth().getUtilisateurConnecte() != null;
        } catch (Exception e) { return false; }
    }

    public boolean isGerant() {
        return isAuthenticated() &&
               auth().getUtilisateurConnecte().getRole() == Personne.Role.GERANT;
    }

    public boolean isOrganisateur() {
        return isAuthenticated() &&
               auth().getUtilisateurConnecte().getRole() == Personne.Role.ORGANISATEUR;
    }

    public boolean isClient() {
        return isAuthenticated() &&
               auth().getUtilisateurConnecte().getRole() == Personne.Role.CLIENT;
    }

    public boolean isEmploye() {
        return isAuthenticated() &&
               auth().getUtilisateurConnecte().getRole() == Personne.Role.EMPLOYE;
    }

    /** Vrai si l'utilisateur peut valider des billets (ORGANISATEUR ou EMPLOYE). */
    public boolean peutValiderBillets() {
        return isOrganisateur() || isEmploye();
    }

    public void redirectToLogin() {
        try {
            FacesContext.getCurrentInstance()
                .getExternalContext().redirect("login.xhtml");
        } catch (Exception e) {
            System.err.println("Erreur redirection login : " + e.getMessage());
        }
    }

    public void redirectToUnauthorized() {
        try {
            FacesContext.getCurrentInstance()
                .getExternalContext().redirect("login.xhtml?error=unauthorized");
        } catch (Exception e) {
            System.err.println("Erreur redirection unauthorized : " + e.getMessage());
        }
    }

    // ── Méthodes statiques conservées pour compatibilité avec l'existant ──

    public static boolean checkAuthentication(AuthController authController) {
        if (authController == null || authController.getUtilisateurConnecte() == null) {
            try {
                FacesContext.getCurrentInstance()
                    .getExternalContext().redirect("login.xhtml");
                return false;
            } catch (IOException e) { return false; }
        }
        return true;
    }

    public static boolean checkRole(AuthController authController, Personne.Role requiredRole) {
        if (!checkAuthentication(authController)) return false;
        Personne.Role userRole = authController.getUtilisateurConnecte().getRole();
        if (!userRole.equals(requiredRole)) {
            try {
                FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_ERROR,
                        "Accès refusé", "Vous n'avez pas les droits pour accéder à cette page."));
                FacesContext.getCurrentInstance().getExternalContext()
                    .redirect(getDefaultPageForRole(userRole));
                return false;
            } catch (IOException e) { return false; }
        }
        return true;
    }

    public static boolean checkAnyRole(AuthController authController, Personne.Role... allowedRoles) {
        if (!checkAuthentication(authController)) return false;
        Personne.Role userRole = authController.getUtilisateurConnecte().getRole();
        for (Personne.Role r : allowedRoles) {
            if (userRole.equals(r)) return true;
        }
        try {
            FacesContext.getCurrentInstance().addMessage(null,
                new FacesMessage(FacesMessage.SEVERITY_ERROR,
                    "Accès refusé", "Droits insuffisants."));
            FacesContext.getCurrentInstance().getExternalContext()
                .redirect(getDefaultPageForRole(userRole));
            return false;
        } catch (IOException e) { return false; }
    }

    private static String getDefaultPageForRole(Personne.Role role) {
        switch (role) {
            case GERANT:       return "dashboard_home.xhtml";
            case ORGANISATEUR: return "dashboard_orga.xhtml";
            case CLIENT:       return "dashboard_client.xhtml";
            case EMPLOYE:      return "scan_qr.xhtml";
            default:           return "index.xhtml";
        }
    }

    public static boolean isGerant(AuthController a) {
        return a != null && a.getUtilisateurConnecte() != null &&
               a.getUtilisateurConnecte().getRole() == Personne.Role.GERANT;
    }
    public static boolean isOrganisateur(AuthController a) {
        return a != null && a.getUtilisateurConnecte() != null &&
               a.getUtilisateurConnecte().getRole() == Personne.Role.ORGANISATEUR;
    }
    public static boolean isClient(AuthController a) {
        return a != null && a.getUtilisateurConnecte() != null &&
               a.getUtilisateurConnecte().getRole() == Personne.Role.CLIENT;
    }
    public static boolean isEmploye(AuthController a) {
        return a != null && a.getUtilisateurConnecte() != null &&
               a.getUtilisateurConnecte().getRole() == Personne.Role.EMPLOYE;
    }
}
