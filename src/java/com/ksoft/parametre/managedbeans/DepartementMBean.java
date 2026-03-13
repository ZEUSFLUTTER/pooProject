
/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.ksoft.parametre.managedbeans;

import com.ksoft.parametre.entities.Departement;
import com.ksoft.parametre.entities.Direction;
import com.ksoft.parametre.services.DepartementServiceBeanLocal;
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
 *
 * @author KEOULA EDEM LONLON
 */
@ManagedBean
@ViewScoped
public class DepartementMBean implements Serializable {

    @EJB
    private DepartementServiceBeanLocal departementServiceBeanLocal;
    //initialisation de la listEntitesORGANISATIONS;
    private List<Departement> ListBilanDepartement = new ArrayList<Departement>();
    private Departement FormOrganisations;
    private Departement selectedBilanDepartement;

    @EJB
    private DirectionServiceBeanLocal directionServiceBeanLocal;
    private List<Direction> listdireBilanDirections = new ArrayList<Direction>();
    private Direction selectBilanDirection;

    /**
     * Creates a new instance of EntitesOrganisationnellesMBean
     */
    public DepartementMBean() {
        FormOrganisations = new Departement();
        selectedBilanDepartement = new Departement();
        selectBilanDirection = new Direction();
    }

    @PostConstruct
    public void LoadFormBD() {
        ListBilanDepartement.clear();
        ListBilanDepartement.addAll(this.ListBilanDepartement);
    }

    public void rowSelect() {
        if (selectedBilanDepartement != null) {
            System.out.println("ok");
            FormOrganisations = selectedBilanDepartement;
        } else {
            System.out.println("erreur");
        }

    }

    public void enregistrer() {
        MessageBean m = new MessageBean();
        System.out.println("entré");

        if (selectedBilanDepartement != null) {
            this.departementServiceBeanLocal.modifier(FormOrganisations);
            m.addMessageInfo("modifié avec succès");
        } else {
            /*   if(!(this.departementServiceBeanLocal.selectionner("noment", FormOrganisations.getNoment()) == null)) {
             m.addMessage("entite existante");
             FormOrganisations=new Departement();
             return;
             }*/
            this.departementServiceBeanLocal.ajouter(FormOrganisations);
            m.addMessageInfo("Enrégistré avec succès");
        }
        FormOrganisations = new Departement();
        selectedBilanDepartement = new Departement();

    }

    public void confirmSupprimer() {
        Ajax.oncomplete("PF('confirmSupprimer').show()");
    }

    public void supprimer() {
        MessageBean m = new MessageBean();
        if (selectedBilanDepartement != null) {
            this.departementServiceBeanLocal.supprimer(selectedBilanDepartement.getId());
            m.addMessageSucces("supprimé avec succès");
            selectedBilanDepartement = new Departement();
            FormOrganisations = new Departement();
        }
    }

    public List<Departement> getListBilanDepartement() {
        ListBilanDepartement = this.departementServiceBeanLocal.selectionnerTout();
        return ListBilanDepartement;

    }

    public DepartementServiceBeanLocal getBilanDepartementServiceBeanLocal() {
        return departementServiceBeanLocal;
    }

    public void setBilanDepartementServiceBeanLocal(DepartementServiceBeanLocal departementServiceBeanLocal) {
        this.departementServiceBeanLocal = departementServiceBeanLocal;
    }

    public void setListBilanDepartement(List<Departement> ListBilanDepartement) {
        this.ListBilanDepartement = ListBilanDepartement;
    }

    public Departement getFormOrganisations() {

        return FormOrganisations;
    }

    public void setFormOrganisations(Departement FormOrganisations) {
        this.FormOrganisations = FormOrganisations;
    }

    public Departement getSelectedBilanDepartement() {
        return selectedBilanDepartement;
    }

    public void setSelectedBilanDepartement(Departement selectedBilanDepartement) {
        this.selectedBilanDepartement = selectedBilanDepartement;
    }

    public List<Direction> getListdireBilanDirections() {
        listdireBilanDirections = this.directionServiceBeanLocal.selectionnerTout();

        return listdireBilanDirections;
    }

    public void setListdireBilanDirections(List<Direction> listdireBilanDirections) {
        this.listdireBilanDirections = listdireBilanDirections;
    }

    public Direction getSelectBilanDirection() {
        return selectBilanDirection;
    }

    public void setSelectBilanDirection(Direction selectBilanDirection) {
        this.selectBilanDirection = selectBilanDirection;
    }

}
