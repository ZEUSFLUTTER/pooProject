package com.ksoft.parametre.converters;

import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.parametre.services.PersonneServiceBeanLocal;

import javax.faces.component.UIComponent;
import javax.faces.context.FacesContext;
import javax.faces.convert.Converter;
import javax.faces.convert.FacesConverter;
import javax.naming.InitialContext;
import javax.naming.NamingException;

/**
 * Convertisseur JSF pour l'entité Organisateur.
 * <p>
 * Nécessaire pour que p:selectOneMenu puisse convertir la valeur
 * String (l'id) en objet Organisateur et vice-versa.
 * <p>
 * IMPORTANT : @EJB n'est pas injecté dans les @FacesConverter en JSF 2.x
 * (sans CDI activé). Le service est donc récupéré via lookup JNDI portable.
 *
 * @author projet-glsi3
 */
@FacesConverter("organisateurConverter")
public class OrganisateurConverter implements Converter {

    /**
     * Résout le service PersonneServiceBeanLocal via lookup JNDI.
     * <p>
     * GlassFish 3/4 expose les EJB locaux sous le nom JNDI :
     * java:module/PersonneServiceBean
     * ou en fallback :
     * java:global/<app>/<module>/PersonneServiceBean!<interface>
     * <p>
     * Le nom java:module fonctionne car le converter est dans la même webapp.
     *
     * @return l'instance du service, ou null si le lookup échoue
     */
    private PersonneServiceBeanLocal lookupService() {
        try {
            InitialContext ctx = new InitialContext();
            /*
             * Nom JNDI portable JSR-318.
             * Si l'application est déployée sous le nom "poo_glsi3_b",
             * on peut aussi essayer : java:global/poo_glsi3_b/PersonneServiceBean
             */
            return (PersonneServiceBeanLocal) ctx.lookup(
                    "java:module/PersonneServiceBean");
        } catch (NamingException e) {
            // Fallback : tentative avec le nom complet GlassFish
            try {
                InitialContext ctx = new InitialContext();
                return (PersonneServiceBeanLocal) ctx.lookup(
                        "java:global/poo_glsi3_b/PersonneServiceBean");
            } catch (NamingException ex) {
                ex.printStackTrace();
                return null;
            }
        }
    }

    /**
     * Convertit la valeur String (id) reçue du formulaire en objet Organisateur.
     * Appelé lors de la soumission du formulaire (String -> Object).
     */
    @Override
    public Object getAsObject(FacesContext context, UIComponent component, String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        try {
            Long id = Long.parseLong(value);
            PersonneServiceBeanLocal service = lookupService();
            if (service == null) {
                return null;
            }
            return service.selectionner(id);
        } catch (NumberFormatException e) {
            return null;
        }
    }

    /**
     * Convertit l'objet Organisateur en String (son id) pour l'affichage.
     * Appelé lors du rendu de la page (Object -> String).
     */
    @Override
    public String getAsString(FacesContext context, UIComponent component, Object value) {
        if (value == null) {
            return "";
        }
        if (value instanceof Organisateur) {
            Organisateur org = (Organisateur) value;
            return org.getId() != null ? org.getId().toString() : "";
        }
        return "";
    }
}