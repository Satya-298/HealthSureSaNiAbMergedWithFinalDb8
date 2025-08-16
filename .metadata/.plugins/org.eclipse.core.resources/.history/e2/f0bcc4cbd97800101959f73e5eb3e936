package com.infinite.jsf.provider.daoImpl;

import java.sql.Time;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import org.hibernate.Query;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import com.infinite.jsf.provider.dao.DoctorAvailabilityDao;
import com.infinite.jsf.provider.model.AvailableStatus;
import com.infinite.jsf.provider.model.DoctorAvailability;
import com.infinite.jsf.provider.model.Doctors;
import com.infinite.jsf.util.SessionHelper;

public class DoctorAvailabilityDaoImpl implements DoctorAvailabilityDao {

    @Override
    public String addAvailability(DoctorAvailability availability) {
        Session session = null;
        Transaction tx = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            tx = session.beginTransaction();
            
            // Generate ID if not set
            if(availability.getAvailabilityId() == null) {
                availability.setAvailabilityId(generateAvailabilityId());
            }
            
            session.save(availability);
            tx.commit();
            return "Doctor Availability added...";
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public String updateAvailability(DoctorAvailability availability) {
        Session session = null;
        Transaction tx = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            tx = session.beginTransaction();
            
            session.update(availability);
            tx.commit();
            return "Doctor Availability updated...";
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public String generateAvailabilityId() {
        Session session = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            
            Query query = session.createQuery(
                "SELECT MAX(availabilityId) FROM DoctorAvailability");
            String latestId = (String) query.uniqueResult();
            
            if (latestId == null) {
                return "AVAIL001";
            } else {
                int num = Integer.parseInt(latestId.substring(5));
                return "AVAIL" + String.format("%03d", num + 1);
            }
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public boolean isDoctorUnderProvider(String doctorId) {
        Session session = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            
            Doctors doctor = (Doctors) session.get(Doctors.class, doctorId);
            return doctor != null && doctor.getProvider().getProviderId() != null 
                && !doctor.getProvider().getProviderId().trim().isEmpty();
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public Doctors getDoctorById(String doctorId) {
        Session session = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            return (Doctors) session.get(Doctors.class, doctorId);
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public boolean existsAvailability(String doctorId, Date availableDate) {
        Session session = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            
            Query query = session.createQuery(
                "SELECT COUNT(*) FROM DoctorAvailability WHERE doctor.doctorId = :doctorId " +
                "AND availableDate = :availableDate");
            query.setParameter("doctorId", doctorId);
            query.setParameter("availableDate", availableDate);
            
            Long count = (Long) query.uniqueResult();
            return count != null && count > 0;
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public boolean isAvailabilityExists(String doctorId, Date availableDate, Time startTime, Time endTime) {
        Session session = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            
            Query query = session.createQuery(
                "SELECT COUNT(*) FROM DoctorAvailability WHERE doctor.doctorId = :doctorId " +
                "AND availableDate = :availableDate AND startTime = :startTime AND endTime = :endTime");
            query.setParameter("doctorId", doctorId);
            query.setParameter("availableDate", availableDate);
            query.setParameter("startTime", startTime);
            query.setParameter("endTime", endTime);
            
            Long count = (Long) query.uniqueResult();
            return count != null && count > 0;
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public List<DoctorAvailability> getAvailabilityByDateAndDoctor(Date selectedDate, String doctorId) {
        Session session = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            
            Query query = session.createQuery(
                "FROM DoctorAvailability da WHERE da.doctor.doctorId = :doctorId " +
                "AND da.availableDate = :selectedDate");
            query.setParameter("doctorId", doctorId);
            query.setParameter("selectedDate", selectedDate);
            
            return query.list();
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public List<Date> getFutureAvailableDatesByDoctor(String doctorId) {
        Session session = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            
            Date currentDate = new Date();
            
            Query query = session.createQuery(
                "SELECT DISTINCT availableDate FROM DoctorAvailability " +
                "WHERE doctor.doctorId = :doctorId AND availableDate >= :currentDate " +
                "ORDER BY availableDate ASC");
            query.setParameter("doctorId", doctorId);
            query.setParameter("currentDate", currentDate);
            
            return query.list();
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public boolean activateAvailability(String availabilityId) {
        Session session = null;
        Transaction tx = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            tx = session.beginTransaction();
            
            DoctorAvailability availability = (DoctorAvailability) session.get(DoctorAvailability.class, availabilityId);
            if (availability == null || availability.getAvlStatus() == AvailableStatus.ACTIVE) {
                return false;
            }
            
            availability.setAvlStatus(AvailableStatus.ACTIVE);
            availability.setUpdatedAt(new Date());
            session.update(availability);
            
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public boolean deactivateAvailability(String availabilityId) {
        Session session = null;
        Transaction tx = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            tx = session.beginTransaction();
            
            DoctorAvailability availability = (DoctorAvailability) session.get(DoctorAvailability.class, availabilityId);
            if (availability == null || availability.getAvlStatus() == AvailableStatus.INACTIVE) {
                return false;
            }
            
            // Update availability status
            availability.setAvlStatus(AvailableStatus.INACTIVE);
            availability.setUpdatedAt(new Date());
            session.update(availability);
            
            // Cancel related appointments
            Query updateAppointments = session.createQuery(
                "UPDATE Appointment SET status = 'CANCELLED', cancelledAt = :now, " +
                "notes = CONCAT(COALESCE(notes, ''), ' Cancelled due to doctor availability deactivation.') " +
                "WHERE availability.availabilityId = :availabilityId " +
                "AND status IN ('PENDING', 'BOOKED')");
            updateAppointments.setParameter("now", new Date());
            updateAppointments.setParameter("availabilityId", availabilityId);
            int cancelledCount = updateAppointments.executeUpdate();
            
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public DoctorAvailability getAvailabilityById(String availabilityId) {
        Session session = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            return (DoctorAvailability) session.get(DoctorAvailability.class, availabilityId);
        } finally {
            if (session != null) session.close();
        }
    }

    @Override
    public boolean hasBookedAppointments(String availabilityId) {
        Session session = null;
        try {
            SessionFactory sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            
            Query query = session.createQuery(
                "SELECT COUNT(*) FROM Appointment WHERE availability.availabilityId = :availabilityId " +
                "AND status IN ('BOOKED', 'PENDING')");
            query.setParameter("availabilityId", availabilityId);
            
            Long count = (Long) query.uniqueResult();
            return count != null && count > 0;
        } finally {
            if (session != null) session.close();
        }
    }
}