/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.ksoft.parametre.managedbeans;

import com.ksoft.parametre.entities.Direction;
import com.ksoft.parametre.services.DirectionServiceBeanLocal;
import com.admin.managedbeans.MessageBean;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.annotation.PostConstruct;
import javax.ejb.EJB;
import javax.faces.bean.ManagedBean;
import javax.faces.bean.ViewScoped;
import org.omnifaces.util.Ajax;

/**
 * @author KEOULA EDEM LONLON
 */
@ManagedBean
@ViewScoped
public class DirectionMBean  implements Serializable { 

    @EJB
    private DirectionServiceBeanLocal directionServiceBeanLocal;
    private List<Direction> listdirection = new ArrayList<Direction>();
    private Direction formBilanDirection;
    private Direction selectedBilanDirection;

    /**
     * Creates a new instance of DirectionMBean
     */
    public DirectionMBean() {
        formBilanDirection = new Direction();
        selectedBilanDirection = new Direction();
    }

    @PostConstruct
    public final void loadfromBD() {

        listdirection.clear();
        listdirection.addAll(this.listdirection);
    }

    public void rowSelect() {
        if (selectedBilanDirection != null) {
            System.out.println("ok");
            formBilanDirection = selectedBilanDirection;
        } else {
            System.out.println("erreur");
        }
    }

    public void enregistrer() {
        System.out.println("entré");
        MessageBean m = new MessageBean();
        if (selectedBilanDirection != null) {

            this.directionServiceBeanLocal.modifier(formBilanDirection);
            m.addMessageInfo("modifié avec succès");
        } else {
        /* if (!(this.directionServiceBeanLocal.selectionner("nomdir", formBilanDirection.getNomdir()) == null)) {
                m.addMessageInfo("direction existante");
                formBilanDirection = new Direction();
                return;
            }*/
           this.directionServiceBeanLocal.ajouter(formBilanDirection);
           m.addMessageInfo("enregistré avec succès");
        }
        formBilanDirection = new Direction();
        selectedBilanDirection = new Direction();

    }

    public void confirmSuppression() {
        Ajax.oncomplete("PF('confirmSuppression').show()");
    }

    public void supprimer() {
        MessageBean m = new MessageBean();
        if (selectedBilanDirection != null) {
            this.directionServiceBeanLocal.supprimer(selectedBilanDirection.getId());
            m.addMessageSucces("supprimé avec succès");
            selectedBilanDirection = new Direction();
            formBilanDirection = new Direction();
        }
    }

    public List<Direction> getListdirection() {
        listdirection = this.directionServiceBeanLocal.selectionnerTout();
        return listdirection;
    }

    public void setListdirection(List<Direction> listdirection) {
        this.listdirection = listdirection;
    }

    public Direction getFormBilanDirection() {
        return formBilanDirection;
    }

    public void setFormBilanDirection(Direction formBilanDirection) {
        this.formBilanDirection = formBilanDirection;
    }

    public Direction getSelectedBilanDirection() {
        return selectedBilanDirection;
    }

    public void setSelectedBilanDirection(Direction selectedBilanDirection) {
        this.selectedBilanDirection = selectedBilanDirection;
    }

}
