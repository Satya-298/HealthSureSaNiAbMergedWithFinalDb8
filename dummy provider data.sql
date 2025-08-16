USE healthsure;

-- Insert into Provider (note: table name is singular in schema)
INSERT INTO Providers (provider_id, provider_name, hospital_name, telephone, email, password, address, city, state, zipcode, status)
VALUES 
('PROV001', 'Metro Health Systems', 'Metro General Hospital', '2175550100', 'metrohealth@example.com', '$2a$10$xJwL5v5Jz5Jz5Jz5Jz5JzO', 
 '456 Health Avenue', 'Springfield', 'Illinois', '62704', 'APPROVED'),
('PROV002', 'City Medical Group', 'City Central Hospital', '2175550200', 'citymedical@example.com', '$2a$10$yKwL6v6Kz6Kz6Kz6Kz6KzP',
 '789 Medical Center Drive', 'Springfield', 'Illinois', '62708', 'APPROVED'),
('PROV003', 'Regional Healthcare', 'Regional Medical Center', '2175550300', 'regionalhealth@example.com', '$2a$10$zLxM7v7Lz7Lz7Lz7Lz7LzQ',
 '123 Wellness Way', 'Springfield', 'Illinois', '62712', 'PENDING');

-- Insert into Doctors (updated to match schema)
-- Standard Doctors (25)
INSERT INTO Doctors (doctor_id, provider_id, doctor_name, qualification, specialization, license_no, email, phone_number, address, gender, doctor_type, doctor_status)
VALUES 
('DOC001', 'PROV001', 'Dr. James Wilson', 'MD, Internal Medicine', 'Cardiology', 'LIC001', 'jwilson@metrohealth.com', '2175551001', '123 Oak St, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC002', 'PROV001', 'Dr. Sarah Johnson', 'MD, Pediatrics', 'Pediatrics', 'LIC002', 'sjohnson@metrohealth.com', '2175551002', '456 Maple Ave, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC003', 'PROV001', 'Dr. Robert Chen', 'MD, Surgery', 'Orthopedics', 'LIC003', 'rchen@metrohealth.com', '2175551003', '789 Pine Rd, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC004', 'PROV001', 'Dr. Emily Davis', 'MD, OBGYN', 'Obstetrics', 'LIC004', 'edavis@metrohealth.com', '2175551004', '321 Elm St, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC005', 'PROV001', 'Dr. Michael Brown', 'MD, Neurology', 'Neurology', 'LIC005', 'mbrown@metrohealth.com', '2175551005', '654 Birch Ln, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC006', 'PROV001', 'Dr. Jennifer Lee', 'MD, Dermatology', 'Dermatology', 'LIC006', 'jlee@metrohealth.com', '2175551006', '987 Cedar Blvd, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC007', 'PROV001', 'Dr. David Miller', 'MD, Cardiology', 'Cardiology', 'LIC007', 'dmiller@metrohealth.com', '2175551007', '135 Walnut Dr, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC008', 'PROV001', 'Dr. Lisa Taylor', 'MD, Pediatrics', 'Pediatrics', 'LIC008', 'ltaylor@metrohealth.com', '2175551008', '246 Cherry St, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC009', 'PROV001', 'Dr. William Clark', 'MD, Surgery', 'General Surgery', 'LIC009', 'wclark@metrohealth.com', '2175551009', '357 Oakwood Ave, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC010', 'PROV001', 'Dr. Amanda White', 'MD, Psychiatry', 'Psychiatry', 'LIC010', 'awhite@metrohealth.com', '2175551010', '468 Pinecrest Dr, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC011', 'PROV001', 'Dr. Richard Harris', 'MD, Oncology', 'Oncology', 'LIC011', 'rharris@metrohealth.com', '2175551011', '579 Maplewood Rd, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC012', 'PROV001', 'Dr. Patricia Martin', 'MD, Endocrinology', 'Endocrinology', 'LIC012', 'pmartin@metrohealth.com', '2175551012', '680 Elmwood Ave, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC013', 'PROV001', 'Dr. Thomas Anderson', 'MD, Gastroenterology', 'Gastroenterology', 'LIC013', 'tanderson@metrohealth.com', '2175551013', '791 Birchwood Ln, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC014', 'PROV001', 'Dr. Susan Thompson', 'MD, Rheumatology', 'Rheumatology', 'LIC014', 'sthompson@metrohealth.com', '2175551014', '802 Cedarcrest Blvd, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC015', 'PROV001', 'Dr. Charles Moore', 'MD, Pulmonology', 'Pulmonology', 'LIC015', 'cmoore@metrohealth.com', '2175551015', '913 Walnutwood Dr, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC016', 'PROV001', 'Dr. Karen Allen', 'MD, Nephrology', 'Nephrology', 'LIC016', 'kallen@metrohealth.com', '2175551016', '124 Cherryhill St, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC017', 'PROV001', 'Dr. Steven Young', 'MD, Urology', 'Urology', 'LIC017', 'syoung@metrohealth.com', '2175551017', '235 Oakridge Ave, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC018', 'PROV001', 'Dr. Nancy King', 'MD, Hematology', 'Hematology', 'LIC018', 'nking@metrohealth.com', '2175551018', '346 Pineview Rd, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC019', 'PROV001', 'Dr. Brian Wright', 'MD, Allergy', 'Allergy', 'LIC019', 'bwright@metrohealth.com', '2175551019', '457 Mapleview Ave, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC020', 'PROV001', 'Dr. Jessica Scott', 'MD, Infectious Disease', 'Infectious Disease', 'LIC020', 'jscott@metrohealth.com', '2175551020', '568 Elmview Ln, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC021', 'PROV001', 'Dr. Kevin Baker', 'MD, Cardiology', 'Cardiology', 'LIC021', 'kbaker@metrohealth.com', '2175551021', '679 Birchview Blvd, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC022', 'PROV001', 'Dr. Melissa Green', 'MD, Pediatrics', 'Pediatrics', 'LIC022', 'mgreen@metrohealth.com', '2175551022', '780 Cedarview Dr, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC023', 'PROV001', 'Dr. Jason Adams', 'MD, Neurology', 'Neurology', 'LIC023', 'jadams@metrohealth.com', '2175551023', '891 Walnutview St, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC024', 'PROV001', 'Dr. Rebecca Nelson', 'MD, Dermatology', 'Dermatology', 'LIC024', 'rnelson@metrohealth.com', '2175551024', '902 Cherryview Ave, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC025', 'PROV001', 'Dr. Daniel Carter', 'MD, Orthopedics', 'Orthopedics', 'LIC025', 'dcarter@metrohealth.com', '2175551025', '013 Oakview Rd, Springfield', 'MALE', 'STANDARD', 'ON_LEAVE');

-- Adhoc Doctors (8)
INSERT INTO Doctors (doctor_id, provider_id, doctor_name, qualification, specialization, license_no, email, phone_number, address, gender, doctor_type, doctor_status)
VALUES 
('DOC026', 'PROV001', 'Dr. Laura Hill', 'MD, Emergency Medicine', 'Emergency Medicine', 'LIC026', 'lhill@metrohealth.com', '2175551026', '124 Pinehurst Dr, Springfield', 'FEMALE', 'ADHOC', 'ACTIVE'),
('DOC027', 'PROV001', 'Dr. Mark Roberts', 'MD, Radiology', 'Radiology', 'LIC027', 'mroberts@metrohealth.com', '2175551027', '235 Maplehurst Ave, Springfield', 'MALE', 'ADHOC', 'ACTIVE'),
('DOC028', 'PROV001', 'Dr. Samantha Bell', 'MD, Pathology', 'Pathology', 'LIC028', 'sbell@metrohealth.com', '2175551028', '346 Elmhurst Ln, Springfield', 'FEMALE', 'ADHOC', 'ACTIVE'),
('DOC029', 'PROV001', 'Dr. Paul Cooper', 'MD, Anesthesiology', 'Anesthesiology', 'LIC029', 'pcooper@metrohealth.com', '2175551029', '457 Birchhurst Blvd, Springfield', 'MALE', 'ADHOC', 'ACTIVE'),
('DOC030', 'PROV001', 'Dr. Rachel Ward', 'MD, Family Medicine', 'Family Medicine', 'LIC030', 'rward@metrohealth.com', '2175551030', '568 Cedarhurst Dr, Springfield', 'FEMALE', 'ADHOC', 'ACTIVE'),
('DOC031', 'PROV001', 'Dr. Eric Murphy', 'MD, Emergency Medicine', 'Emergency Medicine', 'LIC031', 'emurphy@metrohealth.com', '2175551031', '679 Walnuthurst St, Springfield', 'MALE', 'ADHOC', 'ACTIVE'),
('DOC032', 'PROV001', 'Dr. Olivia Foster', 'MD, Radiology', 'Radiology', 'LIC032', 'ofoster@metrohealth.com', '2175551032', '780 Cherryhurst Ave, Springfield', 'FEMALE', 'ADHOC', 'ACTIVE'),
('DOC033', 'PROV001', 'Dr. Gregory Price', 'MD, Pathology', 'Pathology', 'LIC033', 'gprice@metrohealth.com', '2175551033', '891 Oakhurst Rd, Springfield', 'MALE', 'ADHOC', 'INACTIVE');

-- Doctors from other providers
INSERT INTO Doctors (doctor_id, provider_id, doctor_name, qualification, specialization, license_no, email, phone_number, address, gender, doctor_type, doctor_status)
VALUES 
('DOC034', 'PROV002', 'Dr. Angela Martinez', 'MD, Internal Medicine', 'Cardiology', 'LIC034', 'amartinez@citymedical.com', '2175552001', '123 Health St, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE'),
('DOC035', 'PROV002', 'Dr. Benjamin Wong', 'MD, Pediatrics', 'Pediatrics', 'LIC035', 'bwong@citymedical.com', '2175552002', '456 Care Ave, Springfield', 'MALE', 'STANDARD', 'ACTIVE'),
('DOC036', 'PROV003', 'Dr. Sophia Patel', 'MD, Family Medicine', 'Family Medicine', 'LIC036', 'spatel@regionalhealth.com', '2175553001', '789 Wellness Rd, Springfield', 'FEMALE', 'STANDARD', 'ACTIVE');

-- Insert into Recipient
-- Only mobile numbers updated; rest remains same
INSERT INTO Recipient (h_id, first_name, last_name, mobile, user_name, gender, dob, address, password, email, status)
VALUES
('HID001', 'Satya', 'Mishra', '9870000001', 'johnsmith', 'MALE', '1980-05-15', '123 Main St, Springfield', '$2a$10$x...', 'sp.mishradevil@gmail.com', 'ACTIVE'),
('HID002', 'Abhisekh', 'Narayan', '9870000002', 'maryj', 'MALE', '1985-07-22', '456 Oak Ave, Springfield', '$2a$10$x...', 'abhisheksingh.in69@gmail.com', 'ACTIVE'),
('HID003', 'Samikshya', 'Panda', '9879000003', 'robertw', 'FEMALE', '1978-03-10', '789 Pine Rd, Springfield', '$2a$10$x...', 'pandasamikshya313@gmail.com', 'ACTIVE'),
('HID004', 'Usha', 'Bharti', '9870000004', 'jenniferb', 'FEMALE', '1990-11-05', '321 Elm St, Springfield', '$2a$10$x...', 'ushabharti225@gmail.com', 'ACTIVE'),
('HID005', 'Nirmalya', 'Satapathy', '9870000005', 'michaelj', 'MALE', '1982-09-18', '654 Maple Ln, Springfield', '$2a$10$x...', 'nirmalyasuman@gmail.com', 'ACTIVE'),
('HID006', 'Lisa', 'Garcia', '9870000006', 'lisag', 'FEMALE', '1975-12-30', '987 Cedar Blvd, Springfield', '$2a$10$x...', 'lisa.garcia@example.com', 'ACTIVE'),
('HID007', 'David', 'Miller', '9870000007', 'davidm', 'MALE', '1988-06-25', '135 Walnut Dr, Springfield', '$2a$10$x...', 'david.miller@example.com', 'ACTIVE'),
('HID008', 'Susan', 'Davis', '9870000008', 'susand', 'FEMALE', '1992-02-14', '246 Cherry St, Springfield', '$2a$10$x...', 'susan.davis@example.com', 'ACTIVE'),
('HID009', 'Richard', 'Rodriguez', '9870000009', 'richardr', 'MALE', '1983-08-07', '357 Oakwood Ave, Springfield', '$2a$10$x...', 'richard.rodriguez@example.com', 'ACTIVE'),
('HID010', 'Jessica', 'Martinez', '9870000010', 'jessicam', 'FEMALE', '1979-04-19', '468 Pinecrest Dr, Springfield', '$2a$10$x...', 'jessica.martinez@example.com', 'ACTIVE'),
('HID011', 'Thomas', 'Hernandez', '9870000011', 'thomash', 'MALE', '1995-01-23', '579 Maplewood Rd, Springfield', '$2a$10$x...', 'thomas.hernandez@example.com', 'ACTIVE'),
('HID012', 'Karen', 'Lopez', '9870000012', 'karenl', 'FEMALE', '1987-10-11', '680 Elmwood Ave, Springfield', '$2a$10$x...', 'karen.lopez@example.com', 'ACTIVE'),
('HID013', 'Charles', 'Gonzalez', '9870000013', 'charlesg', 'MALE', '1976-07-28', '791 Birchwood Ln, Springfield', '$2a$10$x...', 'charles.gonzalez@example.com', 'ACTIVE'),
('HID014', 'Nancy', 'Wilson', '9870000014', 'nancyw', 'FEMALE', '1991-03-16', '802 Cedarcrest Blvd, Springfield', '$2a$10$x...', 'nancy.wilson@example.com', 'ACTIVE'),
('HID015', 'Daniel', 'Anderson', '9870000015', 'daniela', 'MALE', '1984-09-02', '913 Walnutwood Dr, Springfield', '$2a$10$x...', 'daniel.anderson@example.com', 'ACTIVE'),
('HID016', 'Sarah', 'Thomas', '9870000016', 'saraht', 'FEMALE', '1978-12-09', '124 Cherryhill St, Springfield', '$2a$10$x...', 'sarah.thomas@example.com', 'ACTIVE'),
('HID017', 'Matthew', 'Taylor', '9870000017', 'matthewt', 'MALE', '1989-05-21', '235 Oakridge Ave, Springfield', '$2a$10$x...', 'matthew.taylor@example.com', 'ACTIVE'),
('HID018', 'Betty', 'Moore', '9870000018', 'bettym', 'FEMALE', '1981-11-30', '346 Pineview Rd, Springfield', '$2a$10$x...', 'betty.moore@example.com', 'ACTIVE'),
('HID019', 'Anthony', 'Jackson', '9870000019', 'anthonyj', 'MALE', '1993-02-14', '457 Mapleview Ave, Springfield', '$2a$10$x...', 'anthony.jackson@example.com', 'ACTIVE'),
('HID020', 'Margaret', 'Martin', '9870000020', 'margaretm', 'FEMALE', '1977-08-27', '568 Elmview Ln, Springfield', '$2a$10$x...', 'margaret.martin@example.com', 'ACTIVE'),
('HID021', 'Donald', 'Lee', '9870000021', 'donaldl', 'MALE', '1986-04-03', '679 Birchview Blvd, Springfield', '$2a$10$x...', 'donald.lee@example.com', 'ACTIVE'),
('HID022', 'Dorothy', 'Perez', '9870000022', 'dorothyp', 'FEMALE', '1994-07-19', '780 Cedarview Dr, Springfield', '$2a$10$x...', 'dorothy.perez@example.com', 'ACTIVE'),
('HID023', 'Steven', 'Thompson', '9870000023', 'stevent', 'MALE', '1980-01-25', '891 Walnutview St, Springfield', '$2a$10$x...', 'steven.thompson@example.com', 'ACTIVE'),
('HID024', 'Sandra', 'White', '9870000024', 'sandraw', 'FEMALE', '1979-10-08', '902 Cherryview Ave, Springfield', '$2a$10$x...', 'sandra.white@example.com', 'ACTIVE'),
('HID025', 'Paul', 'Harris', '9870000025', 'paulh', 'MALE', '1983-06-12', '013 Oakview Rd, Springfield', '$2a$10$x...', 'paul.harris@example.com', 'ACTIVE'),
('HID026', 'Carol', 'Clark', '9870000026', 'carolc', 'FEMALE', '1990-03-28', '124 Pinehurst Dr, Springfield', '$2a$10$x...', 'carol.clark@example.com', 'ACTIVE'),
('HID027', 'Mark', 'Lewis', '9870000027', 'markl', 'MALE', '1987-09-15', '235 Maplehurst Ave, Springfield', '$2a$10$x...', 'mark.lewis@example.com', 'ACTIVE'),
('HID028', 'Ruth', 'Robinson', '9870000028', 'ruthr', 'FEMALE', '1975-12-04', '346 Elmhurst Ln, Springfield', '$2a$10$x...', 'ruth.robinson@example.com', 'ACTIVE'),
('HID029', 'George', 'Walker', '9870000029', 'georgew', 'MALE', '1982-05-20', '457 Birchhurst Blvd, Springfield', '$2a$10$x...', 'george.walker@example.com', 'ACTIVE'),
('HID030', 'Sharon', 'Hall', '9870000030', 'sharonh', 'FEMALE', '1991-08-13', '568 Cedarhurst Dr, Springfield', '$2a$10$x...', 'sharon.hall@example.com', 'ACTIVE'),
('HID031', 'Kenneth', 'Allen', '9870000031', 'kennetha', 'MALE', '1984-02-17', '679 Walnuthurst St, Springfield', '$2a$10$x...', 'kenneth.allen@example.com', 'ACTIVE'),
('HID032', 'Donna', 'Young', '9870000032', 'donnay', 'FEMALE', '1978-11-23', '780 Cherryhurst Ave, Springfield', '$2a$10$x...', 'donna.young@example.com', 'ACTIVE'),
('HID033', 'Edward', 'King', '9870000033', 'edwardk', 'MALE', '1989-07-07', '891 Oakhurst Rd, Springfield', '$2a$10$x...', 'edward.king@example.com', 'ACTIVE');

-- Insert insurance companies
INSERT INTO Insurance_company (company_id, name, logo_url, head_office, contact_email, contact_phone)
VALUES
('COMP001', 'HealthGuard', 'logo1.png', 'New York', 'contact@healthguard.com', '18001234567'),
('COMP002', 'LifeSecure', 'logo2.png', 'Chicago', 'info@lifesecure.com', '18009876543'),
('COMP003', 'WellCare', 'logo3.png', 'Los Angeles', 'support@wellcare.com', '18005556677');

-- Insert insurance plans (20 plans)
INSERT INTO Insurance_plan (plan_id, company_id, plan_name, plan_type, min_entry_age, max_entry_age, description, available_cover_amounts, waiting_period, periodic_diseases)
VALUES
('PLAN001', 'COMP001', 'HealthGuard Gold', 'SELF', 18, 65, 'Comprehensive individual coverage', '500000,1000000,2000000', '30 days', 'NO'),
('PLAN002', 'COMP001', 'HealthGuard Family', 'FAMILY', 18, 65, 'Family coverage for up to 10 members', '1000000,2000000,3000000', '30 days', 'NO'),
('PLAN003', 'COMP001', 'HealthGuard Senior', 'SENIOR', 50, 75, 'Special coverage for seniors', '300000,500000,1000000', '90 days', 'YES'),
('PLAN004', 'COMP002', 'LifeSecure Basic', 'SELF', 18, 60, 'Basic individual coverage', '300000,500000', '60 days', 'NO'),
('PLAN005', 'COMP002', 'LifeSecure Family Plus', 'FAMILY', 18, 60, 'Premium family coverage', '1500000,2500000', '60 days', 'NO'),
('PLAN006', 'COMP002', 'LifeSecure Critical', 'CRITICAL_ILLNESS', 25, 65, 'Critical illness coverage', '1000000,2000000', '180 days', 'YES'),
('PLAN007', 'COMP003', 'WellCare Standard', 'SELF', 20, 70, 'Standard individual plan', '400000,800000', '45 days', 'NO'),
('PLAN008', 'COMP003', 'WellCare Family', 'FAMILY', 20, 70, 'Standard family plan', '1200000,1800000', '45 days', 'NO'),
('PLAN009', 'COMP003', 'WellCare Senior Plus', 'SENIOR', 55, 80, 'Senior coverage with extra benefits', '500000,1000000', '90 days', 'YES'),
('PLAN010', 'COMP001', 'HealthGuard Platinum', 'SELF', 21, 65, 'Premium individual coverage', '1000000,2000000,3000000', '15 days', 'NO'),
('PLAN011', 'COMP001', 'HealthGuard Executive', 'FAMILY', 21, 65, 'Executive family coverage', '2000000,3000000,5000000', '15 days', 'NO'),
('PLAN012', 'COMP002', 'LifeSecure Gold', 'SELF', 18, 65, 'Gold level individual coverage', '750000,1500000', '30 days', 'NO'),
('PLAN013', 'COMP002', 'LifeSecure Silver', 'SELF', 18, 65, 'Silver level individual coverage', '500000,1000000', '30 days', 'NO'),
('PLAN014', 'COMP002', 'LifeSecure Bronze', 'SELF', 18, 65, 'Bronze level individual coverage', '250000,500000', '30 days', 'NO'),
('PLAN015', 'COMP003', 'WellCare Premium', 'SELF', 18, 70, 'Premium individual coverage', '1000000,2000000', '30 days', 'NO'),
('PLAN016', 'COMP003', 'WellCare Essential', 'SELF', 18, 70, 'Essential individual coverage', '300000,600000', '30 days', 'NO'),
('PLAN017', 'COMP003', 'WellCare Critical Plus', 'CRITICAL_ILLNESS', 30, 65, 'Enhanced critical illness coverage', '1500000,3000000', '120 days', 'YES'),
('PLAN018', 'COMP001', 'HealthGuard Critical', 'CRITICAL_ILLNESS', 25, 65, 'Critical illness coverage', '1000000,2000000', '120 days', 'YES'),
('PLAN019', 'COMP002', 'LifeSecure Senior', 'SENIOR', 50, 75, 'Senior coverage plan', '400000,800000', '90 days', 'YES'),
('PLAN020', 'COMP003', 'WellCare Family Plus', 'FAMILY', 20, 70, 'Enhanced family coverage', '1500000,2500000', '30 days', 'NO');
-- Insert coverage options (multiple per plan)
INSERT INTO Insurance_coverage_option (coverage_id, plan_id, premium_amount, coverage_amount)
VALUES
('COV001', 'PLAN001', 5000, 500000),
('COV002', 'PLAN001', 8000, 1000000),
('COV003', 'PLAN001', 12000, 2000000),
('COV004', 'PLAN002', 15000, 1000000),
('COV005', 'PLAN002', 22000, 2000000),
('COV006', 'PLAN002', 30000, 3000000),
('COV007', 'PLAN003', 10000, 300000),
('COV008', 'PLAN003', 15000, 500000),
('COV009', 'PLAN003', 25000, 1000000),
('COV010', 'PLAN004', 3000, 300000),
('COV011', 'PLAN004', 4500, 500000),
('COV012', 'PLAN005', 18000, 1500000),
('COV013', 'PLAN005', 28000, 2500000),
('COV014', 'PLAN006', 12000, 1000000),
('COV015', 'PLAN006', 20000, 2000000),
('COV016', 'PLAN007', 4000, 400000),
('COV017', 'PLAN007', 7000, 800000),
('COV018', 'PLAN008', 12000, 1200000),
('COV019', 'PLAN008', 16000, 1800000),
('COV020', 'PLAN009', 12000, 500000),
('COV021', 'PLAN009', 18000, 1000000),
('COV022', 'PLAN010', 10000, 1000000),
('COV023', 'PLAN010', 18000, 2000000),
('COV024', 'PLAN010', 25000, 3000000),
('COV025', 'PLAN011', 25000, 2000000),
('COV026', 'PLAN011', 35000, 3000000),
('COV027', 'PLAN011', 50000, 5000000),
('COV028', 'PLAN012', 7000, 750000),
('COV029', 'PLAN012', 12000, 1500000),
('COV030', 'PLAN013', 5000, 500000),
('COV031', 'PLAN013', 8000, 1000000),
('COV032', 'PLAN014', 3000, 250000),
('COV033', 'PLAN014', 4500, 500000),
('COV034', 'PLAN015', 10000, 1000000),
('COV035', 'PLAN015', 18000, 2000000),
('COV036', 'PLAN016', 3000, 300000),
('COV037', 'PLAN016', 5000, 600000),
('COV038', 'PLAN017', 15000, 1500000),
('COV039', 'PLAN017', 25000, 3000000),
('COV040', 'PLAN018', 12000, 1000000),
('COV041', 'PLAN018', 20000, 2000000),
('COV042', 'PLAN019', 10000, 400000),
('COV043', 'PLAN019', 15000, 800000),
('COV044', 'PLAN020', 20000, 1500000),
('COV045', 'PLAN020', 30000, 2500000);
-- Insert subscriptions for patients (5 patients with 20 plans each)
-- For H001 (20 plans - mix of individual and family)
-- For H001 (20 plans)
INSERT INTO subscribe (subscribe_id, h_id, coverage_id, subscribe_date, expiry_date, type, status, total_premium, amount_paid, start_date)
VALUES
('SUB001', 'HID001', 'COV001', '2023-01-01', '2024-01-01', 'INDIVIDUAL', 'ACTIVE', 5000, 5000, '2023-01-01'),
('SUB002', 'HID001', 'COV004', '2023-02-01', '2024-02-01', 'FAMILY', 'ACTIVE', 15000, 15000, '2023-02-01'),
('SUB003', 'HID001', 'COV007', '2023-03-01', '2024-03-01', 'INDIVIDUAL', 'ACTIVE', 10000, 10000, '2023-03-01'),
('SUB004', 'HID001', 'COV010', '2023-04-01', '2024-04-01', 'INDIVIDUAL', 'ACTIVE', 3000, 3000, '2023-04-01'),
('SUB005', 'HID001', 'COV012', '2023-05-01', '2024-05-01', 'FAMILY', 'ACTIVE', 18000, 18000, '2023-05-01'),
('SUB006', 'HID001', 'COV014', '2023-06-01', '2024-06-01', 'INDIVIDUAL', 'ACTIVE', 12000, 12000, '2023-06-01'),
('SUB007', 'HID001', 'COV016', '2023-07-01', '2024-07-01', 'INDIVIDUAL', 'ACTIVE', 4000, 4000, '2023-07-01'),
('SUB008', 'HID001', 'COV018', '2023-08-01', '2024-08-01', 'FAMILY', 'ACTIVE', 12000, 12000, '2023-08-01'),
('SUB009', 'HID001', 'COV020', '2023-09-01', '2024-09-01', 'INDIVIDUAL', 'ACTIVE', 12000, 12000, '2023-09-01'),
('SUB010', 'HID001', 'COV022', '2023-10-01', '2024-10-01', 'INDIVIDUAL', 'ACTIVE', 10000, 10000, '2023-10-01'),
('SUB011', 'HID001', 'COV025', '2023-11-01', '2024-11-01', 'FAMILY', 'ACTIVE', 25000, 25000, '2023-11-01'),
('SUB012', 'HID001', 'COV028', '2023-12-01', '2024-12-01', 'INDIVIDUAL', 'ACTIVE', 7000, 7000, '2023-12-01'),
('SUB013', 'HID001', 'COV030', '2024-01-01', '2025-01-01', 'INDIVIDUAL', 'ACTIVE', 5000, 5000, '2024-01-01'),
('SUB014', 'HID001', 'COV032', '2024-02-01', '2025-02-01', 'INDIVIDUAL', 'ACTIVE', 3000, 3000, '2024-02-01'),
('SUB015', 'HID001', 'COV034', '2024-03-01', '2025-03-01', 'INDIVIDUAL', 'ACTIVE', 10000, 10000, '2024-03-01'),
('SUB016', 'HID001', 'COV036', '2024-04-01', '2025-04-01', 'INDIVIDUAL', 'ACTIVE', 3000, 3000, '2024-04-01'),
('SUB017', 'HID001', 'COV038', '2024-05-01', '2025-05-01', 'INDIVIDUAL', 'ACTIVE', 15000, 15000, '2024-05-01'),
('SUB018', 'HID001', 'COV040', '2024-06-01', '2025-06-01', 'INDIVIDUAL', 'ACTIVE', 12000, 12000, '2024-06-01'),
('SUB019', 'HID001', 'COV042', '2024-07-01', '2025-07-01', 'INDIVIDUAL', 'ACTIVE', 10000, 10000, '2024-07-01'),
('SUB020', 'HID001', 'COV044', '2024-08-01', '2025-08-01', 'FAMILY', 'ACTIVE', 20000, 20000, '2024-08-01');

-- For H002 (20 plans)
INSERT INTO subscribe (subscribe_id, h_id, coverage_id, subscribe_date, expiry_date, type, status, total_premium, amount_paid, start_date)
VALUES
('SUB021', 'HID002', 'COV002', '2023-01-15', '2024-01-15', 'INDIVIDUAL', 'ACTIVE', 8000, 8000, '2023-01-15'),
('SUB022', 'HID002', 'COV005', '2023-02-15', '2024-02-15', 'FAMILY', 'ACTIVE', 22000, 22000, '2023-02-15'),
('SUB023', 'HID002', 'COV008', '2023-03-15', '2024-03-15', 'INDIVIDUAL', 'ACTIVE', 15000, 15000, '2023-03-15'),
('SUB024', 'HID002', 'COV011', '2023-04-15', '2024-04-15', 'INDIVIDUAL', 'ACTIVE', 4500, 4500, '2023-04-15'),
('SUB025', 'HID002', 'COV013', '2023-05-15', '2024-05-15', 'FAMILY', 'ACTIVE', 28000, 28000, '2023-05-15'),
('SUB026', 'HID002', 'COV015', '2023-06-15', '2024-06-15', 'INDIVIDUAL', 'ACTIVE', 20000, 20000, '2023-06-15'),
('SUB027', 'HID002', 'COV017', '2023-07-15', '2024-07-15', 'INDIVIDUAL', 'ACTIVE', 7000, 7000, '2023-07-15'),
('SUB028', 'HID002', 'COV019', '2023-08-15', '2024-08-15', 'FAMILY', 'ACTIVE', 16000, 16000, '2023-08-15'),
('SUB029', 'HID002', 'COV021', '2023-09-15', '2024-09-15', 'INDIVIDUAL', 'ACTIVE', 18000, 18000, '2023-09-15'),
('SUB030', 'HID002', 'COV023', '2023-10-15', '2024-10-15', 'INDIVIDUAL', 'ACTIVE', 18000, 18000, '2023-10-15'),
('SUB031', 'HID002', 'COV026', '2023-11-15', '2024-11-15', 'FAMILY', 'ACTIVE', 35000, 35000, '2023-11-15'),
('SUB032', 'HID002', 'COV029', '2023-12-15', '2024-12-15', 'INDIVIDUAL', 'ACTIVE', 12000, 12000, '2023-12-15'),
('SUB033', 'HID002', 'COV031', '2024-01-15', '2025-01-15', 'INDIVIDUAL', 'ACTIVE', 8000, 8000, '2024-01-15'),
('SUB034', 'HID002', 'COV033', '2024-02-15', '2025-02-15', 'INDIVIDUAL', 'ACTIVE', 4500, 4500, '2024-02-15'),
('SUB035', 'HID002', 'COV035', '2024-03-15', '2025-03-15', 'INDIVIDUAL', 'ACTIVE', 18000, 18000, '2024-03-15'),
('SUB036', 'HID002', 'COV037', '2024-04-15', '2025-04-15', 'INDIVIDUAL', 'ACTIVE', 5000, 5000, '2024-04-15'),
('SUB037', 'HID002', 'COV039', '2024-05-15', '2025-05-15', 'INDIVIDUAL', 'ACTIVE', 25000, 25000, '2024-05-15'),
('SUB038', 'HID002', 'COV041', '2024-06-15', '2025-06-15', 'INDIVIDUAL', 'ACTIVE', 20000, 20000, '2024-06-15'),
('SUB039', 'HID002', 'COV043', '2024-07-15', '2025-07-15', 'INDIVIDUAL', 'ACTIVE', 15000, 15000, '2024-07-15'),
('SUB040', 'HID002', 'COV045', '2024-08-15', '2025-08-15', 'FAMILY', 'ACTIVE', 30000, 30000, '2024-08-15');
INSERT INTO subscribe (subscribe_id, h_id, coverage_id, subscribe_date, expiry_date, type, status, total_premium, amount_paid, start_date)
VALUES
('SUB041', 'HID003', 'COV002', '2023-01-15', '2024-01-15', 'INDIVIDUAL', 'ACTIVE', 8000, 8000, '2023-01-15'),
('SUB042', 'HID003', 'COV005', '2023-02-15', '2024-02-15', 'INDIVIDUAL', 'ACTIVE', 22000, 22000, '2023-02-15'),
('SUB043', 'HID003', 'COV008', '2023-03-15', '2024-03-15', 'INDIVIDUAL', 'ACTIVE', 15000, 15000, '2023-03-15'),
('SUB044', 'HID003', 'COV011', '2023-04-15', '2024-04-15', 'INDIVIDUAL', 'ACTIVE', 4500, 4500, '2023-04-15'),
('SUB045', 'HID003', 'COV013', '2023-05-15', '2024-05-15', 'INDIVIDUAL', 'ACTIVE', 28000, 28000, '2023-05-15'),
('SUB046', 'HID003', 'COV015', '2023-06-15', '2024-06-15', 'INDIVIDUAL', 'ACTIVE', 20000, 20000, '2023-06-15'),
('SUB047', 'HID003', 'COV017', '2023-07-15', '2024-07-15', 'INDIVIDUAL', 'ACTIVE', 7000, 7000, '2023-07-15'),
('SUB048', 'HID003', 'COV019', '2023-08-15', '2024-08-15', 'INDIVIDUAL', 'ACTIVE', 16000, 16000, '2023-08-15'),
('SUB049', 'HID003', 'COV021', '2023-09-15', '2024-09-15', 'INDIVIDUAL', 'ACTIVE', 18000, 18000, '2023-09-15'),
('SUB050', 'HID003', 'COV023', '2023-10-15', '2024-10-15', 'INDIVIDUAL', 'ACTIVE', 18000, 18000, '2023-10-15'),
('SUB051', 'HID003', 'COV026', '2023-11-15', '2024-11-15', 'INDIVIDUAL', 'ACTIVE', 35000, 35000, '2023-11-15'),
('SUB052', 'HID003', 'COV029', '2023-12-15', '2024-12-15', 'INDIVIDUAL', 'ACTIVE', 12000, 12000, '2023-12-15'),
('SUB053', 'HID003', 'COV031', '2024-01-15', '2025-01-15', 'INDIVIDUAL', 'ACTIVE', 8000, 8000, '2024-01-15'),
('SUB054', 'HID003', 'COV033', '2024-02-15', '2025-02-15', 'INDIVIDUAL', 'ACTIVE', 4500, 4500, '2024-02-15'),
('SUB055', 'HID003', 'COV035', '2024-03-15', '2025-03-15', 'INDIVIDUAL', 'ACTIVE', 18000, 18000, '2024-03-15'),
('SUB056', 'HID003', 'COV037', '2024-04-15', '2025-04-15', 'INDIVIDUAL', 'ACTIVE', 5000, 5000, '2024-04-15'),
('SUB057', 'HID003', 'COV039', '2024-05-15', '2025-05-15', 'INDIVIDUAL', 'ACTIVE', 25000, 25000, '2024-05-15'),
('SUB058', 'HID003', 'COV041', '2024-06-15', '2025-06-15', 'INDIVIDUAL', 'ACTIVE', 20000, 20000, '2024-06-15'),
('SUB059', 'HID003', 'COV043', '2024-07-15', '2025-07-15', 'INDIVIDUAL', 'ACTIVE', 15000, 15000, '2024-07-15'),
('SUB060', 'HID003', 'COV045', '2024-08-15', '2025-08-15', 'INDIVIDUAL', 'ACTIVE', 30000, 30000, '2024-08-15');
-- INSERT INTO subscribed_members table
-- Family plans for H001
-- Family plans for H001
INSERT INTO subscribed_members (member_id, subscribe_id, h_id, full_name, age, gender, relation_with_proposer, aadhar_no) VALUES
-- SUB002 (Family plan)
('MEM001', 'SUB002', 'HID001', 'John Doe', 43, 'MALE', 'SELF', '769152153246'),
('MEM002', 'SUB002', 'HID006', 'Mary Doe', 40, 'FEMALE', 'SPOUSE', '127344634377'),
('MEM003', 'SUB002', 'HID007', 'Tom Doe', 18, 'MALE', 'CHILD', '180093187563'),
('MEM004', 'SUB002', 'HID008', 'Lisa Doe', 16, 'FEMALE', 'CHILD', '687082469699'),
('MEM005', 'SUB002', 'HID009', 'Robert Doe', 12, 'MALE', 'CHILD', '212108007118'),

-- SUB005 (Family plan)
('MEM006', 'SUB005', 'HID001', 'John Doe', 43, 'MALE', 'SELF', '769152153246'),
('MEM007', 'SUB005', 'HID006', 'Mary Doe', 40, 'FEMALE', 'SPOUSE', '127344634377'),
('MEM008', 'SUB005', 'HID007', 'Tom Doe', 18, 'MALE', 'CHILD', '180093187563'),
('MEM009', 'SUB005', 'HID008', 'Lisa Doe', 16, 'FEMALE', 'CHILD', '687082469699'),
('MEM010', 'SUB005', 'HID009', 'Robert Doe', 12, 'MALE', 'CHILD', '212108007118'),

-- SUB008 (Family plan)
('MEM011', 'SUB008', 'HID001', 'John Doe', 43, 'MALE', 'SELF', '769152153246'),
('MEM012', 'SUB008', 'HID006', 'Mary Doe', 40, 'FEMALE', 'SPOUSE', '127344634377'),
('MEM013', 'SUB008', 'HID007', 'Tom Doe', 18, 'MALE', 'CHILD', '180093187563'),
('MEM014', 'SUB008', 'HID008', 'Lisa Doe', 16, 'FEMALE', 'CHILD', '687082469699'),
('MEM015', 'SUB008', 'HID009', 'Robert Doe', 12, 'MALE', 'CHILD', '212108007118'),

-- SUB011 (Family plan)
('MEM016', 'SUB011', 'HID001', 'John Doe', 43, 'MALE', 'SELF', '769152153246'),
('MEM017', 'SUB011', 'HID006', 'Mary Doe', 40, 'FEMALE', 'SPOUSE', '127344634377'),
('MEM018', 'SUB011', 'HID007', 'Tom Doe', 18, 'MALE', 'CHILD', '180093187563'),
('MEM019', 'SUB011', 'HID008', 'Lisa Doe', 16, 'FEMALE', 'CHILD', '687082469699'),
('MEM020', 'SUB011', 'HID009', 'Robert Doe', 12, 'MALE', 'CHILD', '212108007118'),

-- SUB020 (Family plan)
('MEM021', 'SUB020', 'HID001', 'John Doe', 43, 'MALE', 'SELF', '769152153246'),
('MEM022', 'SUB020', 'HID006', 'Mary Doe', 40, 'FEMALE', 'SPOUSE', '127344634377'),
('MEM023', 'SUB020', 'HID007', 'Tom Doe', 18, 'MALE', 'CHILD', '180093187563'),
('MEM024', 'SUB020', 'HID008', 'Lisa Doe', 16, 'FEMALE', 'CHILD', '687082469699'),
('MEM025', 'SUB020', 'HID009', 'Robert Doe', 12, 'MALE', 'CHILD', '212108007118');

-- Family plans for H002
INSERT INTO subscribed_members (member_id, subscribe_id, h_id, full_name, age, gender, relation_with_proposer, aadhar_no) VALUES
-- SUB022 (Family plan)
('MEM026', 'SUB022', 'HID002', 'Jane Smith', 38, 'FEMALE', 'SELF', '235002354238'),
('MEM027', 'SUB022', 'HID013', 'Michael Smith', 42, 'MALE', 'SPOUSE', '257938721339'),
('MEM028', 'SUB022', 'HID014', 'Emily Smith', 15, 'FEMALE', 'CHILD', '613943723840'),
('MEM029', 'SUB022', 'HID015', 'Daniel Smith', 10, 'MALE', 'CHILD', '258080496934'),

-- SUB025 (Family plan)
('MEM030', 'SUB025', 'HID002', 'Jane Smith', 38, 'FEMALE', 'SELF', '235002354238'),
('MEM031', 'SUB025', 'HID013', 'Michael Smith', 42, 'MALE', 'SPOUSE', '257938721339'),
('MEM032', 'SUB025', 'HID014', 'Emily Smith', 15, 'FEMALE', 'CHILD', '613943723840'),
('MEM033', 'SUB025', 'HID015', 'Daniel Smith', 10, 'MALE', 'CHILD', '258080496934'),
('MEM034', 'SUB025', 'HID019', 'Sarah Smith', 70, 'FEMALE', 'PARENT', '119711051617'),

-- SUB028 (Family plan)
('MEM035', 'SUB028', 'HID002', 'Jane Smith', 38, 'FEMALE', 'SELF', '235002354238'),
('MEM036', 'SUB028', 'HID016', 'Michael Smith', 42, 'MALE', 'SPOUSE', '239934660921'),
('MEM037', 'SUB028', 'HID017', 'Emily Smith', 15, 'FEMALE', 'CHILD', '709746043759'),
('MEM038', 'SUB028', 'HID018', 'Daniel Smith', 10, 'MALE', 'CHILD', '692302598211'),

-- SUB031 (Family plan)
('MEM039', 'SUB031', 'HID002', 'Jane Smith', 38, 'FEMALE', 'SELF', '235002354238'),
('MEM040', 'SUB031', 'HID013', 'Michael Smith', 42, 'MALE', 'SPOUSE', '257938721339'),
('MEM041', 'SUB031', 'HID014', 'Emily Smith', 15, 'FEMALE', 'CHILD', '613943723840'),
('MEM042', 'SUB031', 'HID015', 'Daniel Smith', 10, 'MALE', 'CHILD', '258080496934'),
('MEM043', 'SUB031', 'HID019', 'Sarah Smith', 70, 'FEMALE', 'PARENT', '119711051617'),

-- SUB040 (Family plan)
('MEM044', 'SUB040', 'HID002', 'Jane Smith', 38, 'FEMALE', 'SELF', '235002354238'),
('MEM045', 'SUB040', 'HID016', 'Michael Smith', 42, 'MALE', 'SPOUSE', '239934660921'),
('MEM046', 'SUB040', 'HID017', 'Emily Smith', 15, 'FEMALE', 'CHILD', '709746043759'),
('MEM047', 'SUB040', 'HID018', 'Daniel Smith', 10, 'MALE', 'CHILD', '692302598211'),
('MEM048', 'SUB040', 'HID019', 'Sarah Smith', 70, 'FEMALE', 'PARENT', '119711051617');

-- Insert into Doctor_availability
-- Updated Doctor_availability Inserts with Future Dates

INSERT INTO Doctor_availability (availability_id, doctor_id, available_date, start_time, end_time, slot_type, total_slots, is_recurring, notes, available_status)
VALUES
('AVAIL001', 'DOC001', '2025-08-10', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Standard cardiology consultation slots', 'ACTIVE'),
('AVAIL002', 'DOC002', '2025-08-11', '13:00:00', '16:00:00', 'STANDARD', 6, TRUE, 'Pediatric check-up appointments', 'ACTIVE'),
('AVAIL003', 'DOC003', '2025-08-12', '10:00:00', '14:00:00', 'STANDARD', 8, TRUE, 'Orthopedic surgery consultations', 'ACTIVE'),
('AVAIL004', 'DOC004', '2025-08-13', '08:00:00', '11:00:00', 'STANDARD', 6, TRUE, 'OBGYN prenatal checkups', 'ACTIVE'),
('AVAIL005', 'DOC005', '2025-08-14', '09:30:00', '12:30:00', 'STANDARD', 6, TRUE, 'Neurology evaluations', 'ACTIVE'),
('AVAIL006', 'DOC006', '2025-08-15', '14:00:00', '17:00:00', 'STANDARD', 6, TRUE, 'Dermatology skin checks', 'ACTIVE'),
('AVAIL007', 'DOC007', '2025-08-16', '08:00:00', '12:00:00', 'STANDARD', 8, TRUE, 'Cardiology follow-ups', 'ACTIVE'),
('AVAIL008', 'DOC008', '2025-08-17', '13:00:00', '16:00:00', 'STANDARD', 6, TRUE, 'Pediatric vaccinations', 'ACTIVE'),
('AVAIL009', 'DOC009', '2025-08-18', '09:00:00', '13:00:00', 'STANDARD', 8, TRUE, 'Surgical consultations', 'ACTIVE'),
('AVAIL010', 'DOC010', '2025-08-19', '14:00:00', '17:00:00', 'STANDARD', 6, TRUE, 'Psychiatry sessions', 'ACTIVE'),
('AVAIL011', 'DOC011', '2025-08-20', '10:00:00', '14:00:00', 'STANDARD', 8, TRUE, 'Oncology treatments', 'ACTIVE'),
('AVAIL012', 'DOC012', '2025-08-21', '08:00:00', '11:00:00', 'STANDARD', 6, TRUE, 'Endocrinology evaluations', 'ACTIVE'),
('AVAIL013', 'DOC013', '2025-08-22', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Gastroenterology consults', 'ACTIVE'),
('AVAIL014', 'DOC014', '2025-08-23', '13:00:00', '16:00:00', 'STANDARD', 6, TRUE, 'Rheumatology appointments', 'ACTIVE'),
('AVAIL015', 'DOC015', '2025-08-24', '10:00:00', '14:00:00', 'STANDARD', 8, TRUE, 'Pulmonology checkups', 'ACTIVE'),
('AVAIL016', 'DOC016', '2025-08-25', '08:00:00', '11:00:00', 'STANDARD', 6, TRUE, 'Nephrology evaluations', 'ACTIVE'),
('AVAIL017', 'DOC017', '2025-08-26', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Urology consultations', 'ACTIVE'),
('AVAIL018', 'DOC018', '2025-08-27', '13:00:00', '16:00:00', 'STANDARD', 6, TRUE, 'Hematology treatments', 'ACTIVE'),
('AVAIL019', 'DOC019', '2025-08-28', '10:00:00', '14:00:00', 'STANDARD', 8, TRUE, 'Allergy testing', 'ACTIVE'),
('AVAIL020', 'DOC020', '2025-08-29', '08:00:00', '11:00:00', 'STANDARD', 6, TRUE, 'Infectious disease consults', 'ACTIVE'),
('AVAIL021', 'DOC021', '2025-08-30', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Cardiology stress tests', 'ACTIVE'),
('AVAIL022', 'DOC022', '2025-08-31', '13:00:00', '16:00:00', 'STANDARD', 6, TRUE, 'Pediatric wellness checks', 'ACTIVE'),
('AVAIL023', 'DOC023', '2025-09-01', '10:00:00', '14:00:00', 'STANDARD', 8, TRUE, 'Neurology follow-ups', 'ACTIVE'),
('AVAIL024', 'DOC024', '2025-09-02', '08:00:00', '11:00:00', 'STANDARD', 6, TRUE, 'Dermatology procedures', 'ACTIVE'),
('AVAIL025', 'DOC025', '2025-09-03', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Orthopedic post-op checks', 'ACTIVE'),
('AVAIL026', 'DOC026', '2025-09-04', '08:00:00', '16:00:00', 'ADHOC', 16, FALSE, 'Emergency coverage shift', 'ACTIVE'),
('AVAIL027', 'DOC027', '2025-09-05', '09:00:00', '17:00:00', 'ADHOC', 16, FALSE, 'Radiology reading session', 'ACTIVE'),
('AVAIL028', 'DOC028', '2025-09-06', '08:00:00', '12:00:00', 'ADHOC', 8, FALSE, 'Pathology lab coverage', 'ACTIVE'),
('AVAIL029', 'DOC029', '2025-09-07', '13:00:00', '17:00:00', 'ADHOC', 8, FALSE, 'Anesthesia coverage', 'ACTIVE'),
('AVAIL030', 'DOC030', '2025-09-08', '08:00:00', '12:00:00', 'ADHOC', 8, FALSE, 'Family medicine walk-ins', 'ACTIVE'),
('AVAIL031', 'DOC031', '2025-09-09', '18:00:00', '22:00:00', 'ADHOC', 8, FALSE, 'Emergency night shift', 'ACTIVE'),
('AVAIL032', 'DOC032', '2025-09-10', '09:00:00', '13:00:00', 'ADHOC', 8, FALSE, 'Radiology special session', 'ACTIVE'),
('AVAIL033', 'DOC033', '2025-09-11', '14:00:00', '18:00:00', 'ADHOC', 8, FALSE, 'Pathology lab special hours', 'ACTIVE'),

('AVAIL034', 'DOC001', '2025-09-12', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Follow-up cardiology sessions', 'ACTIVE'),
('AVAIL035', 'DOC001', '2025-09-13', '14:00:00', '17:00:00', 'STANDARD', 6, TRUE, 'Late-day cardiology slots', 'ACTIVE'),
('AVAIL036', 'DOC002', '2025-09-12', '10:00:00', '13:00:00', 'STANDARD', 6, TRUE, 'Pediatric observation appointments', 'ACTIVE'),
('AVAIL037', 'DOC002', '2025-09-13', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Morning pediatric consultations', 'ACTIVE'),
('AVAIL038', 'DOC003', '2025-09-12', '08:00:00', '12:00:00', 'STANDARD', 8, TRUE, 'Pre-surgery orthopedic assessments', 'ACTIVE'),
('AVAIL039', 'DOC003', '2025-09-13', '13:00:00', '16:00:00', 'STANDARD', 6, TRUE, 'Post-surgery consultations', 'ACTIVE'),
('AVAIL040', 'DOC004', '2025-09-12', '09:00:00', '11:00:00', 'STANDARD', 4, TRUE, 'OBGYN test result reviews', 'ACTIVE'),
('AVAIL041', 'DOC004', '2025-09-13', '15:00:00', '18:00:00', 'STANDARD', 6, TRUE, 'Prenatal counseling', 'ACTIVE'),
('AVAIL042', 'DOC005', '2025-09-12', '10:00:00', '13:00:00', 'STANDARD', 6, TRUE, 'Neuro evaluation batch-2', 'ACTIVE'),
('AVAIL043', 'DOC005', '2025-09-13', '14:00:00', '17:00:00', 'STANDARD', 6, TRUE, 'Neuro test result discussion', 'ACTIVE'),
('AVAIL044', 'DOC006', '2025-09-12', '08:00:00', '11:00:00', 'STANDARD', 6, TRUE, 'Skin allergy consults', 'ACTIVE'),
('AVAIL045', 'DOC006', '2025-09-13', '13:00:00', '16:00:00', 'STANDARD', 6, TRUE, 'Cosmetic dermatology review', 'ACTIVE'),
('AVAIL046', 'DOC007', '2025-09-12', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Cardiac stress test follow-up', 'ACTIVE'),
('AVAIL047', 'DOC007', '2025-09-13', '13:00:00', '16:00:00', 'STANDARD', 6, TRUE, 'Post-ECG evaluations', 'ACTIVE'),
('AVAIL048', 'DOC008', '2025-09-12', '10:00:00', '13:00:00', 'STANDARD', 6, TRUE, 'General child checkups', 'ACTIVE'),
('AVAIL049', 'DOC008', '2025-09-13', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Vaccination day appointments', 'ACTIVE'),
('AVAIL050', 'DOC009', '2025-09-12', '11:00:00', '14:00:00', 'STANDARD', 6, TRUE, 'Surgical follow-up planning', 'ACTIVE'),
('AVAIL051', 'DOC009', '2025-09-13', '08:00:00', '11:00:00', 'STANDARD', 6, TRUE, 'Pre-op meetings', 'ACTIVE'),
('AVAIL052', 'DOC010', '2025-09-12', '09:00:00', '13:00:00', 'STANDARD', 8, TRUE, 'Psychological assessments', 'ACTIVE'),
('AVAIL053', 'DOC010', '2025-09-13', '14:00:00', '18:00:00', 'STANDARD', 8, TRUE, 'Therapy sessions', 'ACTIVE'),
('AVAIL054', 'DOC011', '2025-09-12', '08:00:00', '12:00:00', 'STANDARD', 8, TRUE, 'Oncology progress review', 'ACTIVE'),
('AVAIL055', 'DOC011', '2025-09-13', '13:00:00', '17:00:00', 'STANDARD', 8, TRUE, 'Radiation consultation', 'ACTIVE'),
('AVAIL056', 'DOC012', '2025-09-12', '09:00:00', '11:00:00', 'STANDARD', 4, TRUE, 'Endocrine test reviews', 'ACTIVE'),
('AVAIL057', 'DOC012', '2025-09-13', '12:00:00', '15:00:00', 'STANDARD', 6, TRUE, 'Hormonal therapy review', 'ACTIVE'),
('AVAIL058', 'DOC013', '2025-09-12', '10:00:00', '14:00:00', 'STANDARD', 8, TRUE, 'Stomach consultation camp', 'ACTIVE'),
('AVAIL059', 'DOC013', '2025-09-13', '08:00:00', '11:00:00', 'STANDARD', 6, TRUE, 'Digestive issue follow-ups', 'ACTIVE'),
('AVAIL060', 'DOC014', '2025-09-12', '09:00:00', '12:00:00', 'STANDARD', 6, TRUE, 'Joint pain evaluations', 'ACTIVE'),
('AVAIL061', 'DOC014', '2025-09-13', '13:00:00', '16:00:00', 'STANDARD', 6, TRUE, 'Autoimmune follow-up', 'ACTIVE'),
('AVAIL062', 'DOC015', '2025-09-12', '08:00:00', '12:00:00', 'STANDARD', 8, TRUE, 'Pulmonary test consult', 'ACTIVE'),
('AVAIL063', 'DOC015', '2025-09-13', '14:00:00', '18:00:00', 'STANDARD', 8, TRUE, 'Oxygen therapy consult', 'ACTIVE'),
('AVAIL064', 'DOC016', '2025-09-12', '09:00:00', '13:00:00', 'STANDARD', 8, TRUE, 'Kidney function reviews', 'ACTIVE'),
('AVAIL065', 'DOC016', '2025-09-13', '08:00:00', '11:00:00', 'STANDARD', 6, TRUE, 'Post-treatment nephrology', 'ACTIVE'),
('AVAIL066', 'DOC017', '2025-09-12', '10:00:00', '14:00:00', 'STANDARD', 8, TRUE, 'Urology diagnostics', 'ACTIVE');


-- Insert into Appointment with start/end for all statuses
INSERT INTO appointment (
    appointment_id, doctor_id, h_id, availability_id, provider_id,
    requested_at, booked_at, cancelled_at, completed_at,
    status, slot_no, start, end, notes
) VALUES

-- PENDING
('APPT001', 'DOC001', 'HID001', 'AVAIL001', 'PROV001', '2025-07-20 10:00:00', NULL, NULL, NULL, 'PENDING', 1, '2025-07-22 09:00:00', '2025-07-22 09:15:00', 'Requested for consultation'),
('APPT002', 'DOC002', 'HID002', 'AVAIL002', 'PROV001', '2025-07-20 11:00:00', NULL, NULL, NULL, 'PENDING', 2, '2025-07-22 09:15:00', '2025-07-22 09:30:00', 'Follow-up required'),
('APPT003', 'DOC003', 'HID003', 'AVAIL003', 'PROV001', '2025-07-20 12:00:00', NULL, NULL, NULL, 'PENDING', 3, '2025-07-22 09:30:00', '2025-07-22 09:45:00', 'Initial assessment'),
('APPT004', 'DOC004', 'HID004', 'AVAIL004', 'PROV001', '2025-07-20 13:00:00', NULL, NULL, NULL, 'PENDING', 1, '2025-07-22 09:45:00', '2025-07-22 10:00:00', 'Routine check-up'),
('APPT005', 'DOC005', 'HID005', 'AVAIL005', 'PROV001', '2025-07-20 14:00:00', NULL, NULL, NULL, 'PENDING', 2, '2025-07-22 10:00:00', '2025-07-22 10:15:00', 'Urgent care needed'),
('APPT006', 'DOC006', 'HID006', 'AVAIL006', 'PROV001', '2025-07-20 15:00:00', NULL, NULL, NULL, 'PENDING', 3, '2025-07-22 10:15:00', '2025-07-22 10:30:00', 'Discuss test results'),
('APPT007', 'DOC007', 'HID007', 'AVAIL007', 'PROV001', '2025-07-20 16:00:00', NULL, NULL, NULL, 'PENDING', 1, '2025-07-22 10:30:00', '2025-07-22 10:45:00', 'Requested by patient'),
('APPT008', 'DOC008', 'HID008', 'AVAIL008', 'PROV001', '2025-07-20 17:00:00', NULL, NULL, NULL, 'PENDING', 2, '2025-07-22 10:45:00', '2025-07-22 11:00:00', 'New patient registration'),
('APPT009', 'DOC009', 'HID009', 'AVAIL009', 'PROV001', '2025-07-20 18:00:00', NULL, NULL, NULL, 'PENDING', 3, '2025-07-22 11:00:00', '2025-07-22 11:15:00', 'Patient follow-up'),

-- CANCELLED
('APPT010', 'DOC010', 'HID010', 'AVAIL010', 'PROV001', '2025-07-19 10:00:00', NULL, '2025-07-19 18:00:00', NULL, 'CANCELLED', 1, '2025-07-21 09:00:00', '2025-07-21 09:15:00', 'Doctor unavailable'),
('APPT011', 'DOC011', 'HID011', 'AVAIL011', 'PROV001', '2025-07-19 11:00:00', NULL, '2025-07-19 18:00:00', NULL, 'CANCELLED', 2, '2025-07-21 09:15:00', '2025-07-21 09:30:00', 'Cancelled by patient'),
('APPT012', 'DOC012', 'HID012', 'AVAIL012', 'PROV001', '2025-07-19 12:00:00', NULL, '2025-07-19 18:00:00', NULL, 'CANCELLED', 3, '2025-07-21 09:30:00', '2025-07-21 09:45:00', 'Scheduling conflict'),
('APPT013', 'DOC013', 'HID013', 'AVAIL013', 'PROV001', '2025-07-19 13:00:00', NULL, '2025-07-19 18:00:00', NULL, 'CANCELLED', 1, '2025-07-21 09:45:00', '2025-07-21 10:00:00', 'Patient unwell'),
('APPT014', 'DOC014', 'HID014', 'AVAIL014', 'PROV001', '2025-07-19 14:00:00', NULL, '2025-07-19 18:00:00', NULL, 'CANCELLED', 2, '2025-07-21 10:00:00', '2025-07-21 10:15:00', 'Emergency reschedule'),
('APPT015', 'DOC015', 'HID015', 'AVAIL015', 'PROV001', '2025-07-19 15:00:00', NULL, '2025-07-19 18:00:00', NULL, 'CANCELLED', 3, '2025-07-21 10:15:00', '2025-07-21 10:30:00', 'Changed mind'),
('APPT016', 'DOC016', 'HID016', 'AVAIL016', 'PROV001', '2025-07-19 16:00:00', NULL, '2025-07-19 18:00:00', NULL, 'CANCELLED', 1, '2025-07-21 10:30:00', '2025-07-21 10:45:00', 'Cancelled online'),
('APPT017', 'DOC017', 'HID017', 'AVAIL017', 'PROV001', '2025-07-19 17:00:00', NULL, '2025-07-19 18:00:00', NULL, 'CANCELLED', 2, '2025-07-21 10:45:00', '2025-07-21 11:00:00', 'Clinic closed'),
('APPT018', 'DOC018', 'HID018', 'AVAIL018', 'PROV001', '2025-07-19 18:00:00', NULL, '2025-07-19 18:00:00', NULL, 'CANCELLED', 3, '2025-07-21 11:00:00', '2025-07-21 11:15:00', 'Appointment expired'),

-- BOOKED
('APPT019', 'DOC019', 'HID019', 'AVAIL019', 'PROV001', '2025-07-18 10:00:00', '2025-07-18 12:00:00', NULL, NULL, 'BOOKED', 1, '2025-07-21 09:00:00', '2025-07-21 09:15:00', 'Confirmed by receptionist'),
('APPT020', 'DOC020', 'HID020', 'AVAIL020', 'PROV001', '2025-07-18 11:00:00', '2025-07-18 13:00:00', NULL, NULL, 'BOOKED', 2, '2025-07-21 09:15:00', '2025-07-21 09:30:00', 'Reminder sent'),
('APPT021', 'DOC021', 'HID021', 'AVAIL021', 'PROV001', '2025-07-18 12:00:00', '2025-07-18 14:00:00', NULL, NULL, 'BOOKED', 3, '2025-07-21 09:30:00', '2025-07-21 09:45:00', 'Urgent consultation'),
('APPT022', 'DOC022', 'HID022', 'AVAIL022', 'PROV001', '2025-07-18 13:00:00', '2025-07-18 15:00:00', NULL, NULL, 'BOOKED', 1, '2025-07-21 09:45:00', '2025-07-21 10:00:00', 'Vaccination schedule'),
('APPT023', 'DOC023', 'HID023', 'AVAIL023', 'PROV001', '2025-07-18 14:00:00', '2025-07-18 16:00:00', NULL, NULL, 'BOOKED', 2, '2025-07-21 10:00:00', '2025-07-21 10:15:00', 'Blood pressure check'),
('APPT024', 'DOC024', 'HID024', 'AVAIL024', 'PROV001', '2025-07-18 15:00:00', '2025-07-18 17:00:00', NULL, NULL, 'BOOKED', 3, '2025-07-21 10:15:00', '2025-07-21 10:30:00', 'Scheduled by provider'),
('APPT025', 'DOC025', 'HID025', 'AVAIL025', 'PROV001', '2025-07-18 16:00:00', '2025-07-18 18:00:00', NULL, NULL, 'BOOKED', 1, '2025-07-21 10:30:00', '2025-07-21 10:45:00', 'Regular screening'),
('APPT026', 'DOC026', 'HID026', 'AVAIL026', 'PROV001', '2025-07-18 17:00:00', '2025-07-18 19:00:00', NULL, NULL, 'BOOKED', 2, '2025-07-21 10:45:00', '2025-07-21 11:00:00', 'Routine booking'),
('APPT027', 'DOC027', 'HID027', 'AVAIL027', 'PROV001', '2025-07-18 18:00:00', '2025-07-18 20:00:00', NULL, NULL, 'BOOKED', 3, '2025-07-21 11:00:00', '2025-07-21 11:15:00', 'Approved by admin'),

-- COMPLETED
('APPT028', 'DOC028', 'HID028', 'AVAIL028', 'PROV001', '2025-07-17 10:00:00', '2025-07-17 12:00:00', NULL, '2025-07-21 11:20:00', 'COMPLETED', 1, '2025-07-21 09:00:00', '2025-07-21 09:15:00', 'Consultation done'),
('APPT029', 'DOC029', 'HID029', 'AVAIL029', 'PROV001', '2025-07-17 11:00:00', '2025-07-17 13:00:00', NULL, '2025-07-21 11:25:00', 'COMPLETED', 2, '2025-07-21 09:15:00', '2025-07-21 09:30:00', 'Review finished'),
('APPT030', 'DOC030', 'HID030', 'AVAIL030', 'PROV001', '2025-07-17 12:00:00', '2025-07-17 14:00:00', NULL, '2025-07-21 11:30:00', 'COMPLETED', 3, '2025-07-21 09:30:00', '2025-07-21 09:45:00', 'Treatment completed'),
('APPT031', 'DOC031', 'HID031', 'AVAIL031', 'PROV001', '2025-07-17 13:00:00', '2025-07-17 15:00:00', NULL, '2025-07-21 11:35:00', 'COMPLETED', 1, '2025-07-21 09:45:00', '2025-07-21 10:00:00', 'Visit ended'),
('APPT032', 'DOC032', 'HID032', 'AVAIL032', 'PROV001', '2025-07-17 14:00:00', '2025-07-17 16:00:00', NULL, '2025-07-21 11:40:00', 'COMPLETED', 2, '2025-07-21 10:00:00', '2025-07-21 10:15:00', 'Check-up done'),
('APPT033', 'DOC033', 'HID033', 'AVAIL033', 'PROV001', '2025-07-17 15:00:00', '2025-07-17 17:00:00', NULL, '2025-07-21 11:45:00', 'COMPLETED', 3, '2025-07-21 10:15:00', '2025-07-21 10:30:00', 'Test results given'),

-- Additional PENDING appointments for DOC001
('APPT034', 'DOC001', 'HID002', 'AVAIL001', 'PROV001', '2025-07-21 09:00:00', NULL, NULL, NULL, 'PENDING', 4, '2025-07-23 09:00:00', '2025-07-23 09:15:00', 'Cardiology consultation request'),
('APPT035', 'DOC001', 'HID005', 'AVAIL001', 'PROV001', '2025-07-21 10:00:00', NULL, NULL, NULL, 'PENDING', 5, '2025-07-23 09:15:00', '2025-07-23 09:30:00', 'Heart palpitations evaluation'),
('APPT036', 'DOC001', 'HID008', 'AVAIL001', 'PROV001', '2025-07-21 11:00:00', NULL, NULL, NULL, 'PENDING', 6, '2025-07-23 09:30:00', '2025-07-23 09:45:00', 'Post-surgical cardiac follow-up'),
('APPT037', 'DOC001', 'HID012', 'AVAIL001', 'PROV001', '2025-07-21 12:00:00', NULL, NULL, NULL, 'PENDING', 7, '2025-07-23 09:45:00', '2025-07-23 10:00:00', 'High blood pressure management'),
('APPT038', 'DOC001', 'HID015', 'AVAIL001', 'PROV001', '2025-07-21 13:00:00', NULL, NULL, NULL, 'PENDING', 8, '2025-07-23 10:00:00', '2025-07-23 10:15:00', 'ECG results review');

-- Insert into medical_procedure
INSERT INTO medical_procedure (
  procedure_id, appointment_id, h_id, provider_id, doctor_id,
  scheduled_date, procedure_date, from_date, to_date,
  diagnosis, recommendations, procedure_type, procedure_status, created_at
) VALUES
-- SINGLE_DAY procedures
('PROC001', 'APPT001', 'HID001', 'PROV001', 'DOC001', '2025-06-01', '2025-06-01', NULL, NULL, 'Fever', 'Take rest and fluids.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC002', 'APPT002', 'HID002', 'PROV001', 'DOC002', '2025-06-02', '2025-06-02', NULL, NULL, 'Cold', 'Antihistamines prescribed.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC003', 'APPT003', 'HID003', 'PROV001', 'DOC003', '2025-06-03', '2025-06-03', NULL, NULL, 'Injury', 'Apply ice and bandage.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC004', 'APPT004', 'HID004', 'PROV001', 'DOC004', '2025-06-04', '2025-06-04', NULL, NULL, 'Cough', 'Avoid cold drinks.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC005', 'APPT005', 'HID005', 'PROV001', 'DOC005', '2025-06-05', '2025-06-05', NULL, NULL, 'Stomach Ache', 'Antacids recommended.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC006', 'APPT006', 'HID006', 'PROV001', 'DOC006', '2025-06-06', '2025-06-06', NULL, NULL, 'Toothache', 'Referred to dentist.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC007', 'APPT007', 'HID007', 'PROV001', 'DOC007', '2025-06-07', '2025-06-07', NULL, NULL, 'Back Pain', 'Prescribed pain relief.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC008', 'APPT008', 'HID008', 'PROV001', 'DOC008', '2025-06-08', '2025-06-08', NULL, NULL, 'Headache', 'Sleep and hydration.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC009', 'APPT009', 'HID009', 'PROV001', 'DOC009', '2025-06-09', '2025-06-09', NULL, NULL, 'Fever', 'Paracetamol prescribed.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC010', 'APPT010', 'HID010', 'PROV001', 'DOC010', '2025-06-10', '2025-06-10', NULL, NULL, 'Cold', 'Vitamin C supplements.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC011', 'APPT011', 'HID011', 'PROV001', 'DOC011', '2025-06-11', '2025-06-11', NULL, NULL, 'Injury', 'Rest and compression.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC012', 'APPT012', 'HID012', 'PROV001', 'DOC012', '2025-06-12', '2025-06-12', NULL, NULL, 'Cough', 'Steam inhalation advised.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC013', 'APPT013', 'HID013', 'PROV001', 'DOC013', '2025-06-13', '2025-06-13', NULL, NULL, 'Fever', 'Monitor temperature.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC014', 'APPT014', 'HID014', 'PROV001', 'DOC014', '2025-06-14', '2025-06-14', NULL, NULL, 'Headache', 'Avoid screens.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC015', 'APPT015', 'HID015', 'PROV001', 'DOC015', '2025-06-15', '2025-06-15', NULL, NULL, 'Toothache', 'Painkillers advised.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC016', 'APPT016', 'HID016', 'PROV001', 'DOC016', '2025-06-16', '2025-06-16', NULL, NULL, 'Cough', 'Honey and ginger.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC017', 'APPT017', 'HID017', 'PROV001', 'DOC017', '2025-06-17', '2025-06-17', NULL, NULL, 'Back Pain', 'Massage recommended.', 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),

-- LONG_TERM procedures
('PROC018', 'APPT018', 'HID018', 'PROV001', 'DOC018', '2025-06-18', NULL, '2025-06-18 09:00:00', '2025-07-18 09:00:00', 'Diabetes', 'Start insulin therapy.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC019', 'APPT019', 'HID019', 'PROV001', 'DOC019', '2025-06-19', NULL, '2025-06-19 10:00:00', '2025-08-19 10:00:00', 'Hypertension', 'Regular BP monitoring.', 'LONG_TERM', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC020', 'APPT020', 'HID020', 'PROV001', 'DOC020', '2025-06-20', NULL, '2025-06-20 08:00:00', '2025-07-20 08:00:00', 'Arthritis', 'Daily physiotherapy.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC021', 'APPT021', 'HID021', 'PROV001', 'DOC021', '2025-06-21', NULL, '2025-06-21 09:00:00', '2025-08-01 09:00:00', 'PCOD', 'Monthly monitoring.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC022', 'APPT022', 'HID022', 'PROV001', 'DOC022', '2025-06-22', NULL, '2025-06-22 10:00:00', '2025-08-22 10:00:00', 'Heart Disease', 'Lifestyle changes recommended.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC023', 'APPT023', 'HID023', 'PROV001', 'DOC023', '2025-06-23', NULL, '2025-06-23 09:30:00', '2025-09-23 09:30:00', 'Thyroid', 'Thyroxine dosage monitored.', 'LONG_TERM', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC024', 'APPT024', 'HID024', 'PROV001', 'DOC024', '2025-06-24', NULL, '2025-06-24 08:45:00', '2025-07-24 08:45:00', 'COPD', 'Pulmonary rehab started.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC025', 'APPT025', 'HID025', 'PROV001', 'DOC025', '2025-06-25', NULL, '2025-06-25 11:00:00', '2025-08-25 11:00:00', 'Anemia', 'Iron supplements given.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC026', 'APPT026', 'HID026', 'PROV001', 'DOC026', '2025-06-26', NULL, '2025-06-26 07:30:00', '2025-07-26 07:30:00', 'Kidney Disorder', 'Dialysis arranged.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC027', 'APPT027', 'HID027', 'PROV001', 'DOC027', '2025-06-27', NULL, '2025-06-27 09:30:00', '2025-08-27 09:30:00', 'Obesity', 'Nutritional therapy ongoing.', 'LONG_TERM', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC028', 'APPT028', 'HID028', 'PROV001', 'DOC028', '2025-06-28', NULL, '2025-06-28 09:00:00', '2025-07-28 09:00:00', 'Sleep Disorder', 'Sleep study and treatment.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC029', 'APPT029', 'HID029', 'PROV001', 'DOC029', '2025-06-29', NULL, '2025-06-29 10:00:00', '2025-07-29 10:00:00', 'TB', '6-month medication plan.', 'LONG_TERM', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC030', 'APPT030', 'HID030', 'PROV001', 'DOC030', '2025-06-30', NULL, '2025-06-30 09:00:00', '2025-08-30 09:00:00', 'Cancer', 'Chemo initiated.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC031', 'APPT031', 'HID031', 'PROV001', 'DOC031', '2025-07-01', NULL, '2025-07-01 10:00:00', '2025-09-01 10:00:00', 'Anxiety', 'Counseling sessions ongoing.', 'LONG_TERM', 'COMPLETED', CURRENT_TIMESTAMP),
('PROC032', 'APPT032', 'HID032', 'PROV001', 'DOC032', '2025-07-02', NULL, '2025-07-02 08:00:00', '2025-08-02 08:00:00', 'Depression', 'SSRIs prescribed.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),
('PROC033', 'APPT033', 'HID033', 'PROV001', 'DOC033', '2025-07-03', NULL, '2025-07-03 09:00:00', '2025-08-03 09:00:00', 'Asthma', 'Inhalers and spirometry.', 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP);

-- Add 5 new medical procedures with varied types and statuses
INSERT INTO medical_procedure (
    procedure_id, appointment_id, h_id, provider_id, doctor_id,
    scheduled_date, procedure_date, from_date, to_date,
    diagnosis, recommendations, procedure_type, procedure_status, created_at
) VALUES
-- New single-day procedure (completed)
('PROC034', 'APPT019', 'HID019', 'PROV001', 'DOC001', 
 '2025-07-05', '2025-07-05', NULL, NULL, 
 'Annual physical exam', 'Maintain healthy diet and exercise routine', 
 'SINGLE_DAY', 'COMPLETED', CURRENT_TIMESTAMP),

-- New long-term procedure (in progress)
('PROC035', 'APPT020', 'HID020', 'PROV001', 'DOC001', 
 '2025-07-06', NULL, '2025-07-06 09:00:00', '2025-09-06 09:00:00', 
 'Type 2 Diabetes Management', 'Monthly checkups and blood sugar monitoring', 
 'LONG_TERM', 'IN_PROGRESS', CURRENT_TIMESTAMP),

-- New single-day procedure (scheduled)
('PROC036', 'APPT021', 'HID021', 'PROV001', 'DOC001', 
 '2025-07-10', '2025-07-10', NULL, NULL, 
 'Skin lesion removal', 'Keep area clean and dry after procedure', 
 'SINGLE_DAY', 'IN_PROGRESS', CURRENT_TIMESTAMP),

-- New long-term procedure (scheduled)
('PROC037', 'APPT022', 'HID022', 'PROV001', 'DOC001', 
 '2025-07-15', NULL, '2025-07-15 10:00:00', '2025-10-15 10:00:00', 
 'Physical Therapy for Knee Injury', 'Twice weekly sessions for 3 months', 
 'LONG_TERM', 'COMPLETED', CURRENT_TIMESTAMP),

-- New single-day procedure (cancelled)
('PROC038', 'APPT023', 'HID023', 'PROV001', 'DOC001', 
 '2025-07-20', '2025-07-20', NULL, NULL, 
 'Vaccination booster', 'Patient rescheduled for next month', 
 'SINGLE_DAY', 'IN_PROGRESS', CURRENT_TIMESTAMP);
 
-- Insert prescriptions
INSERT INTO prescription (prescription_id, procedure_id, h_id, provider_id, doctor_id, written_on, start_date, end_date,prescribed_by)
VALUES
('PRESC001', 'PROC001', 'HID001', 'PROV001', 'DOC001', '2023-10-15 10:30:00', '2023-10-15', '2023-12-15','DOC002'),
('PRESC002', 'PROC002', 'HID002', 'PROV001', 'DOC001', '2023-10-15 11:00:00', '2023-10-15', '2024-01-15','DOC002'),
('PRESC003', 'PROC003', 'HID003', 'PROV001', 'DOC001', '2023-10-15 11:30:00', '2023-10-15', '2023-12-15','DOC002'),
('PRESC004', 'PROC004', 'HID004', 'PROV001', 'DOC001', '2023-10-15 12:00:00', '2023-10-15', '2023-11-15','DOC002'),
('PRESC005', 'PROC005', 'HID005', 'PROV001', 'DOC001', '2023-10-15 12:30:00', '2023-10-15', '2024-01-15','DOC002'),
('PRESC006', 'PROC006', 'HID006', 'PROV001', 'DOC001', '2023-10-15 13:00:00', '2023-10-15', '2023-12-15','DOC002'),
('PRESC007', 'PROC007', 'HID007', 'PROV001', 'DOC001', '2023-10-15 13:30:00', '2023-10-15', '2024-02-15','DOC002'),
('PRESC008', 'PROC008', 'HID008', 'PROV001', 'DOC001', '2023-10-16 10:30:00', '2023-10-16', '2023-12-16','DOC002'),
('PRESC009', 'PROC009', 'HID009', 'PROV001', 'DOC001', '2023-10-16 11:00:00', '2023-10-16', '2024-01-16','DOC002'),
('PRESC010', 'PROC010', 'HID010', 'PROV001', 'DOC001', '2023-10-16 11:30:00', '2023-10-16', '2023-12-16','DOC002'),
('PRESC011', 'PROC011', 'HID001', 'PROV001', 'DOC002', '2023-10-15 10:30:00', '2023-10-15', NULL,'DOC002'),
('PRESC012', 'PROC012', 'HID002', 'PROV001', 'DOC002', '2023-10-15 11:00:00', '2023-10-15', NULL,'DOC002'),
('PRESC013', 'PROC013', 'HID003', 'PROV001', 'DOC002', '2023-10-15 11:30:00', '2023-10-15', '2023-10-29','DOC002'),
('PRESC014', 'PROC014', 'HID004', 'PROV001', 'DOC002', '2023-10-15 12:00:00', '2023-10-15', '2023-12-15','DOC002'),
('PRESC015', 'PROC015', 'HID005', 'PROV001', 'DOC002', '2023-10-15 12:30:00', '2023-10-15', NULL,'DOC002'),
('PRESC016', 'PROC016', 'HID006', 'PROV001', 'DOC002', '2023-10-15 13:00:00', '2023-10-15', '2024-01-15','DOC002'),
('PRESC017', 'PROC017', 'HID007', 'PROV001', 'DOC002', '2023-10-15 13:30:00', '2023-10-15', '2023-12-15','DOC002'),
('PRESC018', 'PROC018', 'HID008', 'PROV001', 'DOC002', '2023-10-16 10:30:00', '2023-10-16', NULL,'DOC002'),
('PRESC019', 'PROC019', 'HID009', 'PROV001', 'DOC002', '2023-10-16 11:00:00', '2023-10-16', NULL,'DOC002'),
('PRESC020', 'PROC020', 'HID010', 'PROV001', 'DOC002', '2023-10-16 11:30:00', '2023-10-16', NULL,'DOC002');



INSERT INTO prescribed_medicines (
  prescribed_id, prescription_id, medicine_name, medicine_type, dosage, duration, notes, start_date, end_date, created_at
) VALUES
('PMED001','PRESC001','Paracetamol','tablet','500 mg twice daily','5 days','For fever','2025-06-01','2025-06-05', NOW()),
('PMED002','PRESC002','Metformin','tablet','500 mg once daily','28 days','For diabetes','2025-06-02','2025-06-30', NOW()),
('PMED003','PRESC003','Ibuprofen','tablet','400 mg as needed','1 day','For pain','2025-06-03','2025-06-03', NOW()),
('PMED004','PRESC004','Cough Syrup','syrup','10 ml thrice daily','1 day','Relief cough','2025-06-04','2025-06-04', NOW()),
('PMED005','PRESC005','Antacid','tablet','1 tablet twice daily','3 days','For stomach ache','2025-06-05','2025-06-07', NOW()),
('PMED006','PRESC006','Amoxicillin','tablet','500 mg 3× a day','7 days','For tooth infection','2025-06-06','2025-06-12', NOW()),
('PMED007','PRESC007','Diclofenac','tablet','50 mg twice daily','3 days','Back pain relief','2025-06-07','2025-06-09', NOW()),
('PMED008','PRESC008','Paracetamol','tablet','500 mg thrice daily','2 days','Headache','2025-06-08','2025-06-09', NOW()),
('PMED009','PRESC009','Paracetamol','tablet','500 mg twice daily','2 days','Fever','2025-06-09','2025-06-10', NOW()),
('PMED010','PRESC010','Vitamin C','tablet','500 mg once daily','5 days','Immunity boost','2025-06-10','2025-06-14', NOW()),
('PMED011','PRESC011','Pain Relief Spray','drop','2‑3 drops PRN','1 day','Topical injury relief','2025-06-11','2025-06-11', NOW()),
('PMED012','PRESC012','Steam Inhaler Drops','drop','5 drops thrice daily','1 day','Cough relief','2025-06-12','2025-06-12', NOW()),
('PMED013','PRESC013','Paracetamol','tablet','500 mg once daily','2 days','Fever','2025-06-13','2025-06-14', NOW()),
('PMED014','PRESC014','Ibuprofen','tablet','400 mg once daily','1 day','Headache','2025-06-14','2025-06-14', NOW()),
('PMED015','PRESC015','Pain Killers','tablet','50 mg twice daily','2 days','Toothache','2025-06-15','2025-06-16', NOW()),
('PMED016','PRESC016','Honey & Ginger','syrup','10 ml thrice daily','1 day','Cough home remedy','2025-06-16','2025-06-16', NOW()),
('PMED017','PRESC017','Topical Cream','drop','Apply twice daily','3 days','Rash soothing','2025-06-17','2025-06-19', NOW()),
('PMED018','PRESC018','Insulin','injection','10 units pre‑meal','30 days','Manage diabetes','2025-06-18','2025-07-18', NOW()),
('PMED019','PRESC019','Lisinopril','tablet','10 mg once daily','60 days','Hypertension control','2025-06-19','2025-08-19', NOW()),
('PMED020','PRESC020','Physio Gel','tablet','Apply daily','30 days','Pain management','2025-06-20','2025-07-20', NOW());
-- ('PMED021','PRESC021','Fiber Supplement','tablet','1 tablet once daily','14 days','Constipation relief','2025-06-21','2025-07-05', NOW()),
-- ('PMED022','PRESC022','Chemotherapy Drug','injection','Standard cycle','60 days','Chemo plan','2025-06-22','2025-08-22', NOW()),
-- ('PMED023','PRESC023','Antibiotic','tablet','500 mg twice daily','7 days','Infection treatment','2025-06-23','2025-06-30', NOW()),
-- ('PMED024','PRESC024','Bronchodilator','tablet','2 puffs twice daily','30 days','COPD management','2025-06-24','2025-07-24', NOW()),
-- ('PMED025','PRESC025','Iron Tablets','tablet','100 mg once daily','60 days','Address anemia','2025-06-25','2025-08-25', NOW()),
-- ('PMED026','PRESC026','Dialysis Aid','tablet','As advised','30 days','Kidney disorder management','2025-06-26','2025-07-26', NOW()),
-- ('PMED027','PRESC027','Metformin','tablet','500 mg twice daily','60 days','Obesity and glucose control','2025-06-27','2025-08-27', NOW()),
-- ('PMED028','PRESC028','Melatonin','tablet','3 mg nightly','30 days','Sleep aid','2025-06-28','2025-07-28', NOW()),
-- ('PMED029','PRESC029','Isoniazid','tablet','300 mg once daily','180 days','TB regimen','2025-06-29','2025-12-26', NOW()),
-- ('PMED030','PRESC030','Chemotherapy Drug','injection','Cycle chemotherapy','60 days','Cancer treatment','2025-06-30','2025-08-30', NOW()),
-- ('PMED031','PRESC031','SSRI','tablet','20 mg once daily','60 days','Anxiety treatment','2025-07-01','2025-09-01', NOW()),
-- ('PMED032','PRESC032','SSRI','tablet','20 mg once daily','30 days','Depression treatment','2025-07-02','2025-08-02', NOW()),
-- ('PMED033','PRESC033','Inhaler','drop','2 puffs twice daily','30 days','Asthma control','2025-07-03','2025-08-03', NOW());

INSERT INTO prescribed_tests (test_id, prescription_id, test_name, test_date, result_summary)
VALUES
('PTEST001', 'PRESC001', 'CT Scan', '2024-06-02', 'Summary for ct scan #1'),
('PTEST002', 'PRESC002', 'Blood Test', '2024-06-03', 'Summary for blood test #2'),
('PTEST003', 'PRESC003', 'MRI', '2024-06-04', 'Summary for mri #3'),
('PTEST004', 'PRESC004', 'ECG', '2024-06-05', 'Summary for ecg #4'),
('PTEST005', 'PRESC005', 'Blood Test', '2024-06-06', 'Summary for blood test #5'),
('PTEST006', 'PRESC006', 'Urine Test', '2024-06-07', 'Summary for urine test #6'),
('PTEST007', 'PRESC007', 'Urine Test', '2024-06-08', 'Summary for urine test #7'),
('PTEST008', 'PRESC008', 'Blood Test', '2024-06-09', 'Summary for blood test #8'),
('PTEST009', 'PRESC009', 'X-Ray', '2024-06-10', 'Summary for x-ray #9'),
('PTEST010', 'PRESC010', 'Urine Test', '2024-06-11', 'Summary for urine test #10'),
('PTEST011', 'PRESC011', 'Blood Test', '2024-06-12', 'Summary for blood test #11'),
('PTEST012', 'PRESC012', 'X-Ray', '2024-06-13', 'Summary for x-ray #12'),
('PTEST013', 'PRESC013', 'MRI', '2024-06-14', 'Summary for mri #13'),
('PTEST014', 'PRESC014', 'CT Scan', '2024-06-15', 'Summary for ct scan #14'),
('PTEST015', 'PRESC015', 'ECG', '2024-06-16', 'Summary for ecg #15'),
('PTEST016', 'PRESC016', 'Blood Test', '2024-06-17', 'Summary for blood test #16'),
('PTEST017', 'PRESC017', 'CT Scan', '2024-06-18', 'Summary for ct scan #17'),
('PTEST018', 'PRESC018', 'MRI', '2024-06-19', 'Summary for mri #18'),
('PTEST019', 'PRESC019', 'Blood Test', '2024-06-20', 'Summary for blood test #19'),
('PTEST020', 'PRESC020', 'Urine Test', '2024-06-21', 'Summary for urine test #20');
-- ('PTEST021', 'PRESC021', 'ECG', '2024-06-22', 'Summary for ecg #21'),
-- ('PTEST022', 'PRESC022', 'X-Ray', '2024-06-23', 'Summary for x-ray #22'),
-- ('PTEST023', 'PRESC023', 'MRI', '2024-06-24', 'Summary for mri #23'),
-- ('PTEST024', 'PRESC024', 'CT Scan', '2024-06-25', 'Summary for ct scan #24'),
-- ('PTEST025', 'PRESC025', 'Blood Test', '2024-06-26', 'Summary for blood test #25'),
-- ('PTEST026', 'PRESC026', 'ECG', '2024-06-27', 'Summary for ecg #26'),
-- ('PTEST027', 'PRESC027', 'X-Ray', '2024-06-28', 'Summary for x-ray #27'),
-- ('PTEST028', 'PRESC028', 'CT Scan', '2024-06-29', 'Summary for ct scan #28'),
-- ('PTEST029', 'PRESC029', 'MRI', '2024-06-30', 'Summary for mri #29'),
-- ('PTEST030', 'PRESC030', 'Urine Test', '2024-07-01', 'Summary for urine test #30'),
-- ('PTEST031', 'PRESC031', 'Blood Test', '2024-07-02', 'Summary for blood test #31'),
-- ('PTEST032', 'PRESC032', 'X-Ray', '2024-07-03', 'Summary for x-ray #32'),
-- ('PTEST033', 'PRESC033', 'ECG', '2024-07-04', 'Summary for ecg #33');

INSERT INTO procedure_daily_log VALUES

('PLOG001', 'PROC018', 'DOC001', '2023-10-01 09:00:00', NULL, 'Initial visit completed', CURRENT_TIMESTAMP),

('PLOG002', 'PROC018', 'DOC001', '2023-10-02 10:30:00', NULL, 'Prescription PRESC001 issued', CURRENT_TIMESTAMP),

('PLOG003', 'PROC018', 'DOC001', '2023-10-04 13:00:00', 'BP: 140/90', 'BP readings uploaded', CURRENT_TIMESTAMP),

('PLOG004', 'PROC018', 'DOC001', '2023-10-06 15:00:00', NULL, 'Lab results reviewed', CURRENT_TIMESTAMP),

('PLOG005', 'PROC018', 'DOC001', '2023-10-08 17:00:00', NULL, 'Dosage adjusted', CURRENT_TIMESTAMP);
 
-- PROC047 logs

INSERT INTO procedure_daily_log VALUES

('PLOG006', 'PROC020', 'DOC001', '2023-09-15 10:00:00', NULL, 'Lipid therapy started', CURRENT_TIMESTAMP),

('PLOG007', 'PROC020', 'DOC001', '2023-09-16 11:15:00', NULL, 'Prescription PRESC005 issued', CURRENT_TIMESTAMP),

('PLOG008', 'PROC020', 'DOC001', '2023-09-18 09:00:00', 'ALT/AST normal', 'Liver tests normal', CURRENT_TIMESTAMP),

('PLOG009', 'PROC020', 'DOC001', '2023-09-20 14:30:00', NULL, 'Muscle soreness reported', CURRENT_TIMESTAMP),

('PLOG010', 'PROC020', 'DOC001', '2023-09-22 16:00:00', NULL, 'Switched to Rosuvastatin', CURRENT_TIMESTAMP);
 
-- Insert claims
INSERT INTO Claims (claim_id, subscribe_id, procedure_id, provider_id, h_id, claim_status, claim_date, amount_claimed, amount_approved)
VALUES
('CLAIM001', 'SUB001', 'PROC001', 'PROV001', 'HID001', 'APPROVED', '2023-10-16', 5000, 4500),
('CLAIM002', 'SUB002', 'PROC001', 'PROV001', 'HID001', 'APPROVED', '2023-10-16', 5000, 5000),
('CLAIM003', 'SUB021', 'PROC011', 'PROV001', 'HID001', 'APPROVED', '2023-10-16', 3000, 3000),
('CLAIM004', 'SUB022', 'PROC011', 'PROV001', 'HID001', 'DENIED', '2023-10-16', 3000, 0),
('CLAIM005', 'SUB004', 'PROC002', 'PROV001', 'HID002', 'APPROVED', '2023-10-16', 4500, 4000),
('CLAIM006', 'SUB005', 'PROC002', 'PROV001', 'HID002', 'APPROVED', '2023-10-16', 4500, 4500),
('CLAIM007', 'SUB025', 'PROC012', 'PROV001', 'HID002', 'APPROVED', '2023-10-16', 2000, 2000),
('CLAIM008', 'SUB007', 'PROC003', 'PROV001', 'HID003', 'PENDING', '2023-10-16', 6000, 0),
('CLAIM009', 'SUB008', 'PROC003', 'PROV001', 'HID003', 'APPROVED', '2023-10-16', 6000, 5500),
('CLAIM010', 'SUB029', 'PROC013', 'PROV001', 'HID003', 'APPROVED', '2023-10-16', 2500, 2500),
('CLAIM011', 'SUB010', 'PROC004', 'PROV001', 'HID004', 'APPROVED', '2023-10-16', 8000, 7500),
('CLAIM012', 'SUB011', 'PROC004', 'PROV001', 'HID004', 'APPROVED', '2023-10-16', 8000, 8000),
('CLAIM013', 'SUB032', 'PROC014', 'PROV001', 'HID004', 'DENIED', '2023-10-16', 3500, 0),
('CLAIM014', 'SUB013', 'PROC005', 'PROV001', 'HID005', 'APPROVED', '2023-10-16', 5500, 5000),
('CLAIM015', 'SUB014', 'PROC005', 'PROV001', 'HID005', 'APPROVED', '2023-10-16', 5500, 5500),
('CLAIM016', 'SUB035', 'PROC015', 'PROV001', 'HID005', 'APPROVED', '2023-10-16', 1800, 1800),
('CLAIM017', 'SUB016', 'PROC006', 'PROV001', 'HID006', 'APPROVED', '2023-10-16', 4000, 4000),
('CLAIM018', 'SUB017', 'PROC006', 'PROV001', 'HID006', 'DENIED', '2023-10-16', 4000, 0),
('CLAIM019', 'SUB038', 'PROC016', 'PROV001', 'HID006', 'APPROVED', '2023-10-16', 3000, 3000),
('CLAIM020', 'SUB019', 'PROC007', 'PROV001', 'HID007', 'APPROVED', '2023-10-16', 7000, 6500);

-- Insert claim history
INSERT INTO Claim_history (claim_history_id, claim_id, description, action_date)
VALUES
('CHIST001', 'CLAIM001', 'Claim submitted', '2023-10-16 09:00:00'),
('CHIST002', 'CLAIM001', 'Initial review completed', '2023-10-17 10:00:00'),
('CHIST003', 'CLAIM001', 'Approved with partial payment', '2023-10-18 11:00:00'),
('CHIST004', 'CLAIM002', 'Claim submitted', '2023-10-16 09:05:00'),
('CHIST005', 'CLAIM002', 'Approved for full amount', '2023-10-17 10:30:00'),
('CHIST006', 'CLAIM003', 'Claim submitted', '2023-10-16 09:10:00'),
('CHIST007', 'CLAIM003', 'Approved for full amount', '2023-10-17 09:30:00'),
('CHIST008', 'CLAIM004', 'Claim submitted', '2023-10-16 09:15:00'),
('CHIST009', 'CLAIM004', 'Denied - procedure not covered', '2023-10-18 14:00:00'),
('CHIST010', 'CLAIM005', 'Claim submitted', '2023-10-16 09:20:00'),
('CHIST011', 'CLAIM005', 'Approved with partial payment', '2023-10-18 10:00:00'),
('CHIST012', 'CLAIM006', 'Claim submitted', '2023-10-16 09:25:00'),
('CHIST013', 'CLAIM006', 'Approved for full amount', '2023-10-17 11:00:00'),
('CHIST014', 'CLAIM007', 'Claim submitted', '2023-10-16 09:30:00'),
('CHIST015', 'CLAIM007', 'Approved for full amount', '2023-10-17 11:30:00'),
('CHIST016', 'CLAIM008', 'Claim submitted', '2023-10-16 09:35:00'),
('CHIST017', 'CLAIM009', 'Claim submitted', '2023-10-16 09:40:00'),
('CHIST018', 'CLAIM009', 'Approved with partial payment', '2023-10-18 15:00:00'),
('CHIST019', 'CLAIM010', 'Claim submitted', '2023-10-16 09:45:00'),
('CHIST020', 'CLAIM010', 'Approved for full amount', '2023-10-17 16:00:00');
-- Insert payment history
INSERT INTO Payment_history (h_id, provider_id, amount, payment_method, payment_status, payment_date, remarks)
VALUES
('HID001', 'PROV001', 500, 'CREDIT_CARD', 'completed', '2023-10-15 10:45:00', 'Co-payment for procedure'),
('HID002', 'PROV001', 500, 'DEBIT_CARD', 'completed', '2023-10-15 11:15:00', 'Co-payment for procedure'),
('HID003', 'PROV001', 500, 'CREDIT_CARD', 'completed', '2023-10-15 11:45:00', 'Co-payment for procedure'),
('HID004', 'PROV001', 1000, 'DEBIT_CARD', 'completed', '2023-10-15 12:15:00', 'Co-payment for procedure'),
('HID005', 'PROV001', 500, 'CREDIT_CARD', 'completed', '2023-10-15 12:45:00', 'Co-payment for procedure'),
('HID006', 'PROV001', 500, 'DEBIT_CARD', 'completed', '2023-10-15 13:15:00', 'Co-payment for procedure'),
('HID007', 'PROV001', 1000, 'CREDIT_CARD', 'completed', '2023-10-15 13:45:00', 'Co-payment for procedure'),
('HID008', 'PROV001', 500, 'DEBIT_CARD', 'completed', '2023-10-16 10:45:00', 'Co-payment for procedure'),
('HID009', 'PROV001', 500, 'CREDIT_CARD', 'completed', '2023-10-16 11:15:00', 'Co-payment for procedure'),
('HID010', 'PROV001', 500, 'DEBIT_CARD', 'completed', '2023-10-16 11:45:00', 'Co-payment for procedure'),
('HID001', 'PROV001', 300, 'CREDIT_CARD', 'completed', '2023-10-15 10:45:00', 'Co-payment for pediatric visit'),
('HID002', 'PROV001', 300, 'DEBIT_CARD', 'completed', '2023-10-15 11:15:00', 'Co-payment for pediatric visit'),
('HID003', 'PROV001', 300, 'CREDIT_CARD', 'completed', '2023-10-15 11:45:00', 'Co-payment for pediatric visit'),
('HID004', 'PROV001', 300, 'DEBIT_CARD', 'completed', '2023-10-15 12:15:00', 'Co-payment for pediatric visit'),
('HID005', 'PROV001', 300, 'CREDIT_CARD', 'completed', '2023-10-15 12:45:00', 'Co-payment for pediatric visit'),
('HID006', 'PROV001', 300, 'DEBIT_CARD', 'completed', '2023-10-15 13:15:00', 'Co-payment for pediatric visit'),
('HID007', 'PROV001', 300, 'CREDIT_CARD', 'completed', '2023-10-15 13:45:00', 'Co-payment for pediatric visit'),
('HID008', 'PROV001', 300, 'DEBIT_CARD', 'completed', '2023-10-16 10:45:00', 'Co-payment for pediatric visit'),
('HID009', 'PROV001', 300, 'CREDIT_CARD', 'completed', '2023-10-16 11:15:00', 'Co-payment for pediatric visit'),
('HID010', 'PROV001', 300, 'DEBIT_CARD', 'completed', '2023-10-16 11:45:00', 'Co-payment for pediatric visit');
