package com.infinite.jsf.util;

import java.sql.Time;
import java.util.Date;

import com.infinite.ejb.provider.model.AvailableStatus;
import com.infinite.ejb.provider.model.DoctorAvailability;
import com.infinite.ejb.provider.model.Doctors;
import com.infinite.jsf.provider.model.SlotType;

public class DoctorAvailabilityConverter {

    /**
     * Converts JSF DoctorAvailability to EJB DoctorAvailability
     */
    public static DoctorAvailability convertToEjb(com.infinite.jsf.provider.model.DoctorAvailability jsfAvailability) {
        if (jsfAvailability == null) {
            return null;
        }

        DoctorAvailability ejbAvailability = new DoctorAvailability();
        ejbAvailability.setAvailabilityId(jsfAvailability.getAvailabilityId());
        
        // Doctor conversion - assuming simple ID transfer
        if (jsfAvailability.getDoctor() != null) {
            Doctors doctor = new Doctors();
            doctor.setDoctorId(jsfAvailability.getDoctor().getDoctorId());
            doctor.setDoctorName(jsfAvailability.getDoctor().getDoctorName());
            doctor.setSpecialization(jsfAvailability.getDoctor().getSpecialization());
            ejbAvailability.setDoctor(doctor);
        }
        
        // Date/Time handling
        ejbAvailability.setAvailableDate(jsfAvailability.getAvailableDate());
        ejbAvailability.setStartTime(convertDateToSqlTime(jsfAvailability.getStartTime()));
        ejbAvailability.setEndTime(convertDateToSqlTime(jsfAvailability.getEndTime()));
        
        // Other fields
        ejbAvailability.setSlotType(com.infinite.ejb.provider.model.SlotType.valueOf(jsfAvailability.getSlotType().name()));
        ejbAvailability.setRecurring(jsfAvailability.isRecurring());
        ejbAvailability.setNotes(jsfAvailability.getNotes());
        ejbAvailability.setAvlStatus(AvailableStatus.valueOf(jsfAvailability.getAvlStatus().name()));
        ejbAvailability.setTotalSlots(jsfAvailability.getTotalSlots());
        
        // Timestamps - use current time if not set
        ejbAvailability.setCreatedAt(jsfAvailability.getCreatedAt() != null ? 
            jsfAvailability.getCreatedAt() : new Date());
        ejbAvailability.setUpdatedAt(jsfAvailability.getUpdatedAt() != null ? 
            jsfAvailability.getUpdatedAt() : new Date());
        
        return ejbAvailability;
    }

    /**
     * Converts EJB DoctorAvailability to JSF DoctorAvailability
     */
    public static com.infinite.jsf.provider.model.DoctorAvailability convertToJsf(DoctorAvailability ejbAvailability) {
        if (ejbAvailability == null) {
            return null;
        }

        com.infinite.jsf.provider.model.DoctorAvailability jsfAvailability = new com.infinite.jsf.provider.model.DoctorAvailability();
        jsfAvailability.setAvailabilityId(ejbAvailability.getAvailabilityId());
        
        // Doctor conversion
        if (ejbAvailability.getDoctor() != null) {
            com.infinite.jsf.provider.model.Doctors doctor = 
                new com.infinite.jsf.provider.model.Doctors();
            doctor.setDoctorId(ejbAvailability.getDoctor().getDoctorId());
            doctor.setDoctorId(ejbAvailability.getDoctor().getDoctorId());
            doctor.setDoctorName(ejbAvailability.getDoctor().getDoctorName());
            doctor.setSpecialization(ejbAvailability.getDoctor().getSpecialization());
            jsfAvailability.setDoctor(doctor);
        }
        
        // Date/Time handling
        jsfAvailability.setAvailableDate(ejbAvailability.getAvailableDate());
        jsfAvailability.setStartTime(convertTimeToDate(ejbAvailability.getStartTime()));
        jsfAvailability.setEndTime(convertTimeToDate(ejbAvailability.getEndTime()));
        
        // Other fields
        jsfAvailability.setSlotType(SlotType.valueOf(ejbAvailability.getSlotType().name()));
        jsfAvailability.setRecurring(ejbAvailability.isRecurring());
        jsfAvailability.setNotes(ejbAvailability.getNotes());
        jsfAvailability.setAvlStatus(com.infinite.jsf.provider.model.AvailableStatus.valueOf(ejbAvailability.getAvlStatus().name()));
        jsfAvailability.setTotalSlots(ejbAvailability.getTotalSlots());
        jsfAvailability.setCreatedAt(ejbAvailability.getCreatedAt());
        jsfAvailability.setUpdatedAt(ejbAvailability.getUpdatedAt());
        
        return jsfAvailability;
    }

    // Helper method to convert java.util.Date to java.sql.Time
    private static Time convertDateToSqlTime(Date date) {
        return date != null ? new Time(date.getTime()) : null;
    }

    // Helper method to convert java.sql.Time to java.util.Date
    private static Date convertTimeToDate(Time time) {
        return time != null ? new Date(time.getTime()) : null;
    }
}