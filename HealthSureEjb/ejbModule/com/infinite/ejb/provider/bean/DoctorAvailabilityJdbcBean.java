package com.infinite.ejb.provider.bean;

import java.sql.SQLException;
import java.sql.Time;
import java.util.Date;
import java.util.List;

import javax.ejb.Remote;
import javax.ejb.Stateless;

import com.infinite.ejb.provider.dao.DoctorAvailabilityDao;
import com.infinite.ejb.provider.daoImpl.DoctorAvailabilityDaoImpl;
import com.infinite.ejb.provider.model.DoctorAvailability;
import com.infinite.ejb.provider.model.Doctors;

@Stateless
@Remote(DoctorAvailabilityJdbcBeanRemote.class)
public class DoctorAvailabilityJdbcBean implements DoctorAvailabilityJdbcBeanRemote {

    static DoctorAvailabilityDao daoImpl;

    static {
        daoImpl = new DoctorAvailabilityDaoImpl();
    }

    public DoctorAvailabilityJdbcBean() {
        // Default constructor
    }

	@Override
	public String addAvailability(DoctorAvailability availability) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.addAvailability(availability);
	}

	@Override
	public String updateAvailability(DoctorAvailability availability) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.updateAvailability(availability);
	}

	@Override
	public String generateAvailabilityId() throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.generateAvailabilityId();
	}

	@Override
	public boolean isDoctorUnderProvider(String doctorId) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.isDoctorUnderProvider(doctorId);
	}

	@Override
	public Doctors getDoctorById(String doctorId) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.getDoctorById(doctorId);
	}

	@Override
	public boolean existsAvailability(String doctorId, Date availableDate) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.existsAvailability(doctorId, availableDate);
	}

	@Override
	public List<DoctorAvailability> getAvailabilityByDateAndDoctor(Date selectedDate, String doctorId)
			throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.getAvailabilityByDateAndDoctor(selectedDate, doctorId);
	}

	@Override
	public boolean isAvailabilityExists(String doctorId, Date availableDate, Time startTime, Time endTime)
			throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.isAvailabilityExists(doctorId, availableDate, startTime, endTime);
	}

	@Override
	public List<Date> getFutureAvailableDatesByDoctor(String doctorId) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.getFutureAvailableDatesByDoctor(doctorId);
	}

	@Override
	public boolean activateAvailability(String availabilityId) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.activateAvailability(availabilityId);
	}

	@Override
	public boolean deactivateAvailability(String availabilityId) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.deactivateAvailability(availabilityId);
	}

	@Override
	public DoctorAvailability getAvailabilityById(String availabilityId) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.getAvailabilityById(availabilityId);
	}

	@Override
	public boolean hasBookedAppointments(String availabilityId) throws ClassNotFoundException, SQLException {
		// TODO Auto-generated method stub
		return daoImpl.hasBookedAppointments(availabilityId);
	}

}
