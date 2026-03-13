package com.ksoft.parametre.services.impl;

import com.ksoft.parametre.entities.Direction;
import com.ksoft.parametre.services.DirectionServiceBeanLocal;
import com.ksoft.servicegeneric.impl.BaseServiceBean;
import javax.ejb.Stateless;

/**
 *
 * @author KEOULA EDEM LONLON
 */
@Stateless
public class DirectionServiceBean extends BaseServiceBean<Direction, Integer> implements DirectionServiceBeanLocal {

    public DirectionServiceBean() {
        super(Direction.class);
    }

   

}
