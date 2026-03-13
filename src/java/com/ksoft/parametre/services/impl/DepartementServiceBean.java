package com.ksoft.parametre.services.impl;

import com.ksoft.parametre.entities.Departement;
import com.ksoft.parametre.services.DepartementServiceBeanLocal;
import com.ksoft.servicegeneric.impl.BaseServiceBean;
import javax.ejb.Stateless;

/**
 *
 * @author MENSAH Y.O.D
 */
@Stateless
public class DepartementServiceBean extends BaseServiceBean<Departement, Integer> implements DepartementServiceBeanLocal {

    public DepartementServiceBean() {
        super(Departement.class);
    }

   

}
