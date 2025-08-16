//Ejb dao impl

package com.infinite.ejb.provider.daoImpl;

import com.infinite.ejb.provider.dao.DoctorAvailabilityDao;
import com.infinite.ejb.provider.model.AvailableStatus;
import com.infinite.ejb.provider.model.DoctorAvailability;
import com.infinite.ejb.provider.model.DoctorStatus;
import com.infinite.ejb.provider.model.DoctorType;
import com.infinite.ejb.provider.model.Doctors;
import com.infinite.ejb.provider.model.Gender;
import com.infinite.ejb.provider.model.SlotType;
import com.infinite.ejb.util.ConnectionHelper;

import java.sql.*;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class DoctorAvailabilityDaoImpl implements DoctorAvailabilityDao {

    Connection connection;
    PreparedStatement pst;

    @Override
    public String addAvailability(DoctorAvailability availability) throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        String availabilityId = generateAvailabilityId();
        availability.setAvailabilityId(availabilityId);

        String cmd = "INSERT INTO Doctor_availability "
                + "(availability_id, doctor_id, available_date, start_time, end_time, slot_type, "
                + "is_recurring, notes, total_slots, created_at, updated_at) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        pst = connection.prepareStatement(cmd);
        pst.setString(1, availabilityId);
        pst.setString(2, availability.getDoctor().getDoctorId());
        pst.setDate(3, new java.sql.Date(availability.getAvailableDate().getTime()));
        
        // Directly use Time objects
        pst.setTime(4, availability.getStartTime());
        pst.setTime(5, availability.getEndTime());
        
        pst.setString(6, availability.getSlotType().toString());
        pst.setBoolean(7, availability.isRecurring());
        pst.setString(8, availability.getNotes());
        pst.setInt(9, availability.getTotalSlots());
        pst.setTimestamp(10, new Timestamp(availability.getCreatedAt().getTime()));
        pst.setTimestamp(11, new Timestamp(availability.getUpdatedAt().getTime()));
        pst.executeUpdate();

        return "Doctor Availability added...";
    }

    @Override
    public String updateAvailability(DoctorAvailability availability) throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        String cmd = "UPDATE Doctor_availability SET available_date = ?, start_time = ?, end_time = ?, slot_type = ?, "
                + "is_recurring = ?, notes = ?, total_slots = ?, updated_at = ? WHERE availability_id = ?";
        pst = connection.prepareStatement(cmd);
        pst.setDate(1, new java.sql.Date(availability.getAvailableDate().getTime()));
        
        // Directly use Time objects
        pst.setTime(2, availability.getStartTime());
        pst.setTime(3, availability.getEndTime());
        
        pst.setString(4, availability.getSlotType().toString());
        pst.setBoolean(5, availability.isRecurring());
        pst.setString(6, availability.getNotes());
        pst.setInt(7, availability.getTotalSlots());
        pst.setTimestamp(8, new Timestamp(availability.getUpdatedAt().getTime()));
        pst.setString(9, availability.getAvailabilityId());
        pst.executeUpdate();
        return "Doctor Availability updated...";
    }
    
    @Override
    public String generateAvailabilityId() throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        String cmd = "SELECT MAX(availability_id) FROM Doctor_availability";
        pst = connection.prepareStatement(cmd);
        ResultSet rs = pst.executeQuery();
        if (rs.next() && rs.getString(1) != null) {
            String latest = rs.getString(1);
            int num = Integer.parseInt(latest.substring(5)); // Changed to match "AVAIL001" format
            return "AVAIL" + String.format("%03d", num + 1);
        }
        return "AVAIL001";
    }

    @Override
    public boolean isDoctorUnderProvider(String doctorId) throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(
            "SELECT provider_id FROM Doctors WHERE doctor_id = ?");
        
        pst.setString(1, doctorId);
        ResultSet rs = pst.executeQuery();

        boolean exists = false;
        if (rs.next()) {
            String providerId = rs.getString("provider_id");
            exists = (providerId != null && !providerId.trim().isEmpty());
        }

        return exists;
    }

    @Override
    public Doctors getDoctorById(String doctorId) throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        String cmd = "SELECT * FROM Doctors WHERE doctor_id = ?";
        pst = connection.prepareStatement(cmd);
        pst.setString(1, doctorId);
        ResultSet rs = pst.executeQuery();
        
        if (rs.next()) {
            Doctors doctor = new Doctors();
            doctor.setDoctorId(rs.getString("doctor_id"));
            doctor.setProviderId(rs.getString("provider_id"));
            doctor.setDoctorName(rs.getString("doctor_name"));
            doctor.setQualification(rs.getString("qualification"));
            doctor.setSpecialization(rs.getString("specialization"));
            doctor.setPhoneNumber(rs.getString("phone_number"));
            doctor.setLicenseNo(rs.getString("license_no"));
            doctor.setEmail(rs.getString("email"));
            doctor.setAddress(rs.getString("address"));
            doctor.setGender(rs.getString("gender") != null ? 
                Gender.valueOf(rs.getString("gender")) : null);
            doctor.setDoctorType(rs.getString("doctor_type") != null ? 
                DoctorType.valueOf(rs.getString("doctor_type")) : null);
            doctor.setDoctorStatus(rs.getString("doctor_status") != null ? 
                DoctorStatus.valueOf(rs.getString("doctor_status")) : null);
            return doctor;
        }
        return null;
    }

    @Override
    public boolean existsAvailability(String doctorId, Date availableDate) throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        String cmd = "SELECT COUNT(*) FROM Doctor_availability WHERE doctor_id = ? AND available_date = ?";
        pst = connection.prepareStatement(cmd);
        pst.setString(1, doctorId);
        pst.setDate(2, new java.sql.Date(availableDate.getTime()));
        ResultSet rs = pst.executeQuery();
        
        if (rs.next()) {
            return rs.getInt(1) > 0;
        }
        return false;
    }

    @Override
    public boolean isAvailabilityExists(String doctorId, Date availableDate, Time startTime, Time endTime) 
            throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        String cmd = "SELECT COUNT(*) FROM Doctor_availability WHERE doctor_id = ? AND available_date = ? "
                + "AND start_time = ? AND end_time = ?";
        pst = connection.prepareStatement(cmd);
        pst.setString(1, doctorId);
        pst.setDate(2, new java.sql.Date(availableDate.getTime()));
        
        // Directly use Time objects
        pst.setTime(3, startTime);
        pst.setTime(4, endTime);
        
        ResultSet rs = pst.executeQuery();
        return rs.next() && rs.getInt(1) > 0;
    }

    @Override
    public List<DoctorAvailability> getAvailabilityByDateAndDoctor(Date selectedDate, String doctorId) 
            throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        String cmd = "SELECT da.*, d.doctor_name, d.specialization " +
                "FROM Doctor_availability da " +
                "JOIN Doctors d ON da.doctor_id = d.doctor_id " +
                "WHERE da.available_date = ? AND da.doctor_id = ?";
        pst = connection.prepareStatement(cmd);
        pst.setDate(1, new java.sql.Date(selectedDate.getTime()));
        pst.setString(2, doctorId);
        ResultSet rs = pst.executeQuery();
        List<DoctorAvailability> list = new ArrayList<>();
        while (rs.next()) {
            DoctorAvailability da = new DoctorAvailability();
            da.setAvailabilityId(rs.getString("availability_id"));
            
            Doctors doctor = new Doctors();
            doctor.setDoctorId(rs.getString("doctor_id"));
            doctor.setDoctorName(rs.getString("doctor_name"));
            doctor.setSpecialization(rs.getString("specialization"));
            da.setDoctor(doctor);
            
            da.setAvailableDate(rs.getDate("available_date"));
            da.setStartTime(rs.getTime("start_time"));
            da.setEndTime(rs.getTime("end_time"));
            da.setSlotType(SlotType.valueOf(rs.getString("slot_type")));
            da.setRecurring(rs.getBoolean("is_recurring"));
            da.setNotes(rs.getString("notes"));
            da.setAvlStatus(AvailableStatus.valueOf(rs.getString("available_status")));
            da.setTotalSlots(rs.getInt("total_slots"));
            da.setCreatedAt(rs.getTimestamp("created_at"));
            da.setUpdatedAt(rs.getTimestamp("updated_at"));
            list.add(da);
        }
        return list;
    }
    
    
    @Override
    public List<Date> getFutureAvailableDatesByDoctor(String doctorId) throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        // Get current date without time component
        Date currentDate = new Date();
        java.sql.Date sqlCurrentDate = new java.sql.Date(currentDate.getTime());
        
        String cmd = "SELECT DISTINCT available_date FROM Doctor_availability " +
                     "WHERE doctor_id = ? AND available_date >= ? " +
                     "ORDER BY available_date ASC";
        
        pst = connection.prepareStatement(cmd);
        pst.setString(1, doctorId);
        pst.setDate(2, sqlCurrentDate);
        
        ResultSet rs = pst.executeQuery();
        List<Date> futureDates = new ArrayList<>();
        
        while (rs.next()) {
            futureDates.add(rs.getDate("available_date"));
        }
        
        return futureDates;
    }

    @Override
    public boolean activateAvailability(String availabilityId) throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        
        DoctorAvailability availability = getAvailabilityById(availabilityId);
        if (availability == null) {
            return false; // Availability not found
        }
        
        if (availability.getAvlStatus() == AvailableStatus.ACTIVE) {
            return false; // Already active
        }
        
        // Start transaction
        connection.setAutoCommit(false);
        
        try {
            // 1. Activate the availability
            String cmd = "UPDATE Doctor_availability SET available_status = 'ACTIVE', "
                    + "updated_at = ? WHERE availability_id = ?";
            pst = connection.prepareStatement(cmd);
            pst.setTimestamp(1, new Timestamp(System.currentTimeMillis()));
            pst.setString(2, availabilityId);
            int rowsAffected = pst.executeUpdate();
            
            if (rowsAffected == 0) {
                connection.rollback();
                return false;
            }
            
            connection.commit();
            return true;
        } catch (SQLException e) {
            connection.rollback();
            throw e;
        } finally {
            connection.setAutoCommit(true);
        }
    }

    @Override
    public boolean deactivateAvailability(String availabilityId) throws ClassNotFoundException, SQLException {
        connection = ConnectionHelper.getConnection();
        
        DoctorAvailability availability = getAvailabilityById(availabilityId);
        if (availability == null) {
            return false; // Availability not found
        }
        
        if (availability.getAvlStatus() == AvailableStatus.INACTIVE) {
            return false; // Already inactive
        }
        
        // Start transaction
        connection.setAutoCommit(false);
        
        try {
            // 1. Deactivate the availability
            String updateAvailabilityCmd = "UPDATE Doctor_availability SET available_status = 'INACTIVE', "
                    + "updated_at = ? WHERE availability_id = ?";
            pst = connection.prepareStatement(updateAvailabilityCmd);
            pst.setTimestamp(1, new Timestamp(System.currentTimeMillis()));
            pst.setString(2, availabilityId);
            int rowsAffected = pst.executeUpdate();
            
            if (rowsAffected == 0) {
                connection.rollback();
                return false;
            }
            
            // 2. Cancel all PENDING and BOOKED appointments for this availability
            String cancelAppointmentsCmd = "UPDATE Appointment SET status = 'CANCELLED', "
                    + "cancelled_at = ?, "
                    + "notes = CONCAT(IFNULL(notes, ''), ' Cancelled due to doctor availability deactivation.') "
                    + "WHERE availability_id = ? AND status IN ('PENDING', 'BOOKED')";
            pst = connection.prepareStatement(cancelAppointmentsCmd);
            pst.setTimestamp(1, new Timestamp(System.currentTimeMillis()));
            pst.setString(2, availabilityId);
            int cancelledAppointments = pst.executeUpdate();
            
            // Optional: Log how many appointments were cancelled
            System.out.println("Cancelled " + cancelledAppointments + " appointments for availability " + availabilityId);
            
            connection.commit();
            return true;
        } catch (SQLException e) {
            connection.rollback();
            throw e;
        } finally {
            connection.setAutoCommit(true);
        }
    }
    
	@Override
	public DoctorAvailability getAvailabilityById(String availabilityId) throws ClassNotFoundException, SQLException {
		connection = ConnectionHelper.getConnection();
		String cmd = "SELECT da.*, d.doctor_name, d.specialization " +
                "FROM Doctor_availability da " +
                "JOIN Doctors d ON da.doctor_id = d.doctor_id " +
                "WHERE da.availability_id = ?";		
		pst = connection.prepareStatement(cmd);
		pst.setString(1, availabilityId);
		ResultSet rs = pst.executeQuery();
		
		if(rs.next()) {
			DoctorAvailability da = new DoctorAvailability();
			da.setAvailabilityId(rs.getString("availability_id"));
			
			Doctors doctor = new Doctors();
			doctor.setDoctorId(rs.getString("doctor_id"));
			doctor.setDoctorName(rs.getString("doctor_name"));
			doctor.setSpecialization(rs.getString("specialization"));
			da.setDoctor(doctor);
			
			da.setAvailableDate(rs.getDate("available_date"));
			da.setStartTime(rs.getTime("start_time"));
			da.setEndTime(rs.getTime("end_time"));
			da.setSlotType(SlotType.valueOf(rs.getString("slot_type")));
			da.setRecurring(rs.getBoolean("is_recurring"));
			da.setNotes(rs.getString("notes"));
			da.setAvlStatus(AvailableStatus.valueOf(rs.getString("available_status")));
			da.setTotalSlots(rs.getInt("total_slots"));
			da.setCreatedAt(rs.getTimestamp("created_at"));
			da.setUpdatedAt(rs.getTimestamp("updated_at"));
			
			return da;
		}
		return null;
	}
	
	@Override
	public boolean hasBookedAppointments(String availabilityId) throws ClassNotFoundException, SQLException {
	    connection = ConnectionHelper.getConnection();
	    String cmd = "SELECT COUNT(*) FROM Appointment WHERE availability_id = ? AND status IN ('BOOKED', 'PENDING')";
	    pst = connection.prepareStatement(cmd);
	    pst.setString(1, availabilityId);
	    ResultSet rs = pst.executeQuery();
	    
	    if (rs.next()) {
	        return rs.getInt(1) > 0;
	    }
	    return false;
	}
}