package com.infinite.ejb.provider.model;

import java.io.Serializable;
import java.sql.Time;
import java.util.Date;
import java.util.Set;

import com.infinite.jsf.provider.model.Appointment;

public class DoctorAvailability implements Serializable {
	
    private String availabilityId;
    private Doctors doctor;
    private Date availableDate;
    private Time startTime;
    private Time endTime;
    private SlotType slotType;
    private boolean isRecurring;
    private String notes;
    private AvailableStatus avlStatus;
    private int totalSlots;
    private Date createdAt;
    private Date updatedAt;
    
    private Set<Appointment> appointments;

	public String getAvailabilityId() {
		return availabilityId;
	}

	public void setAvailabilityId(String availabilityId) {
		this.availabilityId = availabilityId;
	}

	public Doctors getDoctor() {
		return doctor;
	}

	public void setDoctor(Doctors doctor) {
		this.doctor = doctor;
	}

	public Date getAvailableDate() {
		return availableDate;
	}

	public void setAvailableDate(Date availableDate) {
		this.availableDate = availableDate;
	}

	public Time getStartTime() {
		return startTime;
	}

	public void setStartTime(Time startTime) {
		this.startTime = startTime;
	}

	public Time getEndTime() {
		return endTime;
	}

	public void setEndTime(Time endTime) {
		this.endTime = endTime;
	}

	public SlotType getSlotType() {
		return slotType;
	}

	public void setSlotType(SlotType slotType) {
		this.slotType = slotType;
	}

	public boolean isRecurring() {
	    return isRecurring;
	}

	public void setRecurring(boolean isRecurring) {
	    this.isRecurring = isRecurring;
	}


	public String getNotes() {
		return notes;
	}

	public void setNotes(String notes) {
		this.notes = notes;
	}

	public AvailableStatus getAvlStatus() {
		return avlStatus;
	}

	public void setAvlStatus(AvailableStatus avlStatus) {
		this.avlStatus = avlStatus;
	}

	public int getTotalSlots() {
		return totalSlots;
	}

	public void setTotalSlots(int totalSlots) {
		this.totalSlots = totalSlots;
	}

	public Date getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Date createdAt) {
		this.createdAt = createdAt;
	}
	
	public Date getUpdatedAt() {
		return updatedAt;
	}

	public void setUpdatedAt(Date updatedAt) {
		this.updatedAt = updatedAt;
	}
	
	public Set<Appointment> getAppointments() {
		return appointments;
	}

	public void setAppointments(Set<Appointment> appointments) {
		this.appointments = appointments;
	}

	public DoctorAvailability(String availabilityId, Doctors doctor, Date availableDate, Time startTime, Time endTime,
			SlotType slotType, boolean isRecurring, String notes, AvailableStatus avlStatus, int totalSlots,
			Date createdAt, Date updatedAt, Set<Appointment> appointments) {
		super();
		this.availabilityId = availabilityId;
		this.doctor = doctor;
		this.availableDate = availableDate;
		this.startTime = startTime;
		this.endTime = endTime;
		this.slotType = slotType;
		this.isRecurring = isRecurring;
		this.notes = notes;
		this.avlStatus = avlStatus;
		this.totalSlots = totalSlots;
		this.createdAt = createdAt;
		this.updatedAt = updatedAt;
		this.appointments = appointments;
	}

	public DoctorAvailability() {
		super();
		// TODO Auto-generated constructor stub
	}
    
	   
    
}
