package com.infinite.ejb.provider.dao;

import com.infinite.ejb.provider.model.MedicalProcedure;
import com.infinite.ejb.provider.model.Prescription;

import java.sql.SQLException;
import java.util.List;

public interface MedicalHistoryDao {

    List<MedicalProcedure> searchByHid(String doctorId, String hid, String type) throws SQLException, ClassNotFoundException;

    List<MedicalProcedure> searchByNameStartsWith(String doctorId, String prefix, String type) throws SQLException, ClassNotFoundException;

    List<MedicalProcedure> searchByNameContains(String doctorId, String substring, String type) throws SQLException, ClassNotFoundException;

    List<MedicalProcedure> searchByMobile(String doctorId, String mobile, String type) throws SQLException, ClassNotFoundException;

    List<MedicalProcedure> searchByDoctorIdWithDetails(String doctorId, String type) throws SQLException, ClassNotFoundException;

    List<MedicalProcedure> searchByNameExactMatch(String doctorId, String name, String type) throws SQLException, ClassNotFoundException;

    boolean doctorExists(String doctorId) throws SQLException, ClassNotFoundException;

    Prescription getPrescriptionWithDetails(String prescriptionId) throws SQLException, ClassNotFoundException;

    MedicalProcedure getProcedureWithLogs(String procedureId) throws SQLException, ClassNotFoundException;
}