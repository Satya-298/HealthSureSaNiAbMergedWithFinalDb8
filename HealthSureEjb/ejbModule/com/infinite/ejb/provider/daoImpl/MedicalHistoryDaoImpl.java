package com.infinite.ejb.provider.daoImpl;

import com.infinite.ejb.provider.dao.MedicalHistoryDao;
import com.infinite.ejb.provider.model.*;
import com.infinite.ejb.recipient.model.Recipient;
import com.infinite.ejb.util.ConnectionHelper;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class MedicalHistoryDaoImpl implements MedicalHistoryDao {

    private Connection connection;
    private PreparedStatement pst;

    @Override
    public List<MedicalProcedure> searchByHid(String doctorId, String hid, String type) throws SQLException, ClassNotFoundException {
        List<MedicalProcedure> results = new ArrayList<>();
        String sql = "SELECT p.* FROM medical_procedures p " +
                    "JOIN recipients r ON p.recipient_id = r.recipient_id " +
                    "WHERE r.hid = ? AND p.doctor_id = ? AND p.procedure_type = ?";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, hid);
        pst.setString(2, doctorId);
        pst.setString(3, type.toUpperCase());
        
        ResultSet rs = pst.executeQuery();
        while (rs.next()) {
            results.add(mapMedicalProcedure(rs));
        }
        closeResources();
        return results;
    }

    @Override
    public List<MedicalProcedure> searchByNameStartsWith(String doctorId, String prefix, String type) throws SQLException, ClassNotFoundException {
        List<MedicalProcedure> results = new ArrayList<>();
        String sql = "SELECT p.* FROM medical_procedures p " +
                    "JOIN recipients r ON p.recipient_id = r.recipient_id " +
                    "WHERE p.doctor_id = ? AND p.procedure_type = ? " +
                    "AND (LOWER(r.first_name) LIKE ? OR LOWER(r.last_name) LIKE ?)";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, doctorId);
        pst.setString(2, type.toUpperCase());
        pst.setString(3, prefix.toLowerCase() + "%");
        pst.setString(4, prefix.toLowerCase() + "%");
        
        ResultSet rs = pst.executeQuery();
        while (rs.next()) {
            results.add(mapMedicalProcedure(rs));
        }
        closeResources();
        return results;
    }

    @Override
    public List<MedicalProcedure> searchByNameContains(String doctorId, String substring, String type) throws SQLException, ClassNotFoundException {
        List<MedicalProcedure> results = new ArrayList<>();
        String sql = "SELECT p.* FROM medical_procedures p " +
                    "JOIN recipients r ON p.recipient_id = r.recipient_id " +
                    "WHERE p.doctor_id = ? AND p.procedure_type = ? " +
                    "AND (LOWER(r.first_name) LIKE ? OR LOWER(r.last_name) LIKE ?)";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, doctorId);
        pst.setString(2, type.toUpperCase());
        pst.setString(3, "%" + substring.toLowerCase() + "%");
        pst.setString(4, "%" + substring.toLowerCase() + "%");
        
        ResultSet rs = pst.executeQuery();
        while (rs.next()) {
            results.add(mapMedicalProcedure(rs));
        }
        closeResources();
        return results;
    }

    @Override
    public List<MedicalProcedure> searchByMobile(String doctorId, String mobile, String type) throws SQLException, ClassNotFoundException {
        List<MedicalProcedure> results = new ArrayList<>();
        String sql = "SELECT p.* FROM medical_procedures p " +
                    "JOIN recipients r ON p.recipient_id = r.recipient_id " +
                    "WHERE p.doctor_id = ? AND p.procedure_type = ? AND r.mobile = ?";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, doctorId);
        pst.setString(2, type.toUpperCase());
        pst.setString(3, mobile);
        
        ResultSet rs = pst.executeQuery();
        while (rs.next()) {
            results.add(mapMedicalProcedure(rs));
        }
        closeResources();
        return results;
    }

    @Override
    public List<MedicalProcedure> searchByDoctorIdWithDetails(String doctorId, String type) throws SQLException, ClassNotFoundException {
        List<MedicalProcedure> results = new ArrayList<>();
        String sql = "SELECT p.* FROM medical_procedures p " +
                    "WHERE p.doctor_id = ? AND p.procedure_type = ?";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, doctorId);
        pst.setString(2, type.toUpperCase());
        
        ResultSet rs = pst.executeQuery();
        while (rs.next()) {
            MedicalProcedure procedure = mapMedicalProcedure(rs);
            procedure.setLogs(getProcedureLogs(procedure.getProcedureId()));
            results.add(procedure);
        }
        closeResources();
        return results;
    }

    @Override
    public List<MedicalProcedure> searchByNameExactMatch(String doctorId, String name, String type) throws SQLException, ClassNotFoundException {
        List<MedicalProcedure> results = new ArrayList<>();
        String sql = "SELECT p.* FROM medical_procedures p " +
                    "JOIN recipients r ON p.recipient_id = r.recipient_id " +
                    "WHERE p.doctor_id = ? AND p.procedure_type = ? " +
                    "AND (LOWER(CONCAT(r.first_name, ' ', r.last_name)) = ? " +
                    "OR LOWER(CONCAT(r.last_name, ' ', r.first_name)) = ?)";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, doctorId);
        pst.setString(2, type.toUpperCase());
        pst.setString(3, name.toLowerCase().trim());
        pst.setString(4, name.toLowerCase().trim());
        
        ResultSet rs = pst.executeQuery();
        while (rs.next()) {
            results.add(mapMedicalProcedure(rs));
        }
        closeResources();
        return results;
    }

    @Override
    public boolean doctorExists(String doctorId) throws SQLException, ClassNotFoundException {
        String sql = "SELECT 1 FROM doctors WHERE doctor_id = ?";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, doctorId);
        
        ResultSet rs = pst.executeQuery();
        boolean exists = rs.next();
        closeResources();
        return exists;
    }

    @Override
    public Prescription getPrescriptionWithDetails(String prescriptionId) throws SQLException, ClassNotFoundException {
        Prescription prescription = null;
        String sql = "SELECT * FROM prescriptions WHERE prescription_id = ?";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, prescriptionId);
        
        ResultSet rs = pst.executeQuery();
        if (rs.next()) {
            prescription = mapPrescription(rs);
            prescription.setPrescribedMedicines((Set<PrescribedMedicines>) getPrescribedMedicines(prescriptionId));
            prescription.setTests((Set<ProcedureTest>) getProcedureTests(prescriptionId));
        }
        closeResources();
        return prescription;
    }

    @Override
    public MedicalProcedure getProcedureWithLogs(String procedureId) throws SQLException, ClassNotFoundException {
        MedicalProcedure procedure = null;
        String sql = "SELECT * FROM medical_procedures WHERE procedure_id = ?";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, procedureId);
        
        ResultSet rs = pst.executeQuery();
        if (rs.next()) {
            procedure = mapMedicalProcedure(rs);
            procedure.setLogs(getProcedureLogs(procedureId));
        }
        closeResources();
        return procedure;
    }

    // Helper methods
    private MedicalProcedure mapMedicalProcedure(ResultSet rs) throws SQLException {
        MedicalProcedure procedure = new MedicalProcedure();
        procedure.setProcedureId(rs.getString("procedure_id"));
        procedure.setProcedureDate(rs.getDate("procedure_date"));
        procedure.setScheduledDate(rs.getDate("scheduled_date"));
        procedure.setFromDate(rs.getDate("from_date"));
        procedure.setToDate(rs.getDate("to_date"));
        procedure.setDiagnosis(rs.getString("diagnosis"));
        procedure.setRecommendations(rs.getString("recommendations"));
        procedure.setType(ProcedureType.valueOf(rs.getString("procedure_type")));
        procedure.setProcedureStatus(ProcedureStatus.valueOf(rs.getString("procedure_status")));
        procedure.setCreatedAt(rs.getDate("created_at"));
        
        // Set related objects (basic info only)
        Doctors doctor = new Doctors();
        doctor.setDoctorId(rs.getString("doctor_id"));
        procedure.setDoctor(doctor);
        
        Recipient recipient = new Recipient();
        recipient.sethId(rs.getString("recipient_id"));
        procedure.setRecipient(recipient);
        
        Provider provider = new Provider();
        provider.setProviderId(rs.getString("provider_id"));
        procedure.setProvider(provider);
        
        return procedure;
    }

    private Prescription mapPrescription(ResultSet rs) throws SQLException {
        Prescription prescription = new Prescription();
        prescription.setPrescriptionId(rs.getString("prescription_id"));
        prescription.setWrittenOn(rs.getDate("written_on"));
        prescription.setStartDate(rs.getDate("start_date"));
        prescription.setEndDate(rs.getDate("end_date"));
        prescription.setCreatedAt(rs.getDate("created_at"));
        
        // Set related objects (basic info only)
        Doctors doctor = new Doctors();
        doctor.setDoctorId(rs.getString("doctor_id"));
        prescription.setDoctor(doctor);
        
        Recipient recipient = new Recipient();
        recipient.sethId(rs.getString("recipient_id"));
        prescription.setRecipient(recipient);
        
        Provider provider = new Provider();
        provider.setProviderId(rs.getString("provider_id"));
        prescription.setProvider(provider);
        
        MedicalProcedure procedure = new MedicalProcedure();
        procedure.setProcedureId(rs.getString("procedure_id"));
        prescription.setProcedure(procedure);
        
        return prescription;
    }

    private List<PrescribedMedicines> getPrescribedMedicines(String prescriptionId) throws SQLException, ClassNotFoundException {
        List<PrescribedMedicines> medicines = new ArrayList<>();
        String sql = "SELECT * FROM prescribed_medicines WHERE prescription_id = ?";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, prescriptionId);
        
        ResultSet rs = pst.executeQuery();
        while (rs.next()) {
            PrescribedMedicines medicine = new PrescribedMedicines();
            medicine.setPrescribedId(rs.getString("prescribed_id"));
            medicine.setMedicineName(rs.getString("medicine_name"));
            medicine.setDosage(rs.getString("dosage"));
            medicine.setType(MedicineType.valueOf(rs.getString("type")));
            medicine.setDuration(rs.getString("duration"));
            medicine.setNotes(rs.getString("notes"));
            medicine.setStartDate(rs.getDate("start_date"));
            medicine.setEndDate(rs.getDate("end_date"));
            medicine.setCreatedAt(rs.getDate("created_at"));
            medicines.add(medicine);
        }
        closeResources();
        return medicines;
    }

    private List<ProcedureTest> getProcedureTests(String prescriptionId) throws SQLException, ClassNotFoundException {
        List<ProcedureTest> tests = new ArrayList<>();
        String sql = "SELECT * FROM procedure_tests WHERE prescription_id = ?";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, prescriptionId);
        
        ResultSet rs = pst.executeQuery();
        while (rs.next()) {
            ProcedureTest test = new ProcedureTest();
            test.setTestId(rs.getString("test_id"));
            test.setTestName(rs.getString("test_name"));
            test.setTestDate(rs.getDate("test_date"));
            test.setResultSummary(rs.getString("result_summary"));
            test.setCreatedAt(rs.getDate("created_at"));
            tests.add(test);
        }
        closeResources();
        return tests;
    }

    private Set<ProcedureDailyLog> getProcedureLogs(String procedureId) throws SQLException, ClassNotFoundException {
        Set<ProcedureDailyLog> logs = new HashSet<>();
        String sql = "SELECT * FROM procedure_daily_logs WHERE procedure_id = ?";
        
        connection = ConnectionHelper.getConnection();
        pst = connection.prepareStatement(sql);
        pst.setString(1, procedureId);
        
        ResultSet rs = pst.executeQuery();
        while (rs.next()) {
            ProcedureDailyLog log = new ProcedureDailyLog();
            log.setLogId(rs.getString("log_id"));
            log.setLogDate(rs.getDate("log_date"));
            log.setVitals(rs.getString("vitals"));
            log.setNotes(rs.getString("notes"));
            log.setCreatedAt(rs.getDate("created_at"));
            
            Doctors doctor = new Doctors();
            doctor.setDoctorId(rs.getString("doctor_id"));
            log.setloggedDoctor(doctor);
            
            logs.add(log);
        }
        closeResources();
        return logs;
    }

    private void closeResources() throws SQLException {
        if (pst != null) {
            pst.close();
        }
        if (connection != null) {
            connection.close();
        }
    }
}