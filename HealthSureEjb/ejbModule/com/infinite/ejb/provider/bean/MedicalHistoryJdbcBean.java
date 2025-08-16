package com.infinite.ejb.provider.bean;

import javax.ejb.Remote;
import javax.ejb.Stateless;

/**
 * Session Bean implementation class MedicalHistoryJdbcBean
 */
@Stateless
@Remote(MedicalHistoryJdbcBeanRemote.class)
public class MedicalHistoryJdbcBean implements MedicalHistoryJdbcBeanRemote {

    /**
     * Default constructor. 
     */
    public MedicalHistoryJdbcBean() {
        // TODO Auto-generated constructor stub
    }

}
