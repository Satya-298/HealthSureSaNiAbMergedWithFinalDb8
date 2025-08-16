package com.infinite.jsf.provider.dao;

import java.sql.Time;
import java.util.Date;
import java.util.List;

import com.infinite.jsf.provider.model.DoctorAvailability;
import com.infinite.jsf.provider.model.Doctors;

public interface DoctorAvailabilityDao {

	boolean hasBookedAppointments(String availabilityId);

	DoctorAvailability getAvailabilityById(String availabilityId);

	boolean deactivateAvailability(String availabilityId);

	boolean activateAvailability(String availabilityId);

	List<Date> getFutureAvailableDatesByDoctor(String doctorId);

	List<DoctorAvailability> getAvailabilityByDateAndDoctor(Date selectedDate, String doctorId);

	boolean isAvailabilityExists(String doctorId, Date availableDate, Time startTime, Time endTime);

	boolean existsAvailability(String doctorId, Date availableDate);

	Doctors getDoctorById(String doctorId);

	boolean isDoctorUnderProvider(String doctorId);

	String generateAvailabilityId();

	String updateAvailability(DoctorAvailability availability);

	String addAvailability(DoctorAvailability availability);



}
