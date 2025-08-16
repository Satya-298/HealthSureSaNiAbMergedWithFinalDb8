package com.infinite.ejb.provider.bean;

import java.sql.SQLException;
import java.sql.Time;
import java.util.Date;
import java.util.List;
import javax.naming.NamingException;

import com.infinite.ejb.provider.model.DoctorAvailability;
import com.infinite.ejb.provider.model.Doctors;

public class DoctorAvailabilityEjbImpl {

    private static final DoctorAvailabilityJdbcBeanRemote remote;
    
    static {
        try {
            remote = DoctorAvailabilityRemoteHelper.lookupRemoteStatelessDoctorAvailability();
        } catch (NamingException e) {
            throw new RuntimeException("Failed to initialize EJB remote interface", e);
        }
    }

    public String addAvailability(DoctorAvailability availability) 
            throws ClassNotFoundException, SQLException, NamingException {
        return remote.addAvailability(availability);
    }

    public String updateAvailability(DoctorAvailability availability) 
            throws ClassNotFoundException, SQLException, NamingException {
        return remote.updateAvailability(availability);
    }

    public String generateAvailabilityId() throws ClassNotFoundException, SQLException, NamingException {
        return remote.generateAvailabilityId();
    }

    public boolean isDoctorUnderProvider(String doctorId)
            throws ClassNotFoundException, SQLException, NamingException {
        return remote.isDoctorUnderProvider(doctorId);
    }

    public Doctors getDoctorById(String doctorId) 
            throws ClassNotFoundException, SQLException, NamingException {
        return remote.getDoctorById(doctorId);
    }

    public boolean existsAvailability(String doctorId, Date availableDate) 
            throws ClassNotFoundException, SQLException, NamingException {
        return remote.existsAvailability(doctorId, availableDate);
    }

    public List<DoctorAvailability> getAvailabilityByDateAndDoctor(Date selectedDate, String doctorId) 
            throws ClassNotFoundException, SQLException, NamingException {
        return remote.getAvailabilityByDateAndDoctor(selectedDate, doctorId);
    }

    public boolean isAvailabilityExists(String doctorId, Date availableDate, Time startTime, Time endTime)
            throws ClassNotFoundException, SQLException, NamingException {
        return remote.isAvailabilityExists(doctorId, availableDate, startTime, endTime);
    }
	
	public List<Date> getFutureAvailableDatesByDoctor(String doctorId) 
			throws ClassNotFoundException, SQLException, NamingException {
		return remote.getFutureAvailableDatesByDoctor(doctorId);
	}
	
	public boolean activateAvailability(String availabilityId) 
			throws ClassNotFoundException, SQLException, NamingException {
		// TODO Auto-generated method stub
		return remote.activateAvailability(availabilityId);
	}

	public boolean deactivateAvailability(String availabilityId) 
			throws ClassNotFoundException, SQLException, NamingException {
		// TODO Auto-generated method stub
		return remote.deactivateAvailability(availabilityId);
	}

	public DoctorAvailability getAvailabilityById(String availabilityId) 
			throws ClassNotFoundException, SQLException, NamingException {
		// TODO Auto-generated method stub
		return remote.getAvailabilityById(availabilityId);
	}
	
	public boolean hasBookedAppointments(String availabilityId) 
			throws ClassNotFoundException, SQLException, NamingException {
		return remote.hasBookedAppointments(availabilityId);
	}

	
}