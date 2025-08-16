package com.infinite.ejb.provider.bean;

import java.sql.SQLException;
import java.sql.Time;
import java.util.Date;
import java.util.List;

import javax.ejb.Remote;

import com.infinite.ejb.provider.model.DoctorAvailability;
import com.infinite.ejb.provider.model.Doctors;

@Remote
public interface DoctorAvailabilityJdbcBeanRemote {
String addAvailability(DoctorAvailability availability) throws ClassNotFoundException, SQLException;
    
    String updateAvailability(DoctorAvailability availability) throws ClassNotFoundException, SQLException;
    
    String generateAvailabilityId() throws ClassNotFoundException, SQLException;
    
    boolean isDoctorUnderProvider(String doctorId) throws ClassNotFoundException, SQLException;
    
    Doctors getDoctorById(String doctorId) throws ClassNotFoundException, SQLException;
    
    boolean existsAvailability(String doctorId, Date availableDate) throws ClassNotFoundException, SQLException;
    
    List<DoctorAvailability> getAvailabilityByDateAndDoctor(Date selectedDate, String doctorId) 
            throws ClassNotFoundException, SQLException;

	boolean isAvailabilityExists(String doctorId, Date availableDate, Time startTime, Time endTime)
			throws ClassNotFoundException, SQLException;
	
	List<Date> getFutureAvailableDatesByDoctor(String doctorId) throws ClassNotFoundException, SQLException;
	
	boolean activateAvailability(String availabilityId) throws ClassNotFoundException, SQLException;
	
	boolean deactivateAvailability(String availabilityId) throws ClassNotFoundException, SQLException;
    
    DoctorAvailability getAvailabilityById(String availabilityId) throws ClassNotFoundException, SQLException;

    boolean hasBookedAppointments(String availabilityId) throws ClassNotFoundException, SQLException;

}
