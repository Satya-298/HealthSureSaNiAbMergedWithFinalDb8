package com.infinite.jsf.util;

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
        
        // Doctor conversion
        if (jsfAvailability.getDoctor() != null) {
            Doctors doctor = new Doctors();
            doctor.setDoctorId(jsfAvailability.getDoctor().getDoctorId());
            doctor.setDoctorName(jsfAvailability.getDoctor().getDoctorName());
            doctor.setSpecialization(jsfAvailability.getDoctor().getSpecialization());
            ejbAvailability.setDoctor(doctor);
        }
        
        // Date/Time handling
        ejbAvailability.setAvailableDate(jsfAvailability.getAvailableDate());
        ejbAvailability.setStartTime(jsfAvailability.getStartTime());
        ejbAvailability.setEndTime(jsfAvailability.getEndTime());
        
        // Other fields
        if (jsfAvailability.getSlotType() != null) {
            ejbAvailability.setSlotType(com.infinite.ejb.provider.model.SlotType.valueOf(
                jsfAvailability.getSlotType().name()));
        }
        
        ejbAvailability.setRecurring(jsfAvailability.isRecurring());
        ejbAvailability.setNotes(jsfAvailability.getNotes());
        
        // Safe enum conversion for AvailableStatus
        if (jsfAvailability.getAvlStatus() != null) {
            try {
                ejbAvailability.setAvlStatus(AvailableStatus.valueOf(
                    jsfAvailability.getAvlStatus().name()));
            } catch (IllegalArgumentException e) {
                // Handle case where enum values don't match
                ejbAvailability.setAvlStatus(AvailableStatus.ACTIVE); // Default value
            }
        }
        
        ejbAvailability.setTotalSlots(jsfAvailability.getTotalSlots());
        
        // Timestamps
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

        com.infinite.jsf.provider.model.DoctorAvailability jsfAvailability = 
            new com.infinite.jsf.provider.model.DoctorAvailability();
        jsfAvailability.setAvailabilityId(ejbAvailability.getAvailabilityId());
        
        // Doctor conversion
        if (ejbAvailability.getDoctor() != null) {
            com.infinite.jsf.provider.model.Doctors doctor = 
                new com.infinite.jsf.provider.model.Doctors();
            doctor.setDoctorId(ejbAvailability.getDoctor().getDoctorId());
            doctor.setDoctorName(ejbAvailability.getDoctor().getDoctorName());
            doctor.setSpecialization(ejbAvailability.getDoctor().getSpecialization());
            jsfAvailability.setDoctor(doctor);
        }
        
        // Date/Time handling
        jsfAvailability.setAvailableDate(ejbAvailability.getAvailableDate());
        jsfAvailability.setStartTime(ejbAvailability.getStartTime());
        jsfAvailability.setEndTime(ejbAvailability.getEndTime());
        
        // Other fields
        if (ejbAvailability.getSlotType() != null) {
            jsfAvailability.setSlotType(SlotType.valueOf(ejbAvailability.getSlotType().name()));
        }
        
        jsfAvailability.setRecurring(ejbAvailability.isRecurring());
        jsfAvailability.setNotes(ejbAvailability.getNotes());
        
        // Safe enum conversion for AvailableStatus
        if (ejbAvailability.getAvlStatus() != null) {
            try {
                jsfAvailability.setAvlStatus(com.infinite.jsf.provider.model.AvailableStatus.valueOf(
                    ejbAvailability.getAvlStatus().name()));
            } catch (IllegalArgumentException e) {
                // Handle case where enum values don't match
                jsfAvailability.setAvlStatus(com.infinite.jsf.provider.model.AvailableStatus.ACTIVE); // Default value
            }
        }
        
        jsfAvailability.setTotalSlots(ejbAvailability.getTotalSlots());
        jsfAvailability.setCreatedAt(ejbAvailability.getCreatedAt());
        jsfAvailability.setUpdatedAt(ejbAvailability.getUpdatedAt());
        
        return jsfAvailability;
    }
}