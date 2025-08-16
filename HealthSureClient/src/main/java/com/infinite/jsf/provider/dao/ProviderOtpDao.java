package com.infinite.jsf.provider.dao;
 
import java.sql.SQLException;
 
import com.infinite.jsf.provider.model.Provider;
import com.infinite.jsf.provider.model.ProviderOtp;
import com.infinite.jsf.provider.model.Reason;
 
 
public interface ProviderOtpDao {
 
    String verifyOtp(String providerEmail, String otpCode, Reason reason) throws ClassNotFoundException, SQLException;
 
    ProviderOtp getLatestOtp(String providerEmail) throws ClassNotFoundException, SQLException;
 
    String markOtpAsVerified(int otpId) throws ClassNotFoundException, SQLException;
 
    String updateOtp(ProviderOtp otp) throws ClassNotFoundException, SQLException;
 
	String resendOtp(String email) throws ClassNotFoundException, SQLException;
 
	String generateOtp(Provider provider, Reason reason) throws ClassNotFoundException, SQLException;
 
	String resendLoginOtp(String email)throws ClassNotFoundException, SQLException;
}
 
 