package com.ksoft.parametre.converters;

import com.ksoft.parametre.entities.Organisateur;
import com.ksoft.parametre.services.PersonneServiceBeanLocal;

import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.RequestScoped;
import javax.faces.component.UIComponent;
import javax.faces.context.FacesContext;
import javax.faces.convert.Converter;
import javax.faces.convert.FacesConverter;

/**
 * Convertisseur JSF pour l'entité Organisateur.
 * <p>
 * Nécessaire pour que p:selectOneMenu puisse convertir la valeur
 * String (l'id) en objet Organisateur et vice-versa.
 *
 * @author projet-glsi3
 */
@FacesConverter("organisateurConverter")
public class OrganisateurConverter implements Converter {

    @EJB
    private PersonneServiceBeanLocal personneService;

    /**
     * Convertit la valeur String (id) reçue du formulaire en objet Organisateur.
     * Appelé lors de la soumission du formulaire (String → Object).
     */
    @Override
    public Object getAsObject(FacesContext context, UIComponent component, String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        try {
            Long id = Long.parseLong(value);
            return personneService.selectionner(id);
        } catch (NumberFormatException e) {
            return null;
        }
    }

    /**
     * Convertit l'objet Organisateur en String (son id) pour l'affichage.
     * Appelé lors du rendu de la page (Object → String).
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