package com.infinite.jsf.provider.daoImpl;
 
import java.util.List;
 
import org.hibernate.Query;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
 
import com.infinite.jsf.provider.dao.DoctorsDao;
import com.infinite.jsf.util.SessionHelper;
import com.infinite.jsf.provider.model.Doctors;
 
public class DoctorsDaoImpl implements DoctorsDao{
	SessionFactory sf;
	Session session;
 
	@Override
	 public void addDoctors(Doctors doctors) throws Exception {
        System.out.println("DAO Step 1: Entering addDoctors()");
 
        // 2) Obtain SessionFactory
        sf = SessionHelper.getSessionFactory();
        if (sf == null) {
            throw new IllegalStateException("SessionFactory is null");
        }
        System.out.println("DAO Step 2: SessionFactory obtained");
 
        // 3) Open session & begin transaction
        session = sf.openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            System.out.println("DAO Step 3: Transaction started");
 
            // 4) Persist the entity
            System.out.println("DAO Step 4: Saving Doctors entity: " + doctors);
            session.save(doctors);
 
            // 5) Commit
            tx.commit();
            System.out.println("DAO Step 5: Transaction committed");
 
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            System.out.println("DAO Step 6: Exception during save: " + e.getMessage());
            throw e;  // propagate so controller can handle it
        } finally {
            // 7) Close session
            session.close();
            System.out.println("DAO Step 7: Session closed");
        }
 
        System.out.println("DAO Step 8: Exiting addDoctors()");
    }
 
    
	@Override
    public String generateDoctorId() {
    	Session session = null;
        try {
        	sf = SessionHelper.getSessionFactory();
            session = sf.openSession();
            Query query = session.getNamedQuery("DoctorId");
            String latestId = (String) query.uniqueResult();
 
            if (latestId == null) {
                return "DOC001";
            } else {
                int num = Integer.parseInt(latestId.substring(5));
                return "DOC" + String.format("%03d", num + 1);
            }
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }
	
 
    @Override
    public Doctors searchByDoctorsId(int doctorId) throws Exception {
        sf = SessionHelper.getSessionFactory();
        session = sf.openSession();
        try {
            Query query = session.getNamedQuery("Doctor.findById");
            query.setParameter("doctorId", doctorId);
            return (Doctors) query.uniqueResult();
        } finally {
            session.close();
        }
    }
 
    @Override
    public List<Doctors> getAllDoctors() throws Exception {
        sf = SessionHelper.getSessionFactory();
        session = sf.openSession();
        List<Doctors>doctorsList = null;
        try {
            Query query = session.createQuery("FROM Doctors");
            doctorsList = query.list();
        }catch(Exception e) {
        	e.printStackTrace();
        	throw new Exception("Doctors List not found",e);
        } finally {
            session.close();
        }
		return doctorsList;
    }
 
    @Override
    public List<Doctors> searchByProviderId(String providerId) throws Exception {
        sf = SessionHelper.getSessionFactory();
        session = sf.openSession();
        try {
            Query query = session.getNamedQuery("Doctor.findByProviderId");
            query.setParameter("providerId", providerId);
            return query.list();
        } finally {
            session.close();
        }
    }
 
    @Override
    public void updateDoctors(Doctors doctor) throws Exception {
        sf = SessionHelper.getSessionFactory();
        session = sf.openSession();
        try {
            Transaction tx = session.beginTransaction();
            session.update(doctor);
            tx.commit();
        } finally {
            session.close();
        }
    }
 
    @Override
    public void deleteDoctors(int doctorId) throws Exception {
        sf = SessionHelper.getSessionFactory();
        session = sf.openSession();
        try {
            Doctors doctor = (Doctors) session.get(Doctors.class, doctorId);
            Transaction tx = session.beginTransaction();
            session.delete(doctor);
            tx.commit();
        } finally {
            session.close();
        }
    }
 
   
 
}
 
 