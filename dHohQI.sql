--DATABASE AND HEALTHCARE FACILITIES
-- Create the project database and select it for the following table definitions.
-- All project tables are stored in NationalHealthcareDB.
CREATE DATABASE NationalHealthcareDB;
GO
 
USE NationalHealthcareDB;
GO
 
--HOSPITAL SUPERTYPE
-- Defines the shared details for every hospital and clinic, including name,
-- sector, and location. Facility-specific details are stored in subtype tables.
 
CREATE TABLE HOSPITAL_CLINIC
(
    CenterID INT IDENTITY(1,1),
    CenterName VARCHAR(100) NOT NULL,
    SectorType VARCHAR(15) NOT NULL,
    Street VARCHAR(150) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Province VARCHAR(50) NOT NULL,
 
    CONSTRAINT PK_HOSPITAL_CLINIC
    PRIMARY KEY (CenterID),
 
    CONSTRAINT CK_HOSPITAL_CLINIC_Sector
    CHECK (SectorType IN ('Public', 'Private'))
);
 
 
--SAMPLE DATA FOR SUPERTYPE
-- Sample healthcare centers include two hospitals and two clinics, spread across
-- Islamabad, Rawalpindi and Peshawar, with a mix of public and private ones.
INSERT INTO HOSPITAL_CLINIC
(CenterName, SectorType, Street, City, Province)
VALUES
('City Care Hospital', 'Private', 'Blue Area', 'Islamabad', 'ICT'),
('Al Noor Hospital', 'Public', 'Satellite Town', 'Rawalpindi', 'Punjab'),
('Health Plus Clinic', 'Private', 'F-10 Markaz', 'Islamabad', 'ICT'),
('Rehman Medical Center', 'Public', 'University Road', 'Peshawar', 'KPK'),
('Capital General Hospital', 'Public', 'G-8 Markaz', 'Islamabad', 'ICT'),
('Islamabad Medical Hospital', 'Private', 'F-8 Markaz', 'Islamabad', 'ICT'),
('National Health Hospital', 'Public', 'I-8 Markaz', 'Islamabad', 'ICT'),
('Shifa Medical Center', 'Private', 'H-8', 'Islamabad', 'ICT'),
('Federal Teaching Hospital', 'Public', 'G-6', 'Islamabad', 'ICT'),
('Rawal General Hospital', 'Private', 'Murree Road', 'Rawalpindi', 'Punjab'),
('District Civil Hospital', 'Public', 'Raja Bazaar', 'Rawalpindi', 'Punjab'),
('Medicare Hospital', 'Private', 'Bahria Town', 'Rawalpindi', 'Punjab'),
('Holy Family Medical Hospital', 'Public', 'Satellite Town', 'Rawalpindi', 'Punjab'),
('City International Hospital', 'Private', 'Saddar', 'Rawalpindi', 'Punjab'),
('Punjab General Hospital', 'Public', 'Jail Road', 'Lahore', 'Punjab'),
('Life Care Hospital', 'Private', 'Gulberg', 'Lahore', 'Punjab'),
('Central Medical Hospital', 'Public', 'Model Town', 'Lahore', 'Punjab'),
('Al Rahman Hospital', 'Private', 'Johar Town', 'Lahore', 'Punjab'),
('Services Medical Hospital', 'Public', 'Garden Town', 'Lahore', 'Punjab'),
('Peshawar General Hospital', 'Private', 'Hayatabad', 'Peshawar', 'KPK'),
('Khyber Teaching Hospital', 'Public', 'University Road', 'Peshawar', 'KPK'),
('Frontier Medical Hospital', 'Private', 'University Town', 'Peshawar', 'KPK'),
('Lady Reading Medical Hospital', 'Public', 'Khyber Bazaar', 'Peshawar', 'KPK'),
('City Care Medical Hospital', 'Private', 'Ring Road', 'Peshawar', 'KPK'),
('Quetta Civil Hospital', 'Public', 'Jinnah Road', 'Quetta', 'Balochistan'),
('Balochistan Medical Hospital', 'Private', 'Satellite Town', 'Quetta', 'Balochistan'),
('Central Teaching Hospital', 'Public', 'Zarghoon Road', 'Quetta', 'Balochistan'),
('Family Health Clinic', 'Private', 'F-6 Markaz', 'Islamabad', 'ICT'),
('Community Care Clinic', 'Public', 'G-10 Markaz', 'Islamabad', 'ICT'),
('Healthy Life Clinic', 'Private', 'F-11 Markaz', 'Islamabad', 'ICT'),
('Medline Clinic', 'Private', 'I-10 Markaz', 'Islamabad', 'ICT'),
('Public Health Clinic', 'Public', 'G-9 Markaz', 'Islamabad', 'ICT'),
('Rawalpindi Family Clinic', 'Private', 'Commercial Market', 'Rawalpindi', 'Punjab'),
('Satellite Health Clinic', 'Public', 'Chaklala Scheme', 'Rawalpindi', 'Punjab'),
('Care Plus Clinic', 'Private', 'Bahria Town', 'Rawalpindi', 'Punjab'),
('City Family Clinic', 'Private', 'Westridge', 'Rawalpindi', 'Punjab'),
('District Health Clinic', 'Public', 'Dhok Hassu', 'Rawalpindi', 'Punjab'),
('Lahore Family Clinic', 'Private', 'DHA Phase 5', 'Lahore', 'Punjab'),
('Green Life Clinic', 'Public', 'Township', 'Lahore', 'Punjab'),
('Health First Clinic', 'Private', 'Faisal Town', 'Lahore', 'Punjab'),
('Community Medical Clinic', 'Public', 'Shahdara', 'Lahore', 'Punjab'),
('Wellness Care Clinic', 'Private', 'Wapda Town', 'Lahore', 'Punjab'),
('Peshawar Family Clinic', 'Private', 'Hayatabad', 'Peshawar', 'KPK'),
('Frontier Health Clinic', 'Public', 'University Road', 'Peshawar', 'KPK'),
('Care Point Clinic', 'Private', 'Warsak Road', 'Peshawar', 'KPK'),
('Community Wellness Clinic', 'Public', 'Board Bazaar', 'Peshawar', 'KPK'),
('City Health Clinic', 'Private', 'Saddar', 'Peshawar', 'KPK'),
('Quetta Family Clinic', 'Private', 'Jinnah Road', 'Quetta', 'Balochistan'),
('Public Wellness Clinic', 'Public', 'Sariab Road', 'Quetta', 'Balochistan'),
('Al Noor Family Clinic', 'Private', 'Satellite Town', 'Quetta', 'Balochistan');

 
-- Display the inserted healthcare center records.
SELECT *
FROM HOSPITAL_CLINIC;
 
--SUBTYPE:  HOSPITAL
-- Stores hospital-specific details. CenterID is both the primary key and a
-- foreign key referencing HOSPITAL_CLINIC. The table includes bed capacity
-- and emergency and trauma service information.
CREATE TABLE HOSPITAL
(
    CenterID INT,
    TotalBeds INT NOT NULL,
    HasEmergency BIT NOT NULL,
    TraumaLevel VARCHAR(20),
 
    CONSTRAINT PK_HOSPITAL
    PRIMARY KEY (CenterID),
 
    CONSTRAINT FK_HOSPITAL_CENTER
    FOREIGN KEY (CenterID)
    REFERENCES HOSPITAL_CLINIC(CenterID),
 
    CONSTRAINT CK_HOSPITAL_TotalBeds
    CHECK (TotalBeds > 0)
);
 
--SAMPLE DATA FOR SUBTYPE HOSPITAL

INSERT INTO HOSPITAL
(CenterID, TotalBeds, HasEmergency, TraumaLevel)
VALUES
(1, 250, 1, 'Level II'),
(2, 400, 1, 'Level I'),
(5, 300, 1, 'Level I'),
(6, 180, 1, 'Level II'),
(7, 250, 1, 'Level II'),
(8, 150, 1, 'Level III'),
(9, 350, 1, 'Level I'),
(10, 200, 1, 'Level II'),
(11, 400, 1, 'Level I'),
(12, 220, 1, 'Level II'),
(13, 280, 1, 'Level II'),
(14, 160, 0, 'Level III'),
(15, 500, 1, 'Level I'),
(16, 190, 1, 'Level II'),
(17, 320, 1, 'Level I'),
(18, 140, 0, 'Level III'),
(19, 260, 1, 'Level II'),
(20, 300, 1, 'Level II'),
(21, 450, 1, 'Level I'),
(22, 210, 1, 'Level II'),
(23, 380, 1, 'Level I'),
(24, 170, 0, 'Level III'),
(25, 290, 1, 'Level II'),
(26, 230, 1, 'Level II'),
(27, 340, 1, 'Level I');

 
-- Display the hospital subtype records.
SELECT *
FROM HOSPITAL;
--Record count
SELECT COUNT(*) AS Totalhospital
FROM HOSPITAL;
 
--SUBTYPE:  HOSPITAL
CREATE TABLE CLINIC
(
    CenterID INT,
    OpenHours VARCHAR(50) NOT NULL,
    WalkInAllowed BIT NOT NULL,
    RoomCount INT NOT NULL,
 
    CONSTRAINT PK_CLINIC
    PRIMARY KEY (CenterID),
 
    CONSTRAINT FK_CLINIC_CENTER
    FOREIGN KEY (CenterID)
    REFERENCES HOSPITAL_CLINIC(CenterID),
 
    CONSTRAINT CK_CLINIC_RoomCount
    CHECK (RoomCount > 0)
);
--SAMPLE DATA FOR SUBTYPE HOSPITAL

INSERT INTO CLINIC
(CenterID, OpenHours, WalkInAllowed, RoomCount)
VALUES
(3, '09:00 AM - 08:00 PM', 1, 8),
(4, '08:00 AM - 05:00 PM', 0, 5),
(28, '09:00 AM - 06:00 PM', 1, 6),
(29, '08:00 AM - 05:00 PM', 1, 5),
(30, '10:00 AM - 08:00 PM', 1, 8),
(31, '09:00 AM - 09:00 PM', 1, 7),
(32, '08:00 AM - 04:00 PM', 0, 4),
(33, '09:00 AM - 06:00 PM', 1, 6),
(34, '08:00 AM - 05:00 PM', 1, 5),
(35, '10:00 AM - 08:00 PM', 1, 8),
(36, '09:00 AM - 07:00 PM', 1, 7),
(37, '08:00 AM - 04:00 PM', 0, 4),
(38, '09:00 AM - 06:00 PM', 1, 6),
(39, '08:00 AM - 05:00 PM', 1, 5),
(40, '10:00 AM - 08:00 PM', 1, 8),
(41, '09:00 AM - 07:00 PM', 1, 7),
(42, '08:00 AM - 04:00 PM', 0, 4),
(43, '09:00 AM - 06:00 PM', 1, 6),
(44, '08:00 AM - 05:00 PM', 1, 5),
(45, '10:00 AM - 08:00 PM', 1, 8),
(46, '09:00 AM - 07:00 PM', 1, 7),
(47, '08:00 AM - 04:00 PM', 0, 4),
(48, '09:00 AM - 06:00 PM', 1, 6),
(49, '08:00 AM - 05:00 PM', 1, 5),
(50, '10:00 AM - 08:00 PM', 1, 8);

 
-- Display the clinic subtype records.
SELECT *
FROM CLINIC;
--Record count
SELECT COUNT(*) AS TotalClinics
FROM CLINIC;
 
--Create DEPARTMENT — the weak entity
-- Each department belongs to a hospital or clinic and cannot exist independently.
-- The composite primary key (CenterID, DeptNo) uniquely identifies a department
-- within its healthcare center.
CREATE TABLE DEPARTMENT
(
    CenterID INT,
    DeptNo INT,
    DeptName VARCHAR(80) NOT NULL,
    FloorNo VARCHAR(30) NOT NULL,
 
    CONSTRAINT PK_DEPARTMENT
    PRIMARY KEY (CenterID, DeptNo),
 
    CONSTRAINT FK_DEPARTMENT_CENTER
    FOREIGN KEY (CenterID)
    REFERENCES HOSPITAL_CLINIC(CenterID)
);
 
--Insert sample departments
-- Sample departments for each healthcare center include (Cardiology, Neurology, Emergency and so on).
INSERT INTO DEPARTMENT
(CenterID, DeptNo, DeptName, FloorNo)
VALUES
(1, 10, 'Cardiology', 'First Floor'),
(1, 20, 'Neurology', 'Second Floor'),
(1, 30, 'Emergency', 'Ground Floor'),
(2, 10, 'Pediatrics', 'First Floor'),
(2, 20, 'Surgery', 'Third Floor'),
(3, 10, 'General Medicine', 'Ground Floor'),
(4, 10, 'Eye Department', 'First Floor'),
-- Additional departments for hospitals
(1, 40, 'Orthopedics', 'Third Floor'),
(1, 50, 'Radiology', 'Ground Floor'),
(2, 30, 'Cardiology', 'Second Floor'),
(2, 40, 'Emergency', 'Ground Floor'),

(5, 10, 'General Medicine', 'First Floor'),
(6, 10, 'Surgery', 'Second Floor'),
(7, 10, 'Pediatrics', 'First Floor'),
(8, 10, 'Neurology', 'Third Floor'),
(9, 10, 'Cardiology', 'Second Floor'),
(10, 10, 'Emergency', 'Ground Floor'),
(11, 10, 'Orthopedics', 'Second Floor'),
(12, 10, 'Radiology', 'Ground Floor'),
(13, 10, 'Dermatology', 'First Floor'),
(14, 10, 'Gynecology', 'Second Floor'),
(15, 10, 'Intensive Care', 'Fourth Floor'),
(16, 10, 'ENT', 'First Floor'),
(17, 10, 'Urology', 'Third Floor'),
(18, 10, 'Oncology', 'Second Floor'),
(19, 10, 'Neurology', 'Third Floor'),
(20, 10, 'Surgery', 'Second Floor'),
(21, 10, 'Cardiology', 'First Floor'),
(22, 10, 'Pediatrics', 'First Floor'),
(23, 10, 'Emergency', 'Ground Floor'),
(24, 10, 'Radiology', 'Ground Floor'),
(25, 10, 'General Medicine', 'First Floor'),
(26, 10, 'Orthopedics', 'Second Floor'),
(27, 10, 'Intensive Care', 'Fourth Floor'),

-- Additional departments for clinics
(28, 10, 'General Checkup', 'Ground Floor'),
(29, 10, 'Dental Care', 'First Floor'),
(30, 10, 'Skin Care', 'Ground Floor'),
(31, 10, 'Eye Care', 'First Floor'),
(32, 10, 'Child Healthcare', 'Ground Floor'),
(33, 10, 'General Medicine', 'First Floor'),
(34, 10, 'Women Healthcare', 'Ground Floor'),
(35, 10, 'Dental Care', 'First Floor'),
(36, 10, 'ENT', 'Ground Floor'),
(37, 10, 'Vaccination', 'First Floor'),
(38, 10, 'General Checkup', 'Ground Floor'),
(39, 10, 'Eye Care', 'First Floor'),
(40, 10, 'Skin Care', 'Ground Floor'),
(41, 10, 'Child Healthcare', 'First Floor'),
(42, 10, 'General Medicine', 'Ground Floor'),
(43, 10, 'Dental Care', 'First Floor'),
(44, 10, 'Women Healthcare', 'Ground Floor');

 
-- Display the department records.
SELECT *
FROM DEPARTMENT;

 
--Part 2
--PARKING table
-- Stores parking areas assigned to healthcare centers, including vehicle type
-- and the number of available spaces.
CREATE TABLE PARKING
(
    ParkingID INT IDENTITY(1,1) PRIMARY KEY,
    CenterID INT NOT NULL,
    AreaName VARCHAR(50) NOT NULL,
    TotalSpaces INT NOT NULL CHECK (TotalSpaces > 0),
    VehicleType VARCHAR(20)
        CHECK (VehicleType IN ('Car', 'Bike', 'Ambulance')),
 
    FOREIGN KEY (CenterID)
        REFERENCES HOSPITAL_CLINIC(CenterID)
);
 
--Insert sample records
-- Sample parking areas for the four centers.
INSERT INTO PARKING
(CenterID, AreaName, TotalSpaces, VehicleType)
VALUES
(1, 'Main Gate Parking', 100, 'Car'),
(1, 'Basement Parking', 50, 'Bike'),
(2, 'Main Parking Area', 150, 'Car'),
(3, 'Front Parking', 25, 'Car'),
(4, 'Emergency Parking', 20, 'Ambulance'),
(1, 'North Parking Area', 80, 'Car'),
(2, 'Main Parking Area', 60, 'Bike'),
(3, 'Visitor Parking', 40, 'Car'),
(4, 'Staff Parking', 50, 'Car'),
(5, 'Emergency Parking', 20, 'Ambulance'),
(6, 'Main Parking', 70, 'Car'),
(7, 'Visitor Parking', 35, 'Bike'),
(8, 'Staff Parking', 45, 'Car'),
(9, 'North Parking', 55, 'Car'),
(10, 'South Parking', 30, 'Bike'),
(11, 'Main Parking', 65, 'Car'),
(12, 'Visitor Parking', 25, 'Bike'),
(13, 'Emergency Parking', 15, 'Ambulance'),
(14, 'Staff Parking', 40, 'Car'),
(15, 'Main Parking', 75, 'Car'),
(16, 'Visitor Parking', 30, 'Bike'),
(17, 'North Parking', 50, 'Car'),
(18, 'South Parking', 35, 'Bike'),
(19, 'Main Parking', 60, 'Car'),
(20, 'Staff Parking', 45, 'Car'),
(21, 'Emergency Parking', 18, 'Ambulance'),
(22, 'Visitor Parking', 28, 'Bike'),
(23, 'Main Parking', 80, 'Car'),
(24, 'North Parking', 55, 'Car'),
(25, 'Staff Parking', 40, 'Car'),
(26, 'Visitor Parking', 32, 'Bike'),
(27, 'Main Parking', 70, 'Car'),
(28, 'Visitor Parking', 20, 'Bike'),
(29, 'Staff Parking', 25, 'Car'),
(30, 'Main Parking', 35, 'Car'),
(31, 'North Parking', 30, 'Bike'),
(32, 'Visitor Parking', 25, 'Car'),
(33, 'Staff Parking', 20, 'Car'),
(34, 'Main Parking', 40, 'Car'),
(35, 'Visitor Parking', 18, 'Bike'),
(36, 'Staff Parking', 22, 'Car'),
(37, 'Main Parking', 30, 'Car'),
(38, 'North Parking', 25, 'Bike'),
(39, 'Visitor Parking', 20, 'Car'),
(40, 'Staff Parking', 28, 'Car'),
(41, 'Main Parking', 35, 'Car'),
(42, 'Visitor Parking', 22, 'Bike'),
(43, 'North Parking', 30, 'Car'),
(44, 'Staff Parking', 25, 'Car'),
(45, 'Main Parking', 40, 'Car');
 
 
 
--AMBULANCE table
-- Ambulances belong to hospitals only (not clinics), so HospitalID points to the
-- HOSPITAL table. The plate number is unique, and the status tells us whether
-- The ambulance is free, out on a call, or in the workshop.
CREATE TABLE AMBULANCE
(
    AmbulanceID INT IDENTITY(1,1) PRIMARY KEY,
    HospitalID INT NOT NULL,
    PlateNumber VARCHAR(20) UNIQUE NOT NULL,
    VanType VARCHAR(50),
    Status VARCHAR(50)
        CHECK (Status IN ('Free', 'Busy', 'Repair')),
 
    FOREIGN KEY (HospitalID)
        REFERENCES HOSPITAL(CenterID)
);
--INSERT INTO AMBULANCE

INSERT INTO AMBULANCE
(HospitalID, PlateNumber, VanType, Status)
VALUES
(1, 'ICT-1122', 'Basic Life Support', 'Free'),
(1, 'ICT-3344', 'Advanced Life Support', 'Busy'),
(2, 'RWP-5566', 'Basic Life Support', 'Free'),
(1,'ICT-1001','Basic Life Support','Free'),
(2,'RWP-1002','Advanced Life Support','Busy'),
(1,'ICT-1003','Patient Transport','Free'),
(2,'RWP-1004','Basic Life Support','Repair'),
(5,'ISB-1005','Advanced Life Support','Free'),
(6,'LHR-1006','Patient Transport','Busy'),
(7,'KHI-1007','Basic Life Support','Free'),
(8,'PSH-1008','Advanced Life Support','Free'),
(9,'FSD-1009','Patient Transport','Repair'),
(10,'MLT-1010','Basic Life Support','Free'),
(11,'QTA-1011','Advanced Life Support','Busy'),
(12,'GUJ-1012','Patient Transport','Free'),
(13,'SWT-1013','Basic Life Support','Free'),
(14,'HYD-1014','Advanced Life Support','Repair'),
(15,'BWP-1015','Patient Transport','Free'),
(16,'SGD-1016','Basic Life Support','Busy'),
(17,'SKT-1017','Advanced Life Support','Free'),
(18,'JLM-1018','Patient Transport','Free'),
(19,'MUR-1019','Basic Life Support','Repair'),
(20,'ABB-1020','Advanced Life Support','Free'),
(21,'OKR-1021','Patient Transport','Busy'),
(22,'RAH-1022','Basic Life Support','Free'),
(23,'ATK-1023','Advanced Life Support','Free'),
(24,'CHN-1024','Patient Transport','Repair'),
(25,'JHG-1025','Basic Life Support','Free'),
(26,'KSR-1026','Advanced Life Support','Busy'),
(27,'DGI-1027','Patient Transport','Free'),
(1,'ICT-1028','Basic Life Support','Free'),
(2,'RWP-1029','Advanced Life Support','Free'),
(5,'ISB-1030','Patient Transport','Busy'),
(6,'LHR-1031','Basic Life Support','Free'),
(7,'KHI-1032','Advanced Life Support','Repair'),
(8,'PSH-1033','Patient Transport','Free'),
(9,'FSD-1034','Basic Life Support','Busy'),
(10,'MLT-1035','Advanced Life Support','Free'),
(11,'QTA-1036','Patient Transport','Free'),
(12,'GUJ-1037','Basic Life Support','Repair'),
(13,'SWT-1038','Advanced Life Support','Free'),
(14,'HYD-1039','Patient Transport','Busy'),
(15,'BWP-1040','Basic Life Support','Free'),
(16,'SGD-1041','Advanced Life Support','Free'),
(17,'SKT-1042','Patient Transport','Repair'),
(18,'JLM-1043','Basic Life Support','Free'),
(19,'MUR-1044','Advanced Life Support','Busy'),
(20,'ABB-1045','Patient Transport','Free'),
(21,'OKR-1046','Basic Life Support','Free'),
(22,'RAH-1047','Advanced Life Support','Repair');
 
 
--BLOOD_BANK table
-- Records blood stock by hospital and blood group, including expiry dates.
-- Constraints validate blood group values and prevent negative stock quantities.
CREATE TABLE BLOOD_BANK
(
    BloodID INT IDENTITY(1,1) PRIMARY KEY,
    HospitalID INT NOT NULL,
    BloodGroup VARCHAR(5)
        CHECK (BloodGroup IN
        ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')),
    BagsAvailable INT NOT NULL CHECK (BagsAvailable >= 0),
    ExpiryDate DATE NOT NULL,
 
    FOREIGN KEY (HospitalID)
        REFERENCES HOSPITAL(CenterID)
);
--Insert sample records
-- Sample blood stock records for reporting and query demonstrations.
INSERT INTO BLOOD_BANK
(HospitalID, BloodGroup, BagsAvailable, ExpiryDate)
VALUES
(1, 'A+', 15, '2027-03-15'),
(1, 'O-', 8, '2027-02-20'),
(2, 'B+', 12, '2027-04-10'),
(2, 'AB+', 5, '2027-01-30'),
(1,'A+',20,'2027-01-15'),
(1,'B+',15,'2027-02-10'),
(2,'O+',25,'2027-01-20'),
(2,'AB+',10,'2027-02-15'),
(5,'A-',12,'2027-03-01'),
(6,'B-',14,'2027-03-05'),
(7,'O-',18,'2027-02-20'),
(8,'AB-',8,'2027-03-10'),
(9,'A+',22,'2027-04-01'),
(10,'B+',16,'2027-04-05'),
(11,'O+',30,'2027-03-15'),
(12,'AB+',11,'2027-04-10'),
(13,'A-',9,'2027-05-01'),
(14,'B-',13,'2027-05-05'),
(15,'O-',17,'2027-04-20'),
(16,'AB-',7,'2027-05-10'),
(17,'A+',24,'2027-06-01'),
(18,'B+',19,'2027-06-05'),
(19,'O+',28,'2027-05-15'),
(20,'AB+',12,'2027-06-10'),
(21,'A-',10,'2027-07-01'),
(22,'B-',15,'2027-07-05'),
(23,'O-',20,'2027-06-20'),
(24,'AB-',9,'2027-07-10'),
(25,'A+',26,'2027-08-01'),
(26,'B+',18,'2027-08-05'),
(27,'O+',32,'2027-07-15'),
(1,'AB+',14,'2027-08-10'),
(2,'A-',11,'2027-09-01'),
(5,'B-',16,'2027-09-05'),
(6,'O-',21,'2027-08-20'),
(7,'AB-',10,'2027-09-10'),
(8,'A+',23,'2027-10-01'),
(9,'B+',17,'2027-10-05'),
(10,'O+',29,'2027-09-15'),
(11,'AB+',13,'2027-10-10'),
(12,'A-',8,'2027-11-01'),
(13,'B-',12,'2027-11-05'),
(14,'O-',19,'2027-10-20'),
(15,'AB-',6,'2027-11-10'),
(16,'A+',25,'2027-12-01'),
(17,'B+',20,'2027-12-05'),
(18,'O+',27,'2027-11-15'),
(19,'AB+',15,'2027-12-10'),
(20,'A-',9,'2028-01-01'),
(21,'B-',14,'2028-01-05');
 
 
--MACHINE table
-- Records medical equipment assigned to departments. Each machine is linked
-- to a department through (CenterID, DeptNo) and includes its condition status.
CREATE TABLE MACHINE
(
    MachineID INT IDENTITY(1,1) PRIMARY KEY,
    CenterID INT NOT NULL,
    DeptNo INT NOT NULL,
    MachineName VARCHAR(100) NOT NULL,
    SerialNo VARCHAR(50) UNIQUE NOT NULL,
    ConditionStatus VARCHAR(20)
        CHECK (ConditionStatus IN ('Working', 'Service', 'Broken')),
 
    FOREIGN KEY (CenterID, DeptNo)
        REFERENCES DEPARTMENT(CenterID, DeptNo)
);
--INSERT INTO MACHINE
-- Sample machines: ECG and Echo in Cardiology, an MRI in Neurology,
-- A pediatric ventilator, and an X-ray machine that is currently broken.
INSERT INTO MACHINE
(CenterID, DeptNo, MachineName, SerialNo, ConditionStatus)
VALUES
(1, 10, 'ECG Machine', 'ECG-1001', 'Working'),
(1, 10, 'Echocardiography Machine', 'ECHO-1002', 'Working'),
(1, 20, 'MRI Machine', 'MRI-2001', 'Service'),
(2, 10, 'Pediatric Ventilator', 'VENT-3001', 'Working'),
(3, 10, 'X-Ray Machine', 'XRAY-4001', 'Broken'),
(1,10,'ECG Machine','MCH-1001','Working'),
(1,20,'CT Scanner','MCH-1002','Working'),
(1,30,'Patient Monitor','MCH-1003','Service'),
(2,10,'Ultrasound Machine','MCH-1004','Working'),
(2,20,'Operation Monitor','MCH-1005','Working'),
(5,10,'X-Ray Machine','MCH-1006','Working'),
(6,10,'Anesthesia Machine','MCH-1007','Service'),
(7,10,'Infant Incubator','MCH-1008','Working'),
(8,10,'MRI Scanner','MCH-1009','Working'),
(9,10,'ECG Machine','MCH-1010','Broken'),
(10,10,'Ventilator','MCH-1011','Working'),
(11,10,'Bone Scanner','MCH-1012','Working'),
(12,10,'Digital X-Ray','MCH-1013','Service'),
(13,10,'Skin Analyzer','MCH-1014','Working'),
(14,10,'Ultrasound Machine','MCH-1015','Working'),
(15,10,'ICU Monitor','MCH-1016','Working'),
(16,10,'ENT Examination Unit','MCH-1017','Service'),
(17,10,'Dialysis Machine','MCH-1018','Working'),
(18,10,'CT Scanner','MCH-1019','Working'),
(19,10,'Surgical Monitor','MCH-1020','Broken'),
(20,10,'ECG Machine','MCH-1021','Working'),
(21,10,'Infant Incubator','MCH-1022','Working'),
(22,10,'Patient Monitor','MCH-1023','Service'),
(23,10,'X-Ray Machine','MCH-1024','Working'),
(24,10,'Radiology Scanner','MCH-1025','Working'),
(25,10,'Ultrasound Machine','MCH-1026','Working'),
(26,10,'Bone Density Scanner','MCH-1027','Service'),
(27,10,'ICU Ventilator','MCH-1028','Working'),
(28,10,'Examination Bed','MCH-1029','Working'),
(29,10,'Dental X-Ray','MCH-1030','Working'),
(30,10,'Skin Scanner','MCH-1031','Service'),
(31,10,'Eye Examination Unit','MCH-1032','Working'),
(32,10,'Infant Incubator','MCH-1033','Working'),
(33,10,'ECG Machine','MCH-1034','Broken'),
(34,10,'Ultrasound Machine','MCH-1035','Working'),
(35,10,'Dental Chair','MCH-1036','Working'),
(36,10,'ENT Examination Unit','MCH-1037','Service'),
(37,10,'Vaccine Refrigerator','MCH-1038','Working'),
(38,10,'Examination Bed','MCH-1039','Working'),
(39,10,'Eye Testing Machine','MCH-1040','Working'),
(40,10,'Skin Analyzer','MCH-1041','Service'),
(41,10,'Infant Incubator','MCH-1042','Working'),
(42,10,'Patient Monitor','MCH-1043','Working'),
(43,10,'Dental X-Ray','MCH-1044','Broken'),
(44,10,'Ultrasound Machine','MCH-1045','Working'),
(1,40,'Orthopedic Drill','MCH-1046','Working'),
(1,50,'Radiology Scanner','MCH-1047','Service');
 
 
--WASTE_LOG table
-- Records medical waste collections, including waste type, weight, and disposal
-- method. The pickup date defaults to the current date and time.
CREATE TABLE WASTE_LOG
(
    WasteID INT IDENTITY(1,1) PRIMARY KEY,
    CenterID INT NOT NULL,
    WasteType VARCHAR(25)
        CHECK (WasteType IN ('Infectious', 'Chemical', 'Sharps')),
    WeightKg DECIMAL(8,2) NOT NULL CHECK (WeightKg > 0),
    DisposalMethod VARCHAR(30)
        CHECK (DisposalMethod IN ('Burning', 'Steam', 'Chemical')),
    PickupDate DATETIME DEFAULT GETDATE(),
 
    FOREIGN KEY (CenterID)
        REFERENCES HOSPITAL_CLINIC(CenterID)
);
--Insert sample records
-- Five sample pickups covering all three waste types.
INSERT INTO WASTE_LOG
(CenterID, WasteType, WeightKg, DisposalMethod, PickupDate)
VALUES
(1, 'Infectious', 25.50, 'Steam', '2026-10-27'),
(1, 'Sharps', 8.75, 'Burning', '2026-10-28'),
(2, 'Chemical', 12.00, 'Chemical', '2026-10-29'),
(3, 'Infectious', 5.50, 'Steam', '2026-10-30'),
(4, 'Sharps', 3.25, 'Burning', '2026-10-31'),
(1,'Infectious',12.5,'Steam','2026-11-01'),
(2,'Chemical',8.2,'Chemical','2026-11-02'),
(1,'Infectious',12.5,'Steam','2026-11-01'),
(2,'Chemical',8.2,'Chemical','2026-11-02'),
(3,'Sharps',5.5,'Steam','2026-11-03'),
(4,'Infectious',10.0,'Burning','2026-11-04'),
(5,'Infectious',9.5,'Steam','2026-11-05'),
(6,'Chemical',7.0,'Chemical','2026-11-06'),
(7,'Sharps',4.5,'Steam','2026-11-07'),
(8,'Infectious',11.2,'Burning','2026-11-08'),
(9,'Chemical',6.8,'Chemical','2026-11-09'),
(10,'Sharps',3.5,'Steam','2026-11-10'),
(11,'Infectious',13.0,'Steam','2026-11-11'),
(12,'Chemical',8.5,'Chemical','2026-11-12'),
(13,'Sharps',4.0,'Steam','2026-11-13'),
(14,'Infectious',10.5,'Burning','2026-11-14'),
(15,'Chemical',7.5,'Chemical','2026-11-15'),
(16,'Sharps',5.0,'Steam','2026-11-16'),
(17,'Infectious',12.0,'Steam','2026-11-17'),
(18,'Chemical',9.0,'Chemical','2026-11-18'),
(19,'Sharps',3.8,'Steam','2026-11-19'),
(20,'Infectious',14.0,'Burning','2026-11-20'),
(21,'Chemical',6.5,'Chemical','2026-11-21'),
(22,'Sharps',4.2,'Steam','2026-11-22'),
(23,'Infectious',11.5,'Steam','2026-11-23'),
(24,'Chemical',8.0,'Chemical','2026-11-24'),
(25,'Sharps',5.2,'Steam','2026-11-25'),
(26,'Infectious',13.5,'Burning','2026-11-26'),
(27,'Chemical',7.2,'Chemical','2026-11-27'),
(28,'Sharps',3.2,'Steam','2026-11-28'),
(29,'Infectious',6.5,'Steam','2026-11-29'),
(30,'Chemical',4.5,'Chemical','2026-11-30'),
(31,'Sharps',2.5,'Steam','2026-12-01'),
(32,'Infectious',7.5,'Burning','2026-12-02'),
(33,'Chemical',5.0,'Chemical','2026-12-03'),
(34,'Sharps',3.0,'Steam','2026-12-04'),
(35,'Infectious',8.5,'Steam','2026-12-05'),
(36,'Chemical',6.0,'Chemical','2026-12-06'),
(37,'Sharps',4.8,'Steam','2026-12-07'),
(38,'Infectious',9.0,'Burning','2026-12-08'),
(39,'Chemical',5.5,'Chemical','2026-12-09'),
(40,'Sharps',3.5,'Steam','2026-12-10'),
(41,'Infectious',10.0,'Steam','2026-12-11'),
(42,'Chemical',7.8,'Chemical','2026-12-12'),
(43,'Sharps',4.0,'Steam','2026-12-13'),
(44,'Infectious',8.0,'Burning','2026-12-14'),
(45,'Chemical',6.2,'Chemical','2026-12-15');
 
 
 
--Part 3 — Doctors, Nurses, Office Staff & Duty Schedules
--STAFF table
-- This section defines staff records. STAFF is the parent table for all employees.
-- Each person belongs to one department, and SupervisorID points back to
-- Another row in this same table (that's how we show who reports to whom).
CREATE TABLE STAFF
(
    StaffID INT IDENTITY(1,1) PRIMARY KEY,
    CNIC VARCHAR(15) UNIQUE NOT NULL,
    FullName VARCHAR(100) NOT NULL,
    JoinDate DATE NOT NULL,
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary > 0),
    CenterID INT NOT NULL,
    DeptNo INT NOT NULL,
    SupervisorID INT NULL,
 
    FOREIGN KEY (CenterID, DeptNo)
        REFERENCES DEPARTMENT(CenterID, DeptNo),
 
    FOREIGN KEY (SupervisorID)
        REFERENCES STAFF(StaffID)
);
--Insert data into STAFF
-- Insert staff members without supervisors first, so each supervisor reference
-- Refers to an existing staff record.
INSERT INTO STAFF
(CNIC, FullName, JoinDate, Salary, CenterID, DeptNo, SupervisorID)
VALUES
('3520212345601','Ahmed Ali','2022-01-10',85000,1,10,NULL),
('3520212345602','Sara Khan','2022-02-15',75000,1,20,NULL),
('3520212345603','Usman Malik','2022-03-20',90000,1,30,NULL),
('3520212345604','Ayesha Noor','2022-04-05',65000,2,10,NULL),
('3520212345605','Hamza Raza','2022-05-12',80000,2,20,NULL),
('3520212345606','Fatima Ahmed','2022-06-18',70000,3,10,NULL),
('3520212345607','Bilal Shah','2022-07-22',60000,4,10,NULL),
('3520212345608','Hira Aslam','2022-08-14',72000,5,10,NULL),
('3520212345609','Ali Hassan','2022-09-11',88000,6,10,NULL),
('3520212345610','Zainab Iqbal','2022-10-09',68000,7,10,NULL),
('3520212345611','Danish Ahmed','2022-11-16',95000,8,10,NULL),
('3520212345612','Maham Tariq','2022-12-21',71000,9,10,NULL),
('3520212345613','Saad Qureshi','2023-01-08',82000,10,10,NULL),
('3520212345614','Eman Khalid','2023-02-13',67000,11,10,NULL),
('3520212345615','Hassan Rauf','2023-03-19',92000,12,10,NULL),
('3520212345616','Laiba Javed','2023-04-07',73000,13,10,NULL),
('3520212345617','Taha Siddiqui','2023-05-15',86000,14,10,NULL),
('3520212345618','Mariam Asif','2023-06-23',69000,15,10,NULL),
('3520212345619','Omer Farooq','2023-07-12',78000,16,10,NULL),
('3520212345620','Noor Fatima','2023-08-17',74000,17,10,NULL),
('3520212345621','Rehan Abbas','2023-09-25',89000,18,10,NULL),
('3520212345622','Iqra Saeed','2023-10-14',66000,19,10,NULL),
('3520212345623','Shahzaib Khan','2023-11-20',91000,20,10,NULL),
('3520212345624','Anaya Malik','2023-12-05',72000,21,10,NULL),
('3520212345625','Waleed Ahmed','2024-01-16',83000,22,10,NULL),
('3520212345626','Mishal Noor','2024-02-22',70000,23,10,NULL),
('3520212345627','Arham Raza','2024-03-10',87000,24,10,NULL),
('3520212345628','Hafsa Ali','2024-04-18',76000,25,10,NULL),
('3520212345629','Sameer Iqbal','2024-05-25',94000,26,10,NULL),
('3520212345630','Dua Hassan','2024-06-11',68000,27,10,NULL),
('3520212345631','Adeel Shah','2024-07-19',79000,1,40,NULL),
('3520212345632','Minaal Tariq','2024-08-23',71000,1,50,NULL),
('3520212345633','Rayan Aslam','2024-09-14',85000,2,30,NULL),
('3520212345634','Sana Rauf','2024-10-20',73000,2,40,NULL),
('3520212345635','Fahad Abbas','2024-11-08',90000,3,10,NULL),
('3520212345636','Areeba Khalid','2024-12-17',69000,4,10,NULL),
('3520212345637','Moiz Farooq','2025-01-12',82000,5,10,NULL),
('3520212345638','Anum Javed','2025-02-19',75000,6,10,NULL),
('3520212345639','Saif Siddiqui','2025-03-24',88000,7,10,NULL),
('3520212345640','Rida Asif','2025-04-13',67000,8,10,NULL),
('3520212345641','Talha Qureshi','2025-05-21',93000,9,10,NULL),
('3520212345642','Mehak Saeed','2025-06-16',72000,10,10,NULL),
('3520212345643','Ibrahim Noor','2025-07-27',81000,11,10,NULL),
('3520212345644','Aiman Raza','2025-08-09',70000,12,10,NULL),
('3520212345645','Daniyal Malik','2025-09-18',89000,13,10,NULL),
('3520212345646','Alina Ahmed','2025-10-22',74000,14,10,NULL);
INSERT INTO STAFF
(CNIC, FullName, JoinDate, Salary, CenterID, DeptNo, SupervisorID)
VALUES
('3520212345647','Kashif Mehmood','2025-10-25',78000,15,10,1),
('3520212345648','Sadia Iqbal','2025-11-02',72000,16,10,2),
('3520212345649','Faisal Ahmed','2025-11-10',85000,17,10,3),
('3520212345650','Nida Hassan','2025-11-18',69000,18,10,4);

 
--supervisor assign
-- Assign the supervisor relationship for the relevant staff members.
UPDATE STAFF
SET SupervisorID = 1
WHERE StaffID BETWEEN 5 AND 15;

UPDATE STAFF
SET SupervisorID = 2
WHERE StaffID BETWEEN 16 AND 25;

UPDATE STAFF
SET SupervisorID = 3
WHERE StaffID BETWEEN 26 AND 35;

UPDATE STAFF
SET SupervisorID = 4
WHERE StaffID BETWEEN 36 AND 50;
 
-- Display staff records with their assigned supervisors.
SELECT * FROM STAFF;
 --Verify the supervisors:
 SELECT
    S.StaffID,
    S.FullName,
    S.SupervisorID,
    SP.FullName AS SupervisorName
FROM STAFF S
LEFT JOIN STAFF SP
    ON S.SupervisorID = SP.StaffID
ORDER BY S.StaffID;
--DOCTOR table
-- DOCTOR is a subtype of STAFF, so it reuses the StaffID as its key.
-- It adds the doctor-only details: PMDC license number, specialty and checkup fee.
CREATE TABLE DOCTOR
(
    StaffID INT PRIMARY KEY,
    PMDC_No VARCHAR(30) UNIQUE NOT NULL,
    Specialty VARCHAR(80) NOT NULL,
    CheckupFee DECIMAL(8,2) NOT NULL,
 
    FOREIGN KEY (StaffID)
        REFERENCES STAFF(StaffID)
);
--checking staff count as staffid pk in doctor
SELECT COUNT(*) AS TotalStaff
FROM STAFF;

SELECT StaffID, FullName
FROM STAFF
ORDER BY StaffID;
 
--INSERT INTO DOCTOR
INSERT INTO DOCTOR
(StaffID, PMDC_No, Specialty, CheckupFee)
VALUES
(5, 'PMDC-2026-0005', 'Cardiology', 2500),
(6, 'PMDC-2026-0006', 'Neurology', 3000),
(7, 'PMDC-2026-0007', 'Emergency Medicine', 2000),
(8, 'PMDC-2026-0008', 'Pediatrics', 1800),
(9, 'PMDC-2026-0009', 'Surgery', 3500),
(10, 'PMDC-2026-0010', 'General Medicine', 1500),
(11, 'PMDC-2026-0011', 'Orthopedics', 2500),
(12, 'PMDC-2026-0012', 'Radiology', 2200),
(13, 'PMDC-2026-0013', 'Dermatology', 2000),
(14, 'PMDC-2026-0014', 'Gynecology', 2500),
(15, 'PMDC-2026-0015', 'Intensive Care', 3000),
(16, 'PMDC-2026-0016', 'ENT', 1800),
(17, 'PMDC-2026-0017', 'Urology', 2500),
(18, 'PMDC-2026-0018', 'Oncology', 3500),
(19, 'PMDC-2026-0019', 'Neurology', 2800),
(20, 'PMDC-2026-0020', 'Surgery', 3200),
(21, 'PMDC-2026-0021', 'Cardiology', 2600),
(22, 'PMDC-2026-0022', 'Pediatrics', 1800),
(23, 'PMDC-2026-0023', 'Emergency Medicine', 2000),
(24, 'PMDC-2026-0024', 'Radiology', 2200),
(25, 'PMDC-2026-0025', 'General Medicine', 1500),
(26, 'PMDC-2026-0026', 'Orthopedics', 2500),
(27, 'PMDC-2026-0027', 'Intensive Care', 3000),
(28, 'PMDC-2026-0028', 'General Medicine', 1600),
(29, 'PMDC-2026-0029', 'Dental Surgery', 2000),
(30, 'PMDC-2026-0030', 'Dermatology', 2200),
(31, 'PMDC-2026-0031', 'Ophthalmology', 2000),
(32, 'PMDC-2026-0032', 'Pediatrics', 1800),
(33, 'PMDC-2026-0033', 'General Medicine', 1500),
(34, 'PMDC-2026-0034', 'Gynecology', 2500),
(35, 'PMDC-2026-0035', 'Dental Surgery', 2000),
(36, 'PMDC-2026-0036', 'ENT', 1800),
(37, 'PMDC-2026-0037', 'Vaccination', 1200),
(38, 'PMDC-2026-0038', 'General Medicine', 1500),
(39, 'PMDC-2026-0039', 'Ophthalmology', 2000),
(40, 'PMDC-2026-0040', 'Dermatology', 2200),
(41, 'PMDC-2026-0041', 'Pediatrics', 1800),
(42, 'PMDC-2026-0042', 'General Medicine', 1500),
(43, 'PMDC-2026-0043', 'Dental Surgery', 2000),
(44, 'PMDC-2026-0044', 'Gynecology', 2500),
(45, 'PMDC-2026-0045', 'Cardiology', 2500),
(46, 'PMDC-2026-0046', 'Neurology', 2800),
(49, 'PMDC-2026-0049', 'Surgery', 3200),
(50, 'PMDC-2026-0050', 'Radiology', 2200),
(51, 'PMDC-2026-0051', 'Orthopedics', 2500),
(52, 'PMDC-2026-0052', 'Emergency Medicine', 2000);
INSERT INTO DOCTOR
(StaffID, PMDC_No, Specialty, CheckupFee)
VALUES
(1, 'PMDC-2026-0001', 'Cardiology', 2500),
(2, 'PMDC-2026-0002', 'Pediatrics', 1800),
(3, 'PMDC-2026-0003', 'General Medicine', 1500),
(4, 'PMDC-2026-0004', 'Dermatology', 2000);
-- Display the doctor records.
SELECT * FROM DOCTOR;
SELECT COUNT(*) AS Totaldr
FROM DOCTOR;

 
--NURSE table
-- NURSE is another STAFF subtype. Besides the license number it records which
-- Shift the nurse usually works and which ward she is assigned to.
CREATE TABLE NURSE
(
    StaffID INT PRIMARY KEY,
    LicenseNo VARCHAR(30) UNIQUE NOT NULL,
    ShiftType VARCHAR(20)
        CHECK (ShiftType IN ('Morning', 'Evening', 'Night')),
    AssignedWard VARCHAR(50) NOT NULL,
 
    FOREIGN KEY (StaffID)
        REFERENCES STAFF(StaffID)
);
 
--INSERT INTO NURSE
-- Adding one nurse, assigned to the Emergency Ward on the morning shift.
INSERT INTO NURSE
(StaffID, LicenseNo, ShiftType, AssignedWard)
VALUES
(1, 'NUR-NEW-2001', 'Morning', 'Medical Ward A'),
(2, 'NUR-NEW-2002', 'Evening', 'Surgical Ward B'),
(3, 'NUR-NEW-2003', 'Night', 'Emergency Unit'),
(4, 'NUR-NEW-2004', 'Morning', 'Children Ward'),
(5, 'NUR-NEW-2005', 'Evening', 'Maternity Ward'),
(6, 'NUR-NEW-2006', 'Night', 'ICU'),
(7, 'NUR-NEW-2007', 'Morning', 'Cardiac Ward'),
(8, 'NUR-NEW-2008', 'Evening', 'Neurology Ward'),
(9, 'NUR-NEW-2009', 'Night', 'Orthopedic Ward'),
(10, 'NUR-NEW-2010', 'Morning', 'General Ward'),
(11, 'NUR-NEW-2011', 'Evening', 'Private Ward'),
(12, 'NUR-NEW-2012', 'Night', 'Emergency Unit'),
(13, 'NUR-NEW-2013', 'Morning', 'Medical Ward B'),
(14, 'NUR-NEW-2014', 'Evening', 'Maternity Ward'),
(15, 'NUR-NEW-2015', 'Night', 'ICU'),
(16, 'NUR-NEW-2016', 'Morning', 'Surgical Ward A'),
(17, 'NUR-NEW-2017', 'Evening', 'Children Ward'),
(18, 'NUR-NEW-2018', 'Night', 'Cardiac Ward'),
(19, 'NUR-NEW-2019', 'Morning', 'Neurology Ward'),
(20, 'NUR-NEW-2020', 'Evening', 'General Ward'),
(21, 'NUR-NEW-2021', 'Night', 'Private Ward'),
(22, 'NUR-NEW-2022', 'Morning', 'Emergency Unit'),
(23, 'NUR-NEW-2023', 'Evening', 'Medical Ward A'),
(24, 'NUR-NEW-2024', 'Night', 'Surgical Ward B'),
(25, 'NUR-NEW-2025', 'Morning', 'Children Ward'),
(26, 'NUR-NEW-2026', 'Evening', 'Maternity Ward'),
(27, 'NUR-NEW-2027', 'Night', 'ICU'),
(28, 'NUR-NEW-2028', 'Morning', 'Cardiac Ward'),
(29, 'NUR-NEW-2029', 'Evening', 'Neurology Ward'),
(30, 'NUR-NEW-2030', 'Night', 'Orthopedic Ward'),
(31, 'NUR-NEW-2031', 'Morning', 'General Ward'),
(32, 'NUR-NEW-2032', 'Evening', 'Private Ward'),
(33, 'NUR-NEW-2033', 'Night', 'Emergency Unit'),
(34, 'NUR-NEW-2034', 'Morning', 'Medical Ward B'),
(35, 'NUR-NEW-2035', 'Evening', 'Maternity Ward'),
(36, 'NUR-NEW-2036', 'Night', 'ICU'),
(37, 'NUR-NEW-2037', 'Morning', 'Surgical Ward A'),
(38, 'NUR-NEW-2038', 'Evening', 'Children Ward'),
(39, 'NUR-NEW-2039', 'Night', 'Cardiac Ward'),
(40, 'NUR-NEW-2040', 'Morning', 'Neurology Ward'),
(41, 'NUR-NEW-2041', 'Evening', 'General Ward'),
(42, 'NUR-NEW-2042', 'Night', 'Private Ward'),
(43, 'NUR-NEW-2043', 'Morning', 'Emergency Unit'),
(44, 'NUR-NEW-2044', 'Evening', 'Medical Ward A'),
(45, 'NUR-NEW-2045', 'Night', 'Surgical Ward B'),
(46, 'NUR-NEW-2046', 'Morning', 'Children Ward'),
(49, 'NUR-NEW-2049', 'Evening', 'Maternity Ward'),
(50, 'NUR-NEW-2050', 'Night', 'ICU'),
(51, 'NUR-NEW-2051', 'Morning', 'Cardiac Ward'),
(52, 'NUR-NEW-2052', 'Evening', 'Orthopedic Ward');
 
-- Display the nurse table.
SELECT * FROM NURSE;
SELECT COUNT(*) AS Totalnurse
FROM NURSE;

 
--OFFICE_STAFF table
-- The third STAFF subtype, for the non-medical team like receptionists and clerks.
-- DeskNo is optional because some roles (a guard, for example) don't sit at a desk.
CREATE TABLE OFFICE_STAFF
(
    StaffID INT PRIMARY KEY,
    JobRole VARCHAR(50) NOT NULL,
    DeskNo VARCHAR(50) NULL,
    ShiftTiming VARCHAR(30) NOT NULL,
 
    FOREIGN KEY (StaffID)
        REFERENCES STAFF(StaffID)
);
--INSERT INTO OFFICE_STAFF
-- One receptionist working the morning counter.
INSERT INTO OFFICE_STAFF
(StaffID, JobRole, DeskNo, ShiftTiming)
VALUES
(52, 'Receptionist', 'Counter 01', 'Morning 8AM-4PM'),
(1, 'Receptionist', 'D-101', 'Morning'),
(2, 'HR Officer', 'D-102', 'Morning'),
(3, 'Accountant', 'D-103', 'Evening'),
(4, 'Administrator', 'D-104', 'Morning'),
(5, 'Data Entry Operator', 'D-105', 'Evening'),
(6, 'Front Desk Officer', 'D-106', 'Morning'),
(7, 'HR Assistant', 'D-107', 'Evening'),
(8, 'Finance Officer', 'D-108', 'Morning'),
(9, 'Records Manager', 'D-109', 'Evening'),
(10, 'Receptionist', 'D-110', 'Night'),
(11, 'Office Assistant', 'D-111', 'Morning'),
(12, 'Billing Officer', 'D-112', 'Evening'),
(13, 'Administrator', 'D-113', 'Morning'),
(14, 'HR Officer', 'D-114', 'Night'),
(15, 'Accountant', 'D-115', 'Morning'),
(16, 'Data Entry Operator', 'D-116', 'Evening'),
(17, 'Front Desk Officer', 'D-117', 'Morning'),
(18, 'Office Assistant', 'D-118', 'Night'),
(19, 'Finance Officer', 'D-119', 'Morning'),
(20, 'Records Manager', 'D-120', 'Evening'),
(21, 'Receptionist', 'D-121', 'Morning'),
(22, 'HR Assistant', 'D-122', 'Night'),
(23, 'Billing Officer', 'D-123', 'Morning'),
(24, 'Administrator', 'D-124', 'Evening'),
(25, 'Accountant', 'D-125', 'Morning'),
(26, 'Office Assistant', 'D-126', 'Evening'),
(27, 'Data Entry Operator', 'D-127', 'Night'),
(28, 'Front Desk Officer', 'D-128', 'Morning'),
(29, 'Finance Officer', 'D-129', 'Evening'),
(30, 'Records Manager', 'D-130', 'Morning'),
(31, 'Receptionist', 'D-131', 'Night'),
(32, 'HR Officer', 'D-132', 'Morning'),
(33, 'Billing Officer', 'D-133', 'Evening'),
(34, 'Administrator', 'D-134', 'Morning'),
(35, 'Accountant', 'D-135', 'Night'),
(36, 'Office Assistant', 'D-136', 'Morning'),
(37, 'Data Entry Operator', 'D-137', 'Evening'),
(38, 'Front Desk Officer', 'D-138', 'Night'),
(39, 'Finance Officer', 'D-139', 'Morning'),
(40, 'Records Manager', 'D-140', 'Evening'),
(41, 'Receptionist', 'D-141', 'Morning'),
(42, 'HR Assistant', 'D-142', 'Evening'),
(43, 'Billing Officer', 'D-143', 'Night'),
(44, 'Administrator', 'D-144', 'Morning'),
(45, 'Accountant', 'D-145', 'Evening'),
(46, 'Office Assistant', 'D-146', 'Morning'),
(49, 'Data Entry Operator', 'D-149', 'Night'),
(50, 'Front Desk Officer', 'D-150', 'Morning'),
(51, 'Finance Officer', 'D-151', 'Evening');

 
--STAFF_PHONE table
-- A staff member can have more than one phone number, so instead of cramming
-- Them into STAFF we keep them in their own table. The key is
-- (StaffID + PhoneNo), so the same number can't be saved twice for one person.
CREATE TABLE STAFF_PHONE
(
    StaffID INT,
    PhoneNo VARCHAR(20),
    PhoneType VARCHAR(20) NOT NULL,
 
    PRIMARY KEY (StaffID, PhoneNo),
 
    FOREIGN KEY (StaffID)
        REFERENCES STAFF(StaffID)
);
 
--INSERT INTO STAFF_PHONE
-- Sample phone numbers (personal, office and WhatsApp).
INSERT INTO STAFF_PHONE
(StaffID, PhoneNo, PhoneType)
VALUES
(2, '03001234567', 'Personal'),
(2, '0511234567', 'Office'),
(3, '03007654321', 'WhatsApp'),
(4, '03111234567', 'Personal'),
(5, '03219876543', 'Office'),
(6, '03001110006', 'Personal'),
(7, '03001110007', 'Office'),
(8, '03001110008', 'WhatsApp'),
(9, '03001110009', 'Personal'),
(10, '03001110010', 'Office'),
(11, '03001110011', 'Personal'),
(12, '03001110012', 'WhatsApp'),
(13, '03001110013', 'Office'),
(14, '03001110014', 'Personal'),
(15, '03001110015', 'Office'),
(16, '03001110016', 'WhatsApp'),
(17, '03001110017', 'Personal'),
(18, '03001110018', 'Office'),
(19, '03001110019', 'Personal'),
(20, '03001110020', 'WhatsApp'),
(21, '03001110021', 'Office'),
(22, '03001110022', 'Personal'),
(23, '03001110023', 'Office'),
(24, '03001110024', 'WhatsApp'),
(25, '03001110025', 'Personal'),
(26, '03001110026', 'Office'),
(27, '03001110027', 'Personal'),
(28, '03001110028', 'WhatsApp'),
(29, '03001110029', 'Office'),
(30, '03001110030', 'Personal'),
(31, '03001110031', 'Office'),
(32, '03001110032', 'WhatsApp'),
(33, '03001110033', 'Personal'),
(34, '03001110034', 'Office'),
(35, '03001110035', 'Personal'),
(36, '03001110036', 'WhatsApp'),
(37, '03001110037', 'Office'),
(38, '03001110038', 'Personal'),
(39, '03001110039', 'Office'),
(40, '03001110040', 'WhatsApp'),
(41, '03001110041', 'Personal'),
(42, '03001110042', 'Office'),
(43, '03001110043', 'Personal'),
(44, '03001110044', 'WhatsApp'),
(45, '03001110045', 'Office'),
(46, '03001110046', 'Personal'),
(49, '03001110049', 'Office'),
(50, '03001110050', 'WhatsApp'),
(51, '03001110051', 'Personal'),
(52, '03001110052', 'Office');
-- Display the phone numbers.
SELECT * FROM STAFF_PHONE;
 
--STAFF_EMAIL table
-- Same idea as phones: one person can have several emails, and IsPrimary marks
-- Which one is the main official address.
CREATE TABLE STAFF_EMAIL
(
    StaffID INT,
    Email VARCHAR(100),
    IsPrimary BIT NOT NULL,
 
    PRIMARY KEY (StaffID, Email),
 
    FOREIGN KEY (StaffID)
        REFERENCES STAFF(StaffID)
);
--INSERT INTO STAFF_EMAIL
-- Sample emails, with a backup address for one of the doctors.
INSERT INTO STAFF_EMAIL
(StaffID, Email, IsPrimary)
VALUES
(2, 'ali@hospital.com', 1),
(2, 'ali.backup@gmail.com', 0),
(3, 'sara@hospital.com', 1),
(4, 'usman@hospital.com', 1),
(5, 'ayesha@hospital.com', 1),
(6, 'staff6@hospital.com', 1),
(7, 'staff7@hospital.com', 1),
(8, 'staff8@hospital.com', 1),
(9, 'staff9@hospital.com', 1),
(10, 'staff10@hospital.com', 1),
(11, 'staff11@hospital.com', 1),
(12, 'staff12@hospital.com', 1),
(13, 'staff13@hospital.com', 1),
(14, 'staff14@hospital.com', 1),
(15, 'staff15@hospital.com', 1),
(16, 'staff16@hospital.com', 1),
(17, 'staff17@hospital.com', 1),
(18, 'staff18@hospital.com', 1),
(19, 'staff19@hospital.com', 1),
(20, 'staff20@hospital.com', 1),
(21, 'staff21@hospital.com', 1),
(22, 'staff22@hospital.com', 1),
(23, 'staff23@hospital.com', 1),
(24, 'staff24@hospital.com', 1),
(25, 'staff25@hospital.com', 1),
(26, 'staff26@hospital.com', 1),
(27, 'staff27@hospital.com', 1),
(28, 'staff28@hospital.com', 1),
(29, 'staff29@hospital.com', 1),
(30, 'staff30@hospital.com', 1),
(31, 'staff31@hospital.com', 1),
(32, 'staff32@hospital.com', 1),
(33, 'staff33@hospital.com', 1),
(34, 'staff34@hospital.com', 1),
(35, 'staff35@hospital.com', 1),
(36, 'staff36@hospital.com', 1),
(37, 'staff37@hospital.com', 1),
(38, 'staff38@hospital.com', 1),
(39, 'staff39@hospital.com', 1),
(40, 'staff40@hospital.com', 1),
(41, 'staff41@hospital.com', 1),
(42, 'staff42@hospital.com', 1),
(43, 'staff43@hospital.com', 1),
(44, 'staff44@hospital.com', 1),
(45, 'staff45@hospital.com', 1),
(46, 'staff46@hospital.com', 1),
(49, 'staff49@hospital.com', 1),
(50, 'staff50@hospital.com', 1),
(51, 'staff51@hospital.com', 1),
(52, 'staff52@hospital.com', 1);
 
 
--DUTY_SCHEDULE table
-- The duty roster. Each row says who is on duty, at which center, on which date,
-- In which shift, and in which room or station they will be working.
CREATE TABLE DUTY_SCHEDULE
(
    DutyID INT IDENTITY(1,1) PRIMARY KEY,
    StaffID INT NOT NULL,
    CenterID INT NOT NULL,
    DutyDate DATE NOT NULL,
    ShiftSlot VARCHAR(20)
        CHECK (ShiftSlot IN ('Morning', 'Evening', 'Night')),
    StationRoom VARCHAR(50) NOT NULL,
 
    FOREIGN KEY (StaffID)
        REFERENCES STAFF(StaffID),
 
    FOREIGN KEY (CenterID)
        REFERENCES HOSPITAL_CLINIC(CenterID)
);
--Insert data
-- A few duty entries for the first days of December 2026.
INSERT INTO DUTY_SCHEDULE
(StaffID, CenterID, DutyDate, ShiftSlot, StationRoom)
VALUES
(2, 1, '2026-12-01', 'Morning', 'Cardiology Room 101'),
(3, 2, '2026-12-01', 'Evening', 'Pediatrics Room 102'),
(4, 1, '2026-12-02', 'Night', 'Emergency Room 01'),
(5, 1, '2026-12-02', 'Morning', 'Reception Desk 01'),
(2, 1, '2026-12-03', 'Evening', 'Cardiology Room 101'),
(6, 1, '2026-12-04', 'Morning', 'Medical Room 103'),
(7, 2, '2026-12-04', 'Evening', 'Surgical Room 104'),
(8, 3, '2026-12-05', 'Night', 'Emergency Room 02'),
(9, 4, '2026-12-05', 'Morning', 'Pediatrics Room 105'),
(10, 5, '2026-12-06', 'Evening', 'Cardiology Room 106'),
(11, 6, '2026-12-06', 'Night', 'ICU Room 107'),
(12, 7, '2026-12-07', 'Morning', 'Reception Desk 02'),
(13, 8, '2026-12-07', 'Evening', 'Neurology Room 108'),
(14, 9, '2026-12-08', 'Night', 'Surgical Room 109'),
(15, 10, '2026-12-08', 'Morning', 'Medical Room 110'),
(16, 11, '2026-12-09', 'Evening', 'Emergency Room 03'),
(17, 12, '2026-12-09', 'Night', 'Pediatrics Room 111'),
(18, 13, '2026-12-10', 'Morning', 'Cardiology Room 112'),
(19, 14, '2026-12-10', 'Evening', 'ICU Room 113'),
(20, 15, '2026-12-11', 'Night', 'Reception Desk 03'),
(21, 16, '2026-12-11', 'Morning', 'Neurology Room 114'),
(22, 17, '2026-12-12', 'Evening', 'Surgical Room 115'),
(23, 18, '2026-12-12', 'Night', 'Medical Room 116'),
(24, 19, '2026-12-13', 'Morning', 'Emergency Room 04'),
(25, 20, '2026-12-13', 'Evening', 'Pediatrics Room 117'),
(26, 21, '2026-12-14', 'Night', 'Cardiology Room 118'),
(27, 22, '2026-12-14', 'Morning', 'ICU Room 119'),
(28, 23, '2026-12-15', 'Evening', 'Reception Desk 04'),
(29, 24, '2026-12-15', 'Night', 'Neurology Room 120'),
(30, 25, '2026-12-16', 'Morning', 'Surgical Room 121'),
(31, 26, '2026-12-16', 'Evening', 'Medical Room 122'),
(32, 27, '2026-12-17', 'Night', 'Emergency Room 05'),
(33, 28, '2026-12-17', 'Morning', 'Pediatrics Room 123'),
(34, 29, '2026-12-18', 'Evening', 'Cardiology Room 124'),
(35, 30, '2026-12-18', 'Night', 'ICU Room 125'),
(36, 31, '2026-12-19', 'Morning', 'Reception Desk 05'),
(37, 32, '2026-12-19', 'Evening', 'Neurology Room 126'),
(38, 33, '2026-12-20', 'Night', 'Surgical Room 127'),
(39, 34, '2026-12-20', 'Morning', 'Medical Room 128'),
(40, 35, '2026-12-21', 'Evening', 'Emergency Room 06'),
(41, 36, '2026-12-21', 'Night', 'Pediatrics Room 129'),
(42, 37, '2026-12-22', 'Morning', 'Cardiology Room 130'),
(43, 38, '2026-12-22', 'Evening', 'ICU Room 131'),
(44, 39, '2026-12-23', 'Night', 'Reception Desk 06'),
(45, 40, '2026-12-23', 'Morning', 'Neurology Room 132'),
(46, 41, '2026-12-24', 'Evening', 'Surgical Room 133'),
(6, 42, '2026-12-24', 'Night', 'Medical Room 134'),
(7, 43, '2026-12-25', 'Morning', 'Emergency Room 07'),
(8, 44, '2026-12-25', 'Evening', 'Pediatrics Room 135'),
(49, 45, '2026-12-26', 'Night', 'Cardiology Room 136');
 
 
--Section 9.3: Patients, Online Calls, Smart Watch & Vaccines
--PATIENT table
-- Section 9.3 moves on to patients. This is the main patient table. CNIC is
-- Optional (children may only have a B-Form) but must be unique when given.
-- CreatedBy / ModifiedBy record which staff member added or last edited the
-- Record, which gives us a simple audit trail.
CREATE TABLE PATIENT
(
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    CNIC VARCHAR(15) UNIQUE NULL,
    FullName VARCHAR(100) NOT NULL,
    DOB DATE NOT NULL,
    Gender VARCHAR(10)
        CHECK (Gender IN ('Male', 'Female', 'Other')),
    BloodGroup VARCHAR(5) NOT NULL,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME NULL,
    ModifiedBy INT,
 
    FOREIGN KEY (CreatedBy) REFERENCES STAFF(StaffID),
    FOREIGN KEY (ModifiedBy) REFERENCES STAFF(StaffID)
);
 
--sample patient records
-- Four sample patients, each one registered by a different staff member.
INSERT INTO PATIENT
(CNIC, FullName, DOB, Gender, BloodGroup, CreatedBy)
VALUES
('61101-1111111-1', 'Ahmed Raza', '2000-05-12', 'Male', 'A+', 2),
('37405-2222222-2', 'Fatima Noor', '1998-08-20', 'Female', 'B+', 3),
('61101-3333333-3', 'Hassan Ali', '2005-02-15', 'Male', 'O-', 4),
('61101-4444444-4', 'Ayesha Khan', '2002-11-10', 'Female', 'AB+', 5),
('61101-5555555-5', 'Bilal Ahmed', '1999-03-15', 'Male', 'A+', 6),
('37405-6666666-6', 'Mariam Shah', '2001-07-22', 'Female', 'O+', 7),
('61101-7777777-7', 'Usman Tariq', '1997-09-10', 'Male', 'B+', 8),
('35202-8888888-8', 'Hira Malik', '2003-01-18', 'Female', 'AB+', 9),
('61101-9999999-9', 'Hamza Rauf', '2000-12-05', 'Male', 'O-', 10),
('37405-1010101-0', 'Areeba Khan', '1998-04-12', 'Female', 'A-', 11),
('61101-1212121-2', 'Danish Ali', '2002-06-25', 'Male', 'B-', 12),
('35202-1313131-3', 'Laiba Noor', '2004-02-08', 'Female', 'O+', 13),
('61101-1414141-4', 'Saad Qureshi', '1996-11-19', 'Male', 'AB-', 14),
('37405-1515151-5', 'Anaya Aslam', '2001-05-30', 'Female', 'A+', 15),
('61101-1616161-6', 'Rehan Abbas', '1995-08-14', 'Male', 'B+', 16),
('35202-1717171-7', 'Mishal Iqbal', '2003-10-21', 'Female', 'O-', 17),
('61101-1818181-8', 'Taha Siddiqui', '1999-12-11', 'Male', 'A-', 18),
('37405-1919191-9', 'Noor Fatima', '2000-03-27', 'Female', 'AB+', 19),
('61101-2020202-0', 'Waleed Shah', '1997-07-16', 'Male', 'O+', 20),
('35202-2121212-1', 'Dua Hassan', '2002-09-09', 'Female', 'B-', 21),
('61101-2222222-3', 'Adeel Raza', '1998-01-24', 'Male', 'A+', 22),
('37405-2323232-3', 'Sana Javed', '2004-06-13', 'Female', 'O+', 23),
('61101-2424242-4', 'Fahad Malik', '1996-04-05', 'Male', 'AB-', 24),
('35202-2525252-5', 'Iqra Saeed', '2001-11-17', 'Female', 'B+', 25),
('61101-2626262-6', 'Moiz Farooq', '2003-03-02', 'Male', 'O-', 26),
('37405-2727272-7', 'Rida Asif', '1999-08-29', 'Female', 'A-', 27),
('61101-2828282-8', 'Talha Qureshi', '1997-02-14', 'Male', 'B+', 28),
('35202-2929292-9', 'Mehak Noor', '2002-12-20', 'Female', 'AB+', 29),
('61101-3030303-0', 'Ibrahim Khan', '1995-05-08', 'Male', 'O+', 30),
('37405-3131313-1', 'Aiman Raza', '2004-09-16', 'Female', 'A+', 31),
('61101-3232323-2', 'Daniyal Ahmed', '2000-10-03', 'Male', 'B-', 32),
('35202-3333333-4', 'Hafsa Tariq', '1998-07-12', 'Female', 'O-', 33),
('61101-3434343-4', 'Sameer Hassan', '2001-04-23', 'Male', 'AB+', 34),
('37405-3535353-5', 'Eman Khalid', '2003-11-06', 'Female', 'A-', 35),
('61101-3636363-6', 'Arham Siddiqui', '1996-06-18', 'Male', 'O+', 36),
('35202-3737373-7', 'Anum Javed', '2002-02-26', 'Female', 'B+', 37),
('61101-3838383-8', 'Saif Abbas', '1999-09-14', 'Male', 'A+', 38),
('37405-3939393-9', 'Minaal Aslam', '2000-01-31', 'Female', 'AB-', 39),
('61101-4040404-0', 'Rayan Malik', '1997-12-09', 'Male', 'O-', 40),
('35202-4141414-1', 'Areej Noor', '2004-05-19', 'Female', 'B-', 41),
('61101-4242424-2', 'Kashif Mehmood', '1998-10-28', 'Male', 'A-', 42),
('37405-4343434-3', 'Sadia Iqbal', '2001-03-07', 'Female', 'O+', 43),
('61101-4444444-5', 'Faisal Ahmed', '1995-11-22', 'Male', 'B+', 44),
('35202-4545454-5', 'Nida Hassan', '2003-08-15', 'Female', 'AB+', 45),
('61101-4646464-6', 'Omer Farooq', '1999-06-04', 'Male', 'O-', 46),
('37405-4747474-7', 'Zoya Shah', '2002-04-17', 'Female', 'A+', 49),
('61101-4848484-8', 'Shahzaib Rauf', '1996-12-13', 'Male', 'B-', 50),
('35202-4949494-9', 'Alina Ahmed', '2004-07-25', 'Female', 'O+', 51),
('61101-5050505-0', 'Muneeb Tariq', '1997-01-11', 'Male', 'AB-', 52);
 
--PATIENT_PHONE table
-- Patients can have several numbers too (their own and an emergency contact),
-- So these get a separate table just like the staff phones.
CREATE TABLE PATIENT_PHONE
(
    PatientID INT,
    PhoneNo VARCHAR(20),
    PhoneType VARCHAR(20) NOT NULL,
 
    PRIMARY KEY (PatientID, PhoneNo),
 
    FOREIGN KEY (PatientID)
        REFERENCES PATIENT(PatientID)
);
 
--Insert phone numbers
-- Adding personal and emergency numbers for the sample patients.
INSERT INTO PATIENT_PHONE
(PatientID, PhoneNo, PhoneType)
VALUES
(1, '03002220001', 'Emergency'),
(2, '03002220002', 'Personal'),
(3, '03002220003', 'Emergency'),
(4, '03002220004', 'Personal'),
(5, '03002220005', 'Emergency'),
(5, '03001110005', 'Personal'),
(6, '03001110006', 'Emergency'),
(7, '03001110007', 'Personal'),
(8, '03001110008', 'Personal'),
(9, '03001110009', 'Emergency'),
(10, '03001110010', 'Personal'),
(11, '03001110011', 'Personal'),
(12, '03001110012', 'Emergency'),
(13, '03001110013', 'Personal'),
(14, '03001110014', 'Personal'),
(15, '03001110015', 'Emergency'),
(16, '03001110016', 'Personal'),
(17, '03001110017', 'Personal'),
(18, '03001110018', 'Emergency'),
(19, '03001110019', 'Personal'),
(20, '03001110020', 'Personal'),
(21, '03001110021', 'Emergency'),
(22, '03001110022', 'Personal'),
(23, '03001110023', 'Personal'),
(24, '03001110024', 'Emergency'),
(25, '03001110025', 'Personal'),
(26, '03001110026', 'Personal'),
(27, '03001110027', 'Emergency'),
(28, '03001110028', 'Personal'),
(29, '03001110029', 'Personal'),
(30, '03001110030', 'Emergency'),
(31, '03001110031', 'Personal'),
(32, '03001110032', 'Personal'),
(33, '03001110033', 'Emergency'),
(34, '03001110034', 'Personal'),
(35, '03001110035', 'Personal'),
(36, '03001110036', 'Emergency'),
(37, '03001110037', 'Personal'),
(38, '03001110038', 'Personal'),
(39, '03001110039', 'Emergency'),
(40, '03001110040', 'Personal'),
(41, '03001110041', 'Personal'),
(42, '03001110042', 'Emergency'),
(43, '03001110043', 'Personal'),
(44, '03001110044', 'Personal'),
(45, '03001110045', 'Emergency'),
(46, '03001110046', 'Personal'),
(47, '03001110047', 'Personal'),
(48, '03001110048', 'Emergency'),
(49, '03001110049', 'Personal');
SELECT COUNT(*) AS TotalPatientPhones
FROM PATIENT_PHONE;
 
-- Display the patient phone numbers.
SELECT * FROM PATIENT_PHONE;
 
--Create PATIENT_ALLERGY table
-- Allergies are also a "many per patient" thing. Each allergy gets a severity
-- (mild, moderate or severe) so doctors can spot the risky ones quickly.
CREATE TABLE PATIENT_ALLERGY
(
    PatientID INT,
    AllergyName VARCHAR(80),
    Severity VARCHAR(20)
        CHECK (Severity IN ('Mild', 'Moderate', 'Severe')),
 
    PRIMARY KEY (PatientID, AllergyName),
 
    FOREIGN KEY (PatientID)
        REFERENCES PATIENT(PatientID)
);
--Insert sample data
-- Sample allergies, including a couple of severe ones.
INSERT INTO PATIENT_ALLERGY
(PatientID, AllergyName, Severity)
VALUES
(1, 'Penicillin', 'Severe'),
(1, 'Peanuts', 'Moderate'),
(2, 'Dust', 'Mild'),
(3, 'Sulfa Drugs', 'Severe'),
(4, 'Pollen', 'Mild'),
(5, 'Latex', 'Mild'),
(6, 'Shellfish', 'Severe'),
(7, 'Eggs', 'Moderate'),
(8, 'Milk', 'Mild'),
(9, 'Wheat', 'Moderate'),
(10, 'Soy', 'Mild'),
(11, 'Pollen', 'Moderate'),
(12, 'Dust', 'Mild'),
(13, 'Penicillin', 'Severe'),
(14, 'Peanuts', 'Severe'),
(15, 'Latex', 'Moderate'),
(16, 'Shellfish', 'Severe'),
(17, 'Eggs', 'Mild'),
(18, 'Milk', 'Moderate'),
(19, 'Wheat', 'Mild'),
(20, 'Soy', 'Moderate'),
(21, 'Pollen', 'Mild'),
(22, 'Dust', 'Moderate'),
(23, 'Sulfa Drugs', 'Severe'),
(24, 'Peanuts', 'Moderate'),
(25, 'Latex', 'Mild'),
(26, 'Shellfish', 'Moderate'),
(27, 'Eggs', 'Severe'),
(28, 'Milk', 'Mild'),
(29, 'Wheat', 'Moderate'),
(30, 'Soy', 'Mild'),
(31, 'Pollen', 'Severe'),
(32, 'Dust', 'Mild'),
(33, 'Penicillin', 'Moderate'),
(34, 'Peanuts', 'Severe'),
(35, 'Latex', 'Moderate'),
(36, 'Shellfish', 'Mild'),
(37, 'Eggs', 'Moderate'),
(38, 'Milk', 'Severe'),
(39, 'Wheat', 'Mild'),
(40, 'Soy', 'Moderate'),
(41, 'Pollen', 'Mild'),
(42, 'Dust', 'Severe'),
(43, 'Sulfa Drugs', 'Moderate'),
(44, 'Peanuts', 'Mild'),
(45, 'Latex', 'Severe'),
(46, 'Shellfish', 'Moderate'),
(47, 'Eggs', 'Mild'),
(48, 'Milk', 'Moderate'),
(49, 'Wheat', 'Severe');
-- Display the allergy list.
SELECT * FROM PATIENT_ALLERGY;


 
--ORGAN_DONATION
-- This table matches organ donors with people waiting for an organ at a
-- Hospital. PersonRole says whether the patient is giving or receiving,
-- TissueMatch holds the HLA code, and Status shows how far the process is.
CREATE TABLE ORGAN_DONATION
(
    DonationID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    HospitalID INT,
    PersonRole VARCHAR(15),
    OrganName VARCHAR(30)
        CHECK (OrganName IN ('Kidney', 'Liver', 'Heart', 'Cornea')),
    TissueMatch VARCHAR(30) NOT NULL,
    Status VARCHAR(20)
        CHECK (Status IN ('Waiting', 'Matched', 'Done')),
 
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (HospitalID) REFERENCES HOSPITAL(CenterID)
);
--INSERT INTO ORGAN_DONATION
-- Two sample records. Instead of typing a patient ID by hand, we grab the
-- Smallest existing PatientID with a subquery, so the insert still works
-- Even if the IDs don't start at 1.
INSERT INTO ORGAN_DONATION
(PatientID, HospitalID, PersonRole, OrganName, TissueMatch, Status)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    1, 'Donating', 'Kidney', 'HLA-101', 'Waiting'
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    2, 'Receiving', 'Liver', 'HLA-102', 'Matched'
),
(2, 1, 'Donating', 'Kidney', 'HLA-201', 'Waiting'),
(3, 2, 'Receiving', 'Liver', 'HLA-202', 'Matched'),
(4, 1, 'Donating', 'Heart', 'HLA-203', 'Done'),
(5, 2, 'Receiving', 'Cornea', 'HLA-204', 'Waiting'),
(6, 5, 'Donating', 'Kidney', 'HLA-205', 'Matched'),
(7, 6, 'Receiving', 'Liver', 'HLA-206', 'Waiting'),
(8, 7, 'Donating', 'Heart', 'HLA-207', 'Done'),
(9, 8, 'Receiving', 'Cornea', 'HLA-208', 'Matched'),
(10, 9, 'Donating', 'Kidney', 'HLA-209', 'Waiting'),
(11, 10, 'Receiving', 'Liver', 'HLA-210', 'Done'),
(12, 11, 'Donating', 'Heart', 'HLA-211', 'Matched'),
(13, 12, 'Receiving', 'Cornea', 'HLA-212', 'Waiting'),
(14, 13, 'Donating', 'Kidney', 'HLA-213', 'Done'),
(15, 14, 'Receiving', 'Liver', 'HLA-214', 'Matched'),
(16, 15, 'Donating', 'Heart', 'HLA-215', 'Waiting'),
(17, 16, 'Receiving', 'Cornea', 'HLA-216', 'Done'),
(18, 17, 'Donating', 'Kidney', 'HLA-217', 'Matched'),
(19, 18, 'Receiving', 'Liver', 'HLA-218', 'Waiting'),
(20, 19, 'Donating', 'Heart', 'HLA-219', 'Done'),
(21, 20, 'Receiving', 'Cornea', 'HLA-220', 'Matched'),
(22, 21, 'Donating', 'Kidney', 'HLA-221', 'Waiting'),
(23, 22, 'Receiving', 'Liver', 'HLA-222', 'Done'),
(24, 23, 'Donating', 'Heart', 'HLA-223', 'Matched'),
(25, 24, 'Receiving', 'Cornea', 'HLA-224', 'Waiting'),
(26, 25, 'Donating', 'Kidney', 'HLA-225', 'Done'),
(27, 26, 'Receiving', 'Liver', 'HLA-226', 'Matched'),
(28, 27, 'Donating', 'Heart', 'HLA-227', 'Waiting'),
(29, 1, 'Receiving', 'Cornea', 'HLA-228', 'Done'),
(30, 2, 'Donating', 'Kidney', 'HLA-229', 'Matched'),
(31, 5, 'Receiving', 'Liver', 'HLA-230', 'Waiting'),
(32, 6, 'Donating', 'Heart', 'HLA-231', 'Done'),
(33, 7, 'Receiving', 'Cornea', 'HLA-232', 'Matched'),
(34, 8, 'Donating', 'Kidney', 'HLA-233', 'Waiting'),
(35, 9, 'Receiving', 'Liver', 'HLA-234', 'Done'),
(36, 10, 'Donating', 'Heart', 'HLA-235', 'Matched'),
(37, 11, 'Receiving', 'Cornea', 'HLA-236', 'Waiting'),
(38, 12, 'Donating', 'Kidney', 'HLA-237', 'Done'),
(39, 13, 'Receiving', 'Liver', 'HLA-238', 'Matched'),
(40, 14, 'Donating', 'Heart', 'HLA-239', 'Waiting'),
(41, 15, 'Receiving', 'Cornea', 'HLA-240', 'Done'),
(42, 16, 'Donating', 'Kidney', 'HLA-241', 'Matched'),
(43, 17, 'Receiving', 'Liver', 'HLA-242', 'Waiting'),
(44, 18, 'Donating', 'Heart', 'HLA-243', 'Done'),
(45, 19, 'Receiving', 'Cornea', 'HLA-244', 'Matched'),
(46, 20, 'Donating', 'Kidney', 'HLA-245', 'Waiting'),
(47, 21, 'Receiving', 'Liver', 'HLA-246', 'Done'),
(48, 22, 'Donating', 'Heart', 'HLA-247', 'Matched'),
(49, 23, 'Receiving', 'Cornea', 'HLA-248', 'Waiting');


 
--VIDEO_CALL
-- Online consultations between a patient and a doctor. We store when the call
-- Happened, the meeting link, how long it lasted and any notes the doctor wrote.
CREATE TABLE VIDEO_CALL
(
    CallID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    CallDateTime DATETIME NOT NULL,
    CallLink VARCHAR(255) NOT NULL,
    Minutes INT CHECK (Minutes > 0),
    DoctorNotes VARCHAR(500) NULL,
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES DOCTOR(StaffID)
);
 
--Insert records
-- Two sample calls. Again we use MIN() subqueries to pick an existing patient and doctor.
INSERT INTO VIDEO_CALL
(PatientID, DoctorID, CallDateTime, CallLink, Minutes, DoctorNotes)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    '2026-12-01 10:00:00',
    'https://example.com/call101',
    20,
    'Follow-up consultation'
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    '2026-12-02 11:30:00',
    'https://example.com/call102',
    15,
    'General health discussion'
),
(2, 1, '2026-12-03 09:00:00', 'https://example.com/call103', 20, 'Routine checkup'),
(3, 2, '2026-12-03 10:00:00', 'https://example.com/call104', 15, 'Patient consultation'),
(4, 3, '2026-12-03 11:00:00', 'https://example.com/call105', 25, 'Follow-up discussion'),
(5, 4, '2026-12-03 12:00:00', 'https://example.com/call106', 20, 'Health review'),
(6, 5, '2026-12-04 09:00:00', 'https://example.com/call107', 15, 'General consultation'),
(7, 6, '2026-12-04 10:00:00', 'https://example.com/call108', 20, 'Follow-up consultation'),
(8, 7, '2026-12-04 11:00:00', 'https://example.com/call109', 30, 'Treatment discussion'),
(9, 8, '2026-12-04 12:00:00', 'https://example.com/call110', 15, 'Patient review'),
(10, 9, '2026-12-05 09:00:00', 'https://example.com/call111', 20, 'Routine consultation'),
(11, 10, '2026-12-05 10:00:00', 'https://example.com/call112', 25, 'Medical advice'),
(12, 11, '2026-12-05 11:00:00', 'https://example.com/call113', 15, 'Follow-up discussion'),
(13, 12, '2026-12-05 12:00:00', 'https://example.com/call114', 20, 'Health assessment'),
(14, 13, '2026-12-06 09:00:00', 'https://example.com/call115', 15, 'General checkup'),
(15, 14, '2026-12-06 10:00:00', 'https://example.com/call116', 20, 'Patient consultation'),
(16, 15, '2026-12-06 11:00:00', 'https://example.com/call117', 25, 'Treatment review'),
(17, 16, '2026-12-06 12:00:00', 'https://example.com/call118', 15, 'Follow-up consultation'),
(18, 17, '2026-12-07 09:00:00', 'https://example.com/call119', 20, 'Routine review'),
(19, 18, '2026-12-07 10:00:00', 'https://example.com/call120', 15, 'Health discussion'),
(20, 19, '2026-12-07 11:00:00', 'https://example.com/call121', 20, 'Medical consultation'),
(21, 20, '2026-12-07 12:00:00', 'https://example.com/call122', 25, 'Patient follow-up'),
(22, 21, '2026-12-08 09:00:00', 'https://example.com/call123', 15, 'General consultation'),
(23, 22, '2026-12-08 10:00:00', 'https://example.com/call124', 20, 'Routine checkup'),
(24, 23, '2026-12-08 11:00:00', 'https://example.com/call125', 15, 'Health review'),
(25, 24, '2026-12-08 12:00:00', 'https://example.com/call126', 20, 'Follow-up discussion'),
(26, 25, '2026-12-09 09:00:00', 'https://example.com/call127', 25, 'Treatment advice'),
(27, 26, '2026-12-09 10:00:00', 'https://example.com/call128', 15, 'Patient consultation'),
(28, 27, '2026-12-09 11:00:00', 'https://example.com/call129', 20, 'General health review'),
(29, 28, '2026-12-09 12:00:00', 'https://example.com/call130', 15, 'Follow-up consultation'),
(30, 29, '2026-12-10 09:00:00', 'https://example.com/call131', 20, 'Routine discussion'),
(31, 30, '2026-12-10 10:00:00', 'https://example.com/call132', 25, 'Medical review'),
(32, 31, '2026-12-10 11:00:00', 'https://example.com/call133', 15, 'Patient assessment'),
(33, 32, '2026-12-10 12:00:00', 'https://example.com/call134', 20, 'Follow-up discussion'),
(34, 33, '2026-12-11 09:00:00', 'https://example.com/call135', 15, 'Health consultation'),
(35, 34, '2026-12-11 10:00:00', 'https://example.com/call136', 20, 'Routine checkup'),
(36, 35, '2026-12-11 11:00:00', 'https://example.com/call137', 25, 'Treatment review'),
(37, 36, '2026-12-11 12:00:00', 'https://example.com/call138', 15, 'Patient discussion'),
(38, 37, '2026-12-12 09:00:00', 'https://example.com/call139', 20, 'Follow-up consultation'),
(39, 38, '2026-12-12 10:00:00', 'https://example.com/call140', 15, 'General consultation'),
(40, 39, '2026-12-12 11:00:00', 'https://example.com/call141', 20, 'Health assessment'),
(41, 40, '2026-12-12 12:00:00', 'https://example.com/call142', 25, 'Routine review'),
(42, 41, '2026-12-13 09:00:00', 'https://example.com/call143', 15, 'Patient follow-up'),
(43, 42, '2026-12-13 10:00:00', 'https://example.com/call144', 20, 'Medical advice'),
(44, 43, '2026-12-13 11:00:00', 'https://example.com/call145', 15, 'General checkup'),
(45, 44, '2026-12-13 12:00:00', 'https://example.com/call146', 20, 'Consultation review'),
(46, 45, '2026-12-14 09:00:00', 'https://example.com/call147', 25, 'Follow-up discussion'),
(47, 46, '2026-12-14 10:00:00', 'https://example.com/call148', 15, 'Patient consultation'),
(48, 49, '2026-12-14 11:00:00', 'https://example.com/call149', 20, 'Routine health review'),
(49, 50, '2026-12-14 12:00:00', 'https://example.com/call150', 15, 'Final follow-up');
 
-- Display the video calls.
SELECT * FROM VIDEO_CALL;

 
 
 
--HEALTH_MONITOR
-- Readings that come from a patient's smart watch: heart rate, oxygen level
-- And blood pressure, plus the time the reading was recorded (filled in
-- Automatically when the row is added).
CREATE TABLE HEALTH_MONITOR
(
    ReadingID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    WatchSerial VARCHAR(40) NOT NULL,
    HeartRate INT NOT NULL,
    OxygenLevel DECIMAL(5,2) NOT NULL,
    BloodPressure VARCHAR(15) NOT NULL,
    RecordedAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID)
);
--Insert sample records:
-- Two sample smart watch readings with normal-looking values.
INSERT INTO HEALTH_MONITOR
(PatientID, WatchSerial, HeartRate, OxygenLevel, BloodPressure)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    'WATCH-1001', 78, 98.50, '120/80'
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    'WATCH-1002', 82, 97.00, '118/78'
),
(2, 'WATCH-1003', 76, 98.00, '120/80'),
(3, 'WATCH-1004', 80, 97.50, '118/78'),
(4, 'WATCH-1005', 75, 99.00, '119/79'),
(5, 'WATCH-1006', 84, 98.00, '121/81'),
(6, 'WATCH-1007', 79, 97.00, '117/76'),
(7, 'WATCH-1008', 82, 98.50, '120/80'),
(8, 'WATCH-1009', 77, 99.00, '118/78'),
(9, 'WATCH-1010', 81, 97.50, '122/82'),
(10, 'WATCH-1011', 74, 98.00, '116/75'),
(11, 'WATCH-1012', 83, 97.00, '120/79'),
(12, 'WATCH-1013', 78, 98.50, '119/80'),
(13, 'WATCH-1014', 80, 99.00, '121/80'),
(14, 'WATCH-1015', 76, 97.50, '118/77'),
(15, 'WATCH-1016', 85, 98.00, '123/82'),
(16, 'WATCH-1017', 79, 97.00, '120/80'),
(17, 'WATCH-1018', 82, 98.50, '117/78'),
(18, 'WATCH-1019', 77, 99.00, '119/79'),
(19, 'WATCH-1020', 81, 97.50, '122/80'),
(20, 'WATCH-1021', 75, 98.00, '116/76'),
(21, 'WATCH-1022', 84, 97.00, '121/81'),
(22, 'WATCH-1023', 78, 98.50, '118/78'),
(23, 'WATCH-1024', 80, 99.00, '120/80'),
(24, 'WATCH-1025', 76, 97.50, '117/77'),
(25, 'WATCH-1026', 83, 98.00, '122/81'),
(26, 'WATCH-1027', 79, 97.00, '119/79'),
(27, 'WATCH-1028', 82, 98.50, '121/80'),
(28, 'WATCH-1029', 77, 99.00, '118/76'),
(29, 'WATCH-1030', 81, 97.50, '120/82'),
(30, 'WATCH-1031', 75, 98.00, '117/78'),
(31, 'WATCH-1032', 84, 97.00, '123/80'),
(32, 'WATCH-1033', 78, 98.50, '119/80'),
(33, 'WATCH-1034', 80, 99.00, '120/79'),
(34, 'WATCH-1035', 76, 97.50, '118/77'),
(35, 'WATCH-1036', 83, 98.00, '122/80'),
(36, 'WATCH-1037', 79, 97.00, '120/81'),
(37, 'WATCH-1038', 82, 98.50, '117/79'),
(38, 'WATCH-1039', 77, 99.00, '119/78'),
(39, 'WATCH-1040', 81, 97.50, '121/80'),
(40, 'WATCH-1041', 75, 98.00, '116/77'),
(41, 'WATCH-1042', 84, 97.00, '123/81'),
(42, 'WATCH-1043', 78, 98.50, '120/80'),
(43, 'WATCH-1044', 80, 99.00, '118/78'),
(44, 'WATCH-1045', 76, 97.50, '121/79'),
(45, 'WATCH-1046', 83, 98.00, '119/80'),
(46, 'WATCH-1047', 79, 97.00, '122/81'),
(47, 'WATCH-1048', 82, 98.50, '117/78'),
(48, 'WATCH-1049', 77, 99.00, '120/80'),
(49, 'WATCH-1050', 81, 97.50, '118/79');
-- Display the readings.
SELECT * FROM HEALTH_MONITOR;
 

 
--VACCINE_RECORD
-- A patient's vaccination history: which vaccine, which dose, the batch number
-- And the date and place where it was given.
CREATE TABLE VACCINE_RECORD
(
    VaccineID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    CenterID INT,
    VaccineName VARCHAR(80) NOT NULL,
    DoseNumber INT NOT NULL CHECK (DoseNumber >= 1),
    BatchNo VARCHAR(30) NOT NULL,
    GivenDate DATE NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (CenterID) REFERENCES HOSPITAL_CLINIC(CenterID)
);
 
--Insert sample records:
-- Two sample vaccine entries (Hepatitis B and Tetanus).
INSERT INTO VACCINE_RECORD
(PatientID, CenterID, VaccineName, DoseNumber, BatchNo, GivenDate)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    1, 'Hepatitis B', 1, 'HB-2026-01', '2026-11-20'
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    2, 'Tetanus', 2, 'TT-2026-02', '2026-11-22'
),
(2, 1, 'Hepatitis B', 2, 'HB-2026-03', '2026-11-23'),
(3, 2, 'Tetanus', 1, 'TT-2026-04', '2026-11-24'),
(4, 3, 'Polio', 1, 'POL-2026-05', '2026-11-25'),
(5, 4, 'Influenza', 1, 'FLU-2026-06', '2026-11-26'),
(6, 5, 'Hepatitis B', 1, 'HB-2026-07', '2026-11-27'),
(7, 6, 'Tetanus', 2, 'TT-2026-08', '2026-11-28'),
(8, 7, 'Polio', 2, 'POL-2026-09', '2026-11-29'),
(9, 8, 'Influenza', 1, 'FLU-2026-10', '2026-11-30'),
(10, 9, 'Hepatitis B', 2, 'HB-2026-11', '2026-12-01'),
(11, 10, 'Tetanus', 1, 'TT-2026-12', '2026-12-02'),
(12, 11, 'Polio', 1, 'POL-2026-13', '2026-12-03'),
(13, 12, 'Influenza', 2, 'FLU-2026-14', '2026-12-04'),
(14, 13, 'Hepatitis B', 1, 'HB-2026-15', '2026-12-05'),
(15, 14, 'Tetanus', 2, 'TT-2026-16', '2026-12-06'),
(16, 15, 'Polio', 1, 'POL-2026-17', '2026-12-07'),
(17, 16, 'Influenza', 1, 'FLU-2026-18', '2026-12-08'),
(18, 17, 'Hepatitis B', 2, 'HB-2026-19', '2026-12-09'),
(19, 18, 'Tetanus', 1, 'TT-2026-20', '2026-12-10'),
(20, 19, 'Polio', 2, 'POL-2026-21', '2026-12-11'),
(21, 20, 'Influenza', 1, 'FLU-2026-22', '2026-12-12'),
(22, 21, 'Hepatitis B', 1, 'HB-2026-23', '2026-12-13'),
(23, 22, 'Tetanus', 2, 'TT-2026-24', '2026-12-14'),
(24, 23, 'Polio', 1, 'POL-2026-25', '2026-12-15'),
(25, 24, 'Influenza', 2, 'FLU-2026-26', '2026-12-16'),
(26, 25, 'Hepatitis B', 1, 'HB-2026-27', '2026-12-17'),
(27, 26, 'Tetanus', 1, 'TT-2026-28', '2026-12-18'),
(28, 27, 'Polio', 2, 'POL-2026-29', '2026-12-19'),
(29, 28, 'Influenza', 1, 'FLU-2026-30', '2026-12-20'),
(30, 29, 'Hepatitis B', 2, 'HB-2026-31', '2026-12-21'),
(31, 30, 'Tetanus', 1, 'TT-2026-32', '2026-12-22'),
(32, 31, 'Polio', 1, 'POL-2026-33', '2026-12-23'),
(33, 32, 'Influenza', 2, 'FLU-2026-34', '2026-12-24'),
(34, 33, 'Hepatitis B', 1, 'HB-2026-35', '2026-12-25'),
(35, 34, 'Tetanus', 2, 'TT-2026-36', '2026-12-26'),
(36, 35, 'Polio', 1, 'POL-2026-37', '2026-12-27'),
(37, 36, 'Influenza', 1, 'FLU-2026-38', '2026-12-28'),
(38, 37, 'Hepatitis B', 2, 'HB-2026-39', '2026-12-29'),
(39, 38, 'Tetanus', 1, 'TT-2026-40', '2026-12-30'),
(40, 39, 'Polio', 2, 'POL-2026-41', '2026-12-31'),
(41, 40, 'Influenza', 1, 'FLU-2027-42', '2027-01-01'),
(42, 41, 'Hepatitis B', 1, 'HB-2027-43', '2027-01-02'),
(43, 42, 'Tetanus', 2, 'TT-2027-44', '2027-01-03'),
(44, 43, 'Polio', 1, 'POL-2027-45', '2027-01-04'),
(45, 44, 'Influenza', 2, 'FLU-2027-46', '2027-01-05'),
(46, 45, 'Hepatitis B', 1, 'HB-2027-47', '2027-01-06'),
(47, 46, 'Tetanus', 1, 'TT-2027-48', '2027-01-07'),
(48, 47, 'Polio', 2, 'POL-2027-49', '2027-01-08'),
(49, 48, 'Influenza', 1, 'FLU-2027-50', '2027-01-09');
-- Display the vaccine records.
SELECT * FROM VACCINE_RECORD;

--FEEDBACK
-- Patients can rate a hospital or clinic from 1 to 5 stars and leave an
-- Optional comment. The review date is added automatically.
CREATE TABLE FEEDBACK
(
    FeedbackID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    CenterID INT,
    Stars INT CHECK (Stars BETWEEN 1 AND 5),
    Comment VARCHAR(500) NULL,
    ReviewDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (CenterID) REFERENCES HOSPITAL_CLINIC(CenterID)
);
--Insert sample records:
-- Sample patient feedback records with different star ratings.
INSERT INTO FEEDBACK
(PatientID, CenterID, Stars, Comment)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    1, 5, 'Good hospital service'
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    2, 4, 'Staff was helpful'
),
(2, 1, 5, 'Excellent medical service'),
(3, 2, 4, 'Clean and comfortable environment'),
(4, 3, 5, 'Friendly staff'),
(5, 4, 3, 'Service was satisfactory'),
(6, 5, 4, 'Good patient care'),
(7, 6, 5, 'Helpful doctors'),
(8, 7, 4, 'Quick appointment service'),
(9, 8, 3, 'Waiting time was long'),
(10, 9, 5, 'Excellent treatment'),
(11, 10, 4, 'Staff was cooperative'),
(12, 11, 5, 'Clean hospital'),
(13, 12, 3, 'Average experience'),
(14, 13, 4, 'Good consultation'),
(15, 14, 5, 'Very professional staff'),
(16, 15, 4, 'Satisfied with the service'),
(17, 16, 5, 'Doctors were helpful'),
(18, 17, 3, 'Could improve waiting time'),
(19, 18, 4, 'Good facilities'),
(20, 19, 5, 'Excellent patient support'),
(21, 20, 4, 'Well-managed clinic'),
(22, 21, 3, 'Average service'),
(23, 22, 5, 'Great experience'),
(24, 23, 4, 'Helpful medical team'),
(25, 24, 5, 'Good treatment'),
(26, 25, 4, 'Satisfied with the care');


 
--APPOINTMENT
-- This is the many-to-many link between patients and doctors: one patient can
-- See many doctors and one doctor sees many patients. Each booking also stores
-- The center, the date and time, and whether it is booked, done or cancelled.
CREATE TABLE APPOINTMENT
(
    AppointmentID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    CenterID INT,
    CheckupDate DATE NOT NULL,
    CheckupTime TIME NOT NULL,
    Status VARCHAR(20)
        CHECK (Status IN ('Booked','Done','Cancelled')),
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES DOCTOR(StaffID),
    FOREIGN KEY (CenterID) REFERENCES HOSPITAL_CLINIC(CenterID)
);
 
 
--Insert sample records:
-- Sample appointments with different dates and statuses.
INSERT INTO APPOINTMENT
(PatientID, DoctorID, CenterID, CheckupDate, CheckupTime, Status)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    1, '2026-12-05', '10:00:00', 'Booked'
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    2, '2026-12-06', '11:30:00', 'Done'
),
(2, 1, 1, '2026-12-07', '09:00:00', 'Booked'),
(3, 2, 2, '2026-12-07', '10:00:00', 'Done'),
(4, 3, 3, '2026-12-08', '11:00:00', 'Booked'),
(5, 4, 4, '2026-12-08', '12:00:00', 'Done'),
(6, 5, 5, '2026-12-09', '09:30:00', 'Booked'),
(7, 6, 6, '2026-12-09', '10:30:00', 'Booked'),
(8, 7, 7, '2026-12-10', '11:30:00', 'Done'),
(9, 8, 8, '2026-12-10', '12:30:00', 'Booked'),
(10, 9, 9, '2026-12-11', '09:00:00', 'Done'),
(11, 10, 10, '2026-12-11', '10:00:00', 'Booked'),
(12, 11, 11, '2026-12-12', '11:00:00', 'Booked'),
(13, 12, 12, '2026-12-12', '12:00:00', 'Done'),
(14, 13, 13, '2026-12-13', '09:30:00', 'Booked'),
(15, 14, 14, '2026-12-13', '10:30:00', 'Done'),
(16, 15, 15, '2026-12-14', '11:30:00', 'Booked'),
(17, 16, 16, '2026-12-14', '12:30:00', 'Booked'),
(18, 17, 17, '2026-12-15', '09:00:00', 'Done'),
(19, 18, 18, '2026-12-15', '10:00:00', 'Booked'),
(20, 19, 19, '2026-12-16', '11:00:00', 'Booked'),
(21, 20, 20, '2026-12-16', '12:00:00', 'Done'),
(22, 21, 21, '2026-12-17', '09:30:00', 'Booked'),
(23, 22, 22, '2026-12-17', '10:30:00', 'Done'),
(24, 23, 23, '2026-12-18', '11:30:00', 'Booked'),
(25, 24, 24, '2026-12-18', '12:30:00', 'Booked'),
(26, 25, 25, '2026-12-19', '09:00:00', 'Done'),
(27, 26, 26, '2026-12-19', '10:00:00', 'Booked'),
(28, 27, 27, '2026-12-20', '11:00:00', 'Booked'),
(29, 28, 28, '2026-12-20', '12:00:00', 'Done'),
(30, 29, 29, '2026-12-21', '09:30:00', 'Booked'),
(31, 30, 30, '2026-12-21', '10:30:00', 'Done'),
(32, 31, 31, '2026-12-22', '11:30:00', 'Booked'),
(33, 32, 32, '2026-12-22', '12:30:00', 'Booked'),
(34, 33, 33, '2026-12-23', '09:00:00', 'Done'),
(35, 34, 34, '2026-12-23', '10:00:00', 'Booked'),
(36, 35, 35, '2026-12-24', '11:00:00', 'Booked'),
(37, 36, 36, '2026-12-24', '12:00:00', 'Done'),
(38, 37, 37, '2026-12-25', '09:30:00', 'Booked'),
(39, 38, 38, '2026-12-25', '10:30:00', 'Done'),
(40, 39, 39, '2026-12-26', '11:30:00', 'Booked'),
(41, 40, 40, '2026-12-26', '12:30:00', 'Booked'),
(42, 41, 41, '2026-12-27', '09:00:00', 'Done'),
(43, 42, 42, '2026-12-27', '10:00:00', 'Booked'),
(44, 43, 43, '2026-12-28', '11:00:00', 'Booked'),
(45, 44, 44, '2026-12-28', '12:00:00', 'Done'),
(46, 45, 45, '2026-12-29', '09:30:00', 'Booked'),
(47, 46, 46, '2026-12-29', '10:30:00', 'Done'),
(48, 49, 47, '2026-12-30', '11:30:00', 'Booked'),
(49, 50, 48, '2026-12-30', '12:30:00', 'Booked');
 
 
-- Display the appointments.
SELECT * FROM APPOINTMENT;

 
 
--ADMISSION
-- When a patient is admitted to a hospital ward we record the ward, bed,
-- Admission time and the doctor in charge. DischargeDate stays NULL while the
-- Patient is still in the hospital and gets filled in at discharge.
CREATE TABLE ADMISSION
(
    AdmissionID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    HospitalID INT,
    DoctorID INT,
    WardName VARCHAR(50) NOT NULL,
    BedNo VARCHAR(15) NOT NULL,
    AdmitDate DATETIME NOT NULL,
    DischargeDate DATETIME NULL,
    FinalNotes VARCHAR(500) NULL,
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (HospitalID) REFERENCES HOSPITAL(CenterID),
    FOREIGN KEY (DoctorID) REFERENCES DOCTOR(StaffID)
);
 
 
--Insert sample records:
-- Two admissions: the first patient is still admitted (no discharge date yet),
-- The second one was discharged after an ICU stay.
INSERT INTO ADMISSION
(PatientID, HospitalID, DoctorID, WardName, BedNo, AdmitDate, DischargeDate, FinalNotes)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    1,
    (SELECT MIN(StaffID) FROM DOCTOR),
    'General Ward', 'B-101',
    '2026-11-25 09:00:00',
    NULL,
    NULL
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    2,
    (SELECT MIN(StaffID) FROM DOCTOR),
    'ICU', 'ICU-05',
    '2026-11-26 14:00:00',
    '2026-11-28 12:00:00',
    'Patient discharged after treatment'
),
(2, 1, 2, 'General Ward', 'B-102', '2026-11-27 09:00:00', '2026-11-29 11:00:00', 'Recovered after treatment'),
(3, 2, 3, 'ICU', 'ICU-06', '2026-11-28 10:00:00', NULL, NULL),
(5, 1, 4, 'Medical Ward', 'M-103', '2026-11-29 08:30:00', '2026-12-02 10:00:00', 'Condition improved'),
(7, 2, 5, 'General Ward', 'B-104', '2026-11-30 12:00:00', NULL, NULL),
(9, 5, 6, 'Surgical Ward', 'S-101', '2026-12-01 09:00:00', '2026-12-04 12:00:00', 'Surgery completed successfully'),
(11, 6, 7, 'General Ward', 'B-105', '2026-12-01 14:00:00', '2026-12-03 10:00:00', 'Discharged in stable condition'),
(13, 7, 8, 'ICU', 'ICU-07', '2026-12-02 08:00:00', NULL, NULL),
(15, 8, 9, 'Medical Ward', 'M-104', '2026-12-02 11:00:00', '2026-12-05 09:00:00', 'Treatment completed'),
(17, 9, 10, 'General Ward', 'B-106', '2026-12-03 10:00:00', NULL, NULL),
(19, 10, 11, 'Surgical Ward', 'S-102', '2026-12-03 13:00:00', '2026-12-06 11:00:00', 'Patient recovered'),
(21, 11, 12, 'General Ward', 'B-107', '2026-12-04 09:00:00', '2026-12-06 12:00:00', 'Discharged after observation'),
(23, 12, 13, 'ICU', 'ICU-08', '2026-12-04 15:00:00', NULL, NULL),
(25, 13, 14, 'Medical Ward', 'M-105', '2026-12-05 08:00:00', '2026-12-07 10:00:00', 'Condition stable'),
(27, 14, 15, 'General Ward', 'B-108', '2026-12-05 12:00:00', NULL, NULL),
(29, 15, 16, 'Surgical Ward', 'S-103', '2026-12-06 09:00:00', '2026-12-09 11:00:00', 'Post-surgery recovery completed'),
(31, 16, 17, 'General Ward', 'B-109', '2026-12-06 14:00:00', '2026-12-08 10:00:00', 'Discharged after treatment'),
(33, 17, 18, 'Medical Ward', 'M-106', '2026-12-07 10:00:00', NULL, NULL),
(35, 18, 19, 'ICU', 'ICU-09', '2026-12-07 13:00:00', '2026-12-10 12:00:00', 'Patient improved and discharged'),
(37, 19, 20, 'General Ward', 'B-110', '2026-12-08 08:00:00', '2026-12-10 09:00:00', 'Routine treatment completed'),
(39, 20, 21, 'Medical Ward', 'M-107', '2026-12-08 11:00:00', NULL, NULL),
(41, 21, 22, 'Surgical Ward', 'S-104', '2026-12-09 09:00:00', '2026-12-12 10:00:00', 'Surgery recovery successful'),
(43, 22, 23, 'General Ward', 'B-111', '2026-12-09 14:00:00', NULL, NULL),
(45, 23, 24, 'Medical Ward', 'M-108', '2026-12-10 10:00:00', '2026-12-12 12:00:00', 'Discharged in good condition'),
(47, 24, 25, 'ICU', 'ICU-10', '2026-12-10 15:00:00', NULL, NULL),
(49, 25, 26, 'General Ward', 'B-112', '2026-12-11 09:00:00', '2026-12-13 11:00:00', 'Treatment completed');
 
-- Display the admissions.
SELECT * FROM ADMISSION;

 
--FOOD_PLAN
-- Admitted patients can have a special diet (normal, sugar free, low salt or
-- Liquid) with a daily calorie limit and a list of foods to avoid.
-- It hangs off ADMISSION, because the diet only matters during a hospital stay.
CREATE TABLE FOOD_PLAN
(
    FoodPlanID INT IDENTITY(1,1) PRIMARY KEY,
    AdmissionID INT NOT NULL,
    MealType VARCHAR(40)
        CHECK (MealType IN ('Normal', 'SugarFree', 'LowSalt', 'Liquid')),
    DailyCalories INT NOT NULL CHECK (DailyCalories > 0),
    AvoidFoods VARCHAR(200) NULL,
    StartDate DATE NOT NULL,
 
    FOREIGN KEY (AdmissionID)
    REFERENCES ADMISSION(AdmissionID)
);
--Insert sample records:
-- One normal diet and one sugar-free diet, linked to the two admissions above.
INSERT INTO FOOD_PLAN
(AdmissionID, MealType, DailyCalories, AvoidFoods, StartDate)
VALUES
(1, 'Normal', 2000, 'None', '2026-11-29'),
(2, 'SugarFree', 1800, 'Sugar', '2026-11-29'),
(3, 'Normal', 2000, 'None', '2026-11-30'),
(4, 'SugarFree', 1800, 'Sugar, sweets', '2026-12-01'),
(5, 'LowSalt', 1900, 'Extra salt, pickles', '2026-12-01'),
(6, 'Normal', 2100, 'None', '2026-12-02'),
(7, 'Liquid', 1500, 'Solid foods', '2026-12-02'),
(8, 'SugarFree', 1800, 'Sugar, soft drinks', '2026-12-03'),
(9, 'Normal', 2000, 'None', '2026-12-03'),
(10, 'LowSalt', 1900, 'Extra salt', '2026-12-04'),
(11, 'Normal', 2200, 'None', '2026-12-04'),
(12, 'Liquid', 1600, 'Solid foods', '2026-12-05'),
(13, 'SugarFree', 1800, 'Sugar, desserts', '2026-12-05'),
(14, 'Normal', 2000, 'None', '2026-12-06'),
(15, 'LowSalt', 1900, 'Salted snacks', '2026-12-06'),
(16, 'Normal', 2100, 'None', '2026-12-07'),
(17, 'Liquid', 1500, 'Solid foods', '2026-12-07'),
(18, 'SugarFree', 1800, 'Sugar, sweets', '2026-12-08'),
(19, 'Normal', 2000, 'None', '2026-12-08'),
(20, 'LowSalt', 1900, 'Extra salt, chips', '2026-12-09'),
(21, 'Normal', 2200, 'None', '2026-12-09'),
(22, 'Liquid', 1600, 'Solid foods', '2026-12-10'),
(23, 'SugarFree', 1800, 'Sugar, desserts', '2026-12-10'),
(24, 'Normal', 2000, 'None', '2026-12-11'),
(25, 'LowSalt', 1900, 'Pickles, extra salt', '2026-12-11'),
(26, 'Normal', 2100, 'None', '2026-12-12'),
(27, 'Liquid', 1500, 'Solid foods', '2026-12-12');
-- Display the food plans.
SELECT * FROM FOOD_PLAN;

 
--OPERATION
-- Surgeries: who the patient is, which doctor is the surgeon, which hospital,
-- The name of the operation, the theater room and the scheduled time.
CREATE TABLE OPERATION
(
    OperationID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    SurgeonID INT,
    HospitalID INT,
    OperationName VARCHAR(120) NOT NULL,
    TheaterRoom VARCHAR(30) NOT NULL,
    OperationTime DATETIME NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (SurgeonID) REFERENCES DOCTOR(StaffID),
    FOREIGN KEY (HospitalID) REFERENCES HOSPITAL(CenterID)
);
 
 
--Insert sample records:
-- Two operations planned for the second week of December.
INSERT INTO OPERATION
(PatientID, SurgeonID, HospitalID, OperationName, TheaterRoom, OperationTime)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    1,
    'Appendix Operation',
    'OT-01',
    '2026-12-10 09:00:00'
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    2,
    'Minor Surgery',
    'OT-02',
    '2026-12-11 11:00:00'
),
(2, 5, 1, 'Gallbladder Surgery', 'OT-03', '2026-12-12 09:00:00'),
(5, 7, 2, 'Knee Surgery', 'OT-04', '2026-12-12 11:00:00'),
(7, 9, 5, 'Hernia Repair', 'OT-05', '2026-12-13 09:00:00'),
(9, 11, 6, 'Minor Surgery', 'OT-06', '2026-12-13 11:00:00'),
(11, 13, 7, 'Appendix Operation', 'OT-07', '2026-12-14 09:00:00'),
(13, 15, 8, 'Cataract Surgery', 'OT-08', '2026-12-14 11:00:00'),
(15, 17, 9, 'Fracture Repair', 'OT-09', '2026-12-15 09:00:00'),
(17, 19, 10, 'Dental Surgery', 'OT-10', '2026-12-15 11:00:00'),
(19, 21, 11, 'Hernia Repair', 'OT-11', '2026-12-16 09:00:00'),
(21, 23, 12, 'Gallbladder Surgery', 'OT-12', '2026-12-16 11:00:00'),
(23, 25, 13, 'Knee Surgery', 'OT-13', '2026-12-17 09:00:00'),
(25, 27, 14, 'Minor Surgery', 'OT-14', '2026-12-17 11:00:00'),
(27, 29, 15, 'Appendix Operation', 'OT-15', '2026-12-18 09:00:00'),
(29, 31, 16, 'Cataract Surgery', 'OT-16', '2026-12-18 11:00:00'),
(31, 33, 17, 'Fracture Repair', 'OT-17', '2026-12-19 09:00:00'),
(33, 35, 18, 'Dental Surgery', 'OT-18', '2026-12-19 11:00:00'),
(35, 37, 19, 'Hernia Repair', 'OT-19', '2026-12-20 09:00:00'),
(37, 39, 20, 'Gallbladder Surgery', 'OT-20', '2026-12-20 11:00:00'),
(39, 41, 21, 'Knee Surgery', 'OT-21', '2026-12-21 09:00:00'),
(41, 43, 22, 'Minor Surgery', 'OT-22', '2026-12-21 11:00:00'),
(43, 45, 23, 'Appendix Operation', 'OT-23', '2026-12-22 09:00:00'),
(45, 2, 24, 'Cataract Surgery', 'OT-24', '2026-12-22 11:00:00'),
(47, 4, 25, 'Fracture Repair', 'OT-25', '2026-12-23 09:00:00'),
(49, 6, 26, 'Dental Surgery', 'OT-26', '2026-12-23 11:00:00'),
(26, 8, 27, 'Hernia Repair', 'OT-27', '2026-12-24 09:00:00');
 
 
-- Display the operations.
SELECT * FROM OPERATION;
 
 
-- DIAGNOSIS
-- A diagnosis is what the doctor finds. It can come from an outpatient
-- Appointment or from a hospital admission, so both of those columns are
-- Optional (NULL). We store the ICD-10 disease code and the doctor's notes.
CREATE TABLE DIAGNOSIS
(
    DiagnosisID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentID INT NULL,
    AdmissionID INT NULL,
    DiseaseCode VARCHAR(15) NOT NULL,
    Notes VARCHAR(255) NOT NULL,
    DiagnosisDate DATE NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES DOCTOR(StaffID),
    FOREIGN KEY (AppointmentID) REFERENCES APPOINTMENT(AppointmentID),
    FOREIGN KEY (AdmissionID) REFERENCES ADMISSION(AdmissionID)
);
 
 
--Insert sample records:
-- The first diagnosis comes from an appointment, the second from a hospital
-- Admission, which is why one of the two links is NULL in each row.
INSERT INTO DIAGNOSIS
(PatientID, DoctorID, AppointmentID, AdmissionID, DiseaseCode, Notes, DiagnosisDate)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    (SELECT MIN(AppointmentID) FROM APPOINTMENT),
    NULL,
    'J06.9',
    'Acute upper respiratory infection',
    '2026-12-05'
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    NULL,
    (SELECT MIN(AdmissionID) FROM ADMISSION),
    'I10',
    'High blood pressure diagnosis',
    '2026-11-26'
),
(2, 2, 3, NULL, 'J06.9', 'Upper respiratory infection', '2026-12-07'),
(3, 3, NULL, 3, 'I10', 'High blood pressure', '2026-12-08'),
(4, 4, 5, NULL, 'E11.9', 'Type 2 diabetes', '2026-12-09'),
(5, 5, NULL, 4, 'J18.9', 'Respiratory infection', '2026-12-09'),
(6, 6, 7, NULL, 'M54.5', 'Lower back pain', '2026-12-10'),
(7, 7, NULL, 5, 'K29.7', 'Gastritis', '2026-12-10'),
(8, 8, 9, NULL, 'R50.9', 'Fever', '2026-12-11'),
(9, 9, NULL, 6, 'N39.0', 'Urinary tract infection', '2026-12-11'),
(10, 10, 11, NULL, 'J45.9', 'Asthma', '2026-12-12'),
(11, 11, NULL, 7, 'I10', 'Hypertension', '2026-12-12'),
(12, 12, 13, NULL, 'E78.5', 'High cholesterol', '2026-12-13'),
(13, 13, NULL, 8, 'K21.9', 'Acid reflux', '2026-12-13'),
(14, 14, 15, NULL, 'M25.5', 'Joint pain', '2026-12-14'),
(15, 15, NULL, 9, 'D64.9', 'Anemia', '2026-12-14'),
(16, 16, 17, NULL, 'J06.9', 'Common respiratory infection', '2026-12-15'),
(17, 17, NULL, 10, 'E11.9', 'Diabetes follow-up', '2026-12-15'),
(18, 18, 19, NULL, 'R51.9', 'Headache', '2026-12-16'),
(19, 19, NULL, 11, 'I10', 'Blood pressure monitoring', '2026-12-16'),
(20, 20, 21, NULL, 'L30.9', 'Skin condition', '2026-12-17'),
(21, 21, NULL, 12, 'K29.7', 'Stomach inflammation', '2026-12-17'),
(22, 22, 23, NULL, 'M54.5', 'Back pain assessment', '2026-12-18'),
(23, 23, NULL, 13, 'J18.9', 'Chest infection', '2026-12-18'),
(24, 24, 25, NULL, 'R50.9', 'Fever assessment', '2026-12-19'),
(25, 25, NULL, 14, 'N39.0', 'Urinary infection', '2026-12-19'),
(26, 26, 27, NULL, 'J45.9', 'Asthma assessment', '2026-12-20'),
(27, 27, NULL, 15, 'I10', 'Hypertension review', '2026-12-20'),
(28, 28, 29, NULL, 'E78.5', 'Cholesterol assessment', '2026-12-21'),
(29, 29, NULL, 16, 'K21.9', 'Acid reflux', '2026-12-21'),
(30, 30, 31, NULL, 'M25.5', 'Joint pain assessment', '2026-12-22'),
(31, 31, NULL, 17, 'D64.9', 'Anemia review', '2026-12-22'),
(32, 32, 33, NULL, 'J06.9', 'Respiratory infection', '2026-12-23'),
(33, 33, NULL, 18, 'E11.9', 'Diabetes assessment', '2026-12-23'),
(34, 34, 35, NULL, 'R51.9', 'Headache assessment', '2026-12-24'),
(35, 35, NULL, 19, 'I10', 'Blood pressure review', '2026-12-24'),
(36, 36, 37, NULL, 'L30.9', 'Skin condition assessment', '2026-12-25'),
(37, 37, NULL, 20, 'K29.7', 'Gastritis review', '2026-12-25'),
(38, 38, 39, NULL, 'M54.5', 'Back pain', '2026-12-26'),
(39, 39, NULL, 21, 'J18.9', 'Respiratory infection', '2026-12-26'),
(40, 40, 41, NULL, 'R50.9', 'Fever review', '2026-12-27'),
(41, 41, NULL, 22, 'N39.0', 'Urinary infection', '2026-12-27'),
(42, 42, 43, NULL, 'J45.9', 'Asthma review', '2026-12-28'),
(43, 43, NULL, 23, 'I10', 'Hypertension assessment', '2026-12-28'),
(44, 44, 45, NULL, 'E78.5', 'Cholesterol review', '2026-12-29'),
(45, 45, NULL, 24, 'K21.9', 'Acid reflux assessment', '2026-12-29'),
(46, 46, 47, NULL, 'M25.5', 'Joint pain', '2026-12-30'),
(47, 49, NULL, 25, 'D64.9', 'Anemia assessment', '2026-12-30'),
(48, 50, 49, NULL, 'J06.9', 'Respiratory infection', '2026-12-31'),
(49, 51, NULL, 26, 'E11.9', 'Diabetes review', '2026-12-31');
 
 
-- Display the diagnoses.
SELECT * FROM DIAGNOSIS;
SELECT PatientID, COUNT(*) AS DiagnosisCount
FROM DIAGNOSIS
GROUP BY PatientID
ORDER BY PatientID;
 
 
-- LAB_TEST
-- Tests ordered by a doctor for a patient. The result stays empty (NULL) until
-- The lab finishes, and the status switches from Pending to Ready.
CREATE TABLE LAB_TEST
(
    TestID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    TestName VARCHAR(100) NOT NULL,
    OrderDate DATE NOT NULL,
    Result VARCHAR(255) NULL,
    Status VARCHAR(20)
        CHECK (Status IN ('Pending','Ready')),
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES DOCTOR(StaffID)
);
 
 
--Insert sample records:
-- One finished test with a result and one still waiting for its report.
INSERT INTO LAB_TEST
(PatientID, DoctorID, TestName, OrderDate, Result, Status)
VALUES
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    'Blood CBC',
    '2026-12-05',
    'Normal results',
    'Ready'
),
(
    (SELECT MIN(PatientID) FROM PATIENT),
    (SELECT MIN(StaffID) FROM DOCTOR),
    'Sugar Test',
    '2026-12-06',
    NULL,
    'Pending'
),
(2, 2, 'Blood CBC', '2026-12-07', 'Normal results', 'Ready'),
(4, 3, 'Blood Sugar', '2026-12-07', NULL, 'Pending'),
(6, 4, 'Lipid Profile', '2026-12-08', 'Cholesterol slightly high', 'Ready'),
(8, 5, 'Liver Function Test', '2026-12-08', 'Normal results', 'Ready'),
(10, 6, 'Kidney Function Test', '2026-12-09', NULL, 'Pending'),
(12, 7, 'Urine Test', '2026-12-09', 'Normal results', 'Ready'),
(14, 8, 'Thyroid Test', '2026-12-10', 'Normal results', 'Ready'),
(16, 9, 'Blood CBC', '2026-12-10', NULL, 'Pending'),
(18, 10, 'Vitamin D Test', '2026-12-11', 'Vitamin D slightly low', 'Ready'),
(20, 11, 'HbA1c Test', '2026-12-11', 'Normal results', 'Ready'),
(22, 12, 'Lipid Profile', '2026-12-12', NULL, 'Pending'),
(24, 13, 'Liver Function Test', '2026-12-12', 'Normal results', 'Ready'),
(26, 14, 'Kidney Function Test', '2026-12-13', 'Normal results', 'Ready'),
(28, 15, 'Urine Test', '2026-12-13', NULL, 'Pending'),
(30, 16, 'Blood Sugar', '2026-12-14', 'Normal results', 'Ready'),
(32, 17, 'Thyroid Test', '2026-12-14', 'Normal results', 'Ready'),
(34, 18, 'Blood CBC', '2026-12-15', NULL, 'Pending'),
(36, 19, 'Vitamin D Test', '2026-12-15', 'Normal results', 'Ready'),
(38, 20, 'HbA1c Test', '2026-12-16', 'Normal results', 'Ready'),
(40, 21, 'Lipid Profile', '2026-12-16', NULL, 'Pending');
 
 
-- Display the lab tests.
SELECT * FROM LAB_TEST;
 
 
-- MEDICINE
-- A simple catalog of medicines: the generic (formula) name, the brand name
-- And the form it comes in (tablet, capsule, syrup and so on).
CREATE TABLE MEDICINE
(
    MedicineID INT IDENTITY(1,1) PRIMARY KEY,
    FormulaName VARCHAR(100) NOT NULL,
    BrandName VARCHAR(100) NOT NULL,
    MedicineForm VARCHAR(30) NOT NULL
);
 
 
--Insert sample records:
-- Three common medicines to use in the prescriptions.
INSERT INTO MEDICINE
(FormulaName, BrandName, MedicineForm)
VALUES
('Paracetamol', 'Panadol', 'Tablet'),
('Cetirizine', 'Zyrtec', 'Tablet'),
('Amoxicillin', 'Amoxil', 'Capsule'),
('Ibuprofen', 'Brufen', 'Tablet'),
('Omeprazole', 'Losec', 'Capsule'),
('Metformin', 'Glucophage', 'Tablet'),
('Aspirin', 'Disprin', 'Tablet'),
('Azithromycin', 'Zithromax', 'Tablet'),
('Diclofenac', 'Voltaren', 'Tablet'),
('Loratadine', 'Claritin', 'Tablet'),
('Montelukast', 'Singulair', 'Tablet'),
('Esomeprazole', 'Nexium', 'Capsule'),
('Calcium Carbonate', 'Caltrate', 'Tablet'),
('Vitamin C', 'Redoxon', 'Tablet'),
('Vitamin D3', 'D-Rise', 'Capsule'),
('Folic Acid', 'Folvite', 'Tablet'),
('Iron Sulfate', 'Fefol', 'Capsule'),
('Losartan', 'Cozaar', 'Tablet'),
('Amlodipine', 'Norvasc', 'Tablet'),
('Atorvastatin', 'Lipitor', 'Tablet'),
('Rosuvastatin', 'Crestor', 'Tablet'),
('Pantoprazole', 'Protonix', 'Tablet'),
('Domperidone', 'Motilium', 'Tablet'),
('Metronidazole', 'Flagyl', 'Tablet'),
('Ciprofloxacin', 'Cipro', 'Tablet'),
('Cephalexin', 'Keflex', 'Capsule'),
('Doxycycline', 'Vibramycin', 'Capsule'),
('Prednisolone', 'Deltacortril', 'Tablet'),
('Hydrocortisone', 'Cortef', 'Tablet'),
('Salbutamol', 'Ventolin', 'Inhaler'),
('Budesonide', 'Pulmicort', 'Inhaler'),
('Dextromethorphan', 'Benylin', 'Syrup'),
('Guaifenesin', 'Mucinex', 'Tablet'),
('Loperamide', 'Imodium', 'Capsule'),
('Lactulose', 'Duphalac', 'Syrup'),
('Ondansetron', 'Zofran', 'Tablet'),
('Meclizine', 'Bonine', 'Tablet'),
('Clotrimazole', 'Canesten', 'Cream'),
('Mupirocin', 'Bactroban', 'Ointment'),
('Ketoconazole', 'Nizoral', 'Cream'),
('Permethrin', 'Lyclear', 'Cream'),
('Artificial Tears', 'Refresh', 'Eye Drops'),
('Timolol', 'Timoptic', 'Eye Drops'),
('Chloramphenicol', 'Chloromycetin', 'Eye Drops'),
('Nystatin', 'Mycostatin', 'Suspension'),
('Ranitidine', 'Zantac', 'Tablet'),
('Furosemide', 'Lasix', 'Tablet'),
('Hydrochlorothiazide', 'Hydrodiuril', 'Tablet'),
('Bisoprolol', 'Concor', 'Tablet'),
('Levothyroxine', 'Eltroxin', 'Tablet');
 
 
-- Display the medicine list.
SELECT * FROM MEDICINE;
 
 
 --PRESCRIPTION
-- This is the three-way link in our design: one prescription ties together a
-- Doctor, a patient and a medicine (and the diagnosis it was written for),
-- Along with the dosage and the number of days to take it.
CREATE TABLE PRESCRIPTION
(
    PrescriptionID INT IDENTITY(1,1) PRIMARY KEY,
    DoctorID INT,
    PatientID INT,
    MedicineID INT,
    DiagnosisID INT,
    Dosage VARCHAR(50) NOT NULL,
    Days INT NOT NULL CHECK (Days > 0),
    GivenDate DATE NOT NULL,
    FOREIGN KEY (DoctorID) REFERENCES DOCTOR(StaffID),
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (MedicineID) REFERENCES MEDICINE(MedicineID),
    FOREIGN KEY (DiagnosisID) REFERENCES DIAGNOSIS(DiagnosisID)
);
 
 
--Insert sample records:
-- Two prescriptions. The first one uses the first medicine and first diagnosis
-- (MIN), the second one uses the last medicine and last diagnosis (MAX).
INSERT INTO PRESCRIPTION
(DoctorID, PatientID, MedicineID, DiagnosisID, Dosage, Days, GivenDate)
VALUES

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 1),
 1,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 1),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 1),
 '1 tablet once daily', 5, '2026-12-05'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 2),
 2,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 2),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 2),
 '1 capsule daily', 7, '2026-12-06'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 3),
 3,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 3),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 3),
 '1 tablet twice daily', 3, '2026-12-07'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 4),
 4,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 4),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 4),
 '1 tablet after meals', 5, '2026-12-08'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 5),
 5,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 5),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 5),
 '1 capsule twice daily', 7, '2026-12-09'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 6),
 6,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 6),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 6),
 '1 tablet daily', 3, '2026-12-10'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 7),
 7,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 7),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 7),
 '1 tablet twice daily', 5, '2026-12-11'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 8),
 8,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 8),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 8),
 '1 capsule daily', 7, '2026-12-12'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 9),
 9,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 9),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 9),
 '1 tablet after meals', 5, '2026-12-13'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 10),
 10,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 10),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 10),
 '1 tablet daily', 3, '2026-12-14'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 11),
 11,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 11),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 11),
 '1 capsule twice daily', 7, '2026-12-15'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 12),
 12,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 12),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 12),
 '1 tablet once daily', 5, '2026-12-16'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 13),
 13,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 13),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 13),
 '1 tablet twice daily', 3, '2026-12-17'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 14),
 14,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 14),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 14),
 '1 capsule daily', 5, '2026-12-18'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 15),
 15,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 15),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 15),
 '1 tablet after meals', 7, '2026-12-19'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 16),
 16,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 16),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 16),
 '1 tablet daily', 3, '2026-12-20'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 17),
 17,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 17),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 17),
 '1 capsule twice daily', 5, '2026-12-21'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 18),
 18,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 18),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 18),
 '1 tablet once daily', 7, '2026-12-22'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 19),
 19,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 19),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 19),
 '1 tablet twice daily', 5, '2026-12-23'),

((SELECT MIN(StaffID) FROM DOCTOR WHERE StaffID >= 20),
 20,
 (SELECT MIN(MedicineID) FROM MEDICINE WHERE MedicineID >= 20),
 (SELECT MIN(DiagnosisID) FROM DIAGNOSIS WHERE PatientID = 20),
 '1 capsule daily', 3, '2026-12-24');
 
 
-- Display the prescriptions.
SELECT * FROM PRESCRIPTION;
 
 
--CAR_ENTRY_LOG
-- Every car that enters a parking area gets logged here. PatientID is optional
-- Because the car might belong to a visitor and not a patient. ExitTime stays
-- NULL while the car is still inside, and the CHECK makes sure a car can't
-- Leave before it entered.
CREATE TABLE CAR_ENTRY_LOG
(
    LogID INT IDENTITY(1,1) PRIMARY KEY,
 
    ParkingID INT NOT NULL,
 
    PatientID INT NULL,
 
    CarNumber VARCHAR(20) NOT NULL,
 
    EntryTime DATETIME DEFAULT GETDATE(),
 
    ExitTime DATETIME NULL,
 
    FOREIGN KEY (ParkingID)
        REFERENCES PARKING(ParkingID),
 
    FOREIGN KEY (PatientID)
        REFERENCES PATIENT(PatientID),
 
    CHECK (ExitTime IS NULL OR ExitTime >= EntryTime)
);
 
--INSERT INTO CAR_ENTRY_LOG

INSERT INTO CAR_ENTRY_LOG
(ParkingID, PatientID, CarNumber, EntryTime, ExitTime)
VALUES
(
    (SELECT MIN(ParkingID) FROM PARKING),
    (SELECT MIN(PatientID) FROM PATIENT),
    'ICT-1234',
    '2026-11-29 09:00:00',
    NULL
),
((SELECT MIN(ParkingID) FROM PARKING), 2, 'ICT-2345',
 '2026-12-01 08:15:00', '2026-12-01 10:30:00'),

((SELECT MIN(ParkingID) FROM PARKING), 3, 'RWP-3456',
 '2026-12-01 09:00:00', NULL),

((SELECT MIN(ParkingID) FROM PARKING), 4, 'LEA-5678',
 '2026-12-01 10:00:00', '2026-12-01 12:15:00'),

((SELECT MIN(ParkingID) FROM PARKING), 5, 'ICT-6789',
 '2026-12-02 08:45:00', NULL),

((SELECT MIN(ParkingID) FROM PARKING), 6, 'ISB-8901',
 '2026-12-02 11:00:00', '2026-12-02 13:00:00');
 
--Second record: a visitor's vehicle.
-- This one has no PatientID, since the driver is just a visitor.
INSERT INTO CAR_ENTRY_LOG
(ParkingID, PatientID, CarNumber, EntryTime, ExitTime)
VALUES
(
    (SELECT MIN(ParkingID) FROM PARKING),
    NULL,
    'RWP-5678',
    '2026-11-29 10:30:00',
    NULL
);
INSERT INTO CAR_ENTRY_LOG
(ParkingID, PatientID, CarNumber, EntryTime, ExitTime)
VALUES
((SELECT MIN(ParkingID) FROM PARKING), NULL, 'ISB-4567',
 '2026-12-01 09:30:00', '2026-12-01 11:00:00'),

((SELECT MIN(ParkingID) FROM PARKING), NULL, 'RWP-7890',
 '2026-12-02 09:20:00', '2026-12-02 10:45:00'),

((SELECT MIN(ParkingID) FROM PARKING), NULL, 'LEA-1235',
 '2026-12-03 10:15:00', '2026-12-03 11:30:00'),

((SELECT MIN(ParkingID) FROM PARKING), NULL, 'ICT-3456',
 '2026-12-04 08:30:00', NULL),

((SELECT MIN(ParkingID) FROM PARKING), NULL, 'RWP-4567',
 '2026-12-04 12:00:00', '2026-12-04 14:00:00');
 
-- Display the car entries.
SELECT * FROM CAR_ENTRY_LOG;
 
 
 
--TRANSFER table
-- Used when a patient is shifted from one hospital to another. Both the
-- Sending and the receiving hospital point to HOSPITAL, and the ambulance used
-- Is optional (NULL) because not every transfer needs one.
CREATE TABLE TRANSFER
(
    TransferID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL,
    FromHospitalID INT NOT NULL,
    ToHospitalID INT NOT NULL,
    AmbulanceID INT NULL,
    Reason VARCHAR(255) NOT NULL,
    TransferTime DATETIME DEFAULT GETDATE(),
 
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (FromHospitalID) REFERENCES HOSPITAL(CenterID),
    FOREIGN KEY (ToHospitalID) REFERENCES HOSPITAL(CenterID),
    FOREIGN KEY (AmbulanceID) REFERENCES AMBULANCE(AmbulanceID)
);
--Sample records for TRANSFER
-- Sample transfers between hospitals for emergency and specialist care.
INSERT INTO TRANSFER
(PatientID, FromHospitalID, ToHospitalID, AmbulanceID, Reason)
VALUES
(1, 1, 2, NULL, 'Emergency'),
(1, 2, 1, NULL, 'Specialist Treatment'),
(2, 1, 2, NULL, 'Emergency Care'),
(3, 2, 5, NULL, 'Advanced Treatment'),
(4, 5, 6, NULL, 'Specialist Consultation'),
(5, 6, 7, NULL, 'Critical Care'),
(6, 7, 8, NULL, 'Medical Examination'),
(7, 8, 9, NULL, 'Emergency Surgery'),
(8, 9, 10, NULL, 'Specialist Treatment'),
(9, 10, 11, NULL, 'ICU Admission'),
(10, 11, 12, NULL, 'Further Diagnosis'),
(11, 12, 13, NULL, 'Advanced Medical Facilities');
-- Display the transfer records.
SELECT * FROM TRANSFER;
 
 
 
--CITY_ACCESS_LOG table
-- A security trail: whenever a staff member opens a patient's file from a
-- Different city than the patient's home city, we record who did it, from where
-- (including the computer's IP address) and the reason for the access.
CREATE TABLE CITY_ACCESS_LOG
(
    AccessID INT IDENTITY(1,1) PRIMARY KEY,
    StaffID INT NOT NULL,
    PatientID INT NOT NULL,
    FromCity VARCHAR(50) NOT NULL,
    PatientHomeCity VARCHAR(50) NOT NULL,
    AccessTime DATETIME DEFAULT GETDATE(),
    ComputerIP VARCHAR(45) NOT NULL,
    Reason VARCHAR(100)
        CHECK (Reason IN ('Emergency', 'Referral', 'FollowUp')),
 
    FOREIGN KEY (StaffID) REFERENCES STAFF(StaffID),
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID)
);
 
--Sample records for CITY_ACCESS_LOG
-- Sample access records showing a doctor accessing a patient file from another city.
-- The access reasons follow the permitted values in the table constraint.
INSERT INTO CITY_ACCESS_LOG
(StaffID, PatientID, FromCity, PatientHomeCity, ComputerIP, Reason)
VALUES
(2, 1, 'Islamabad', 'Rawalpindi', '192.168.1.10', 'Emergency'),
(2, 1, 'Islamabad', 'Rawalpindi', '192.168.1.11', 'FollowUp'),
(5, 2, 'Islamabad', 'Lahore', '192.168.1.12', 'Emergency'),
(6, 3, 'Rawalpindi', 'Peshawar', '192.168.1.13', 'FollowUp'),
(7, 4, 'Islamabad', 'Karachi', '192.168.1.14', 'Referral'),
(8, 5, 'Lahore', 'Islamabad', '192.168.1.15', 'FollowUp'),
(9, 6, 'Peshawar', 'Quetta', '192.168.1.16', 'Emergency'),
(10, 7, 'Rawalpindi', 'Multan', '192.168.1.17', 'Referral'),
(11, 8, 'Islamabad', 'Faisalabad', '192.168.1.18', 'FollowUp'),
(12, 9, 'Karachi', 'Islamabad', '192.168.1.19', 'Emergency'),
(13, 10, 'Lahore', 'Rawalpindi', '192.168.1.20', 'Referral'),
(14, 11, 'Islamabad', 'Sialkot', '192.168.1.21', 'Emergency');
-- Display the recorded patient access log entries.
SELECT * FROM CITY_ACCESS_LOG;


-- Data inside every table automatically

USE NationalHealthcareDB;
GO

DECLARE @TableName NVARCHAR(256);
DECLARE @SQL NVARCHAR(MAX);

DECLARE TableCursor CURSOR FAST_FORWARD FOR
SELECT QUOTENAME(SCHEMA_NAME(schema_id)) + '.' + QUOTENAME(name)
FROM sys.tables
WHERE is_ms_shipped = 0
ORDER BY name;

OPEN TableCursor;

FETCH NEXT FROM TableCursor INTO @TableName;

WHILE @@FETCH_STATUS = 0
BEGIN
    SET @SQL = 'SELECT * FROM ' + @TableName;

    PRINT @TableName;

    EXEC sp_executesql @SQL;

    FETCH NEXT FROM TableCursor INTO @TableName;
END;

CLOSE TableCursor;
DEALLOCATE TableCursor;




--Total patients
SELECT COUNT(*) AS TotalPatients
FROM PATIENT;


--Total doctors
SELECT COUNT(*) AS TotalDoctors
FROM DOCTOR;


--Total hospitals
SELECT COUNT(*) AS TotalHospitals
FROM HOSPITAL;


--Total appointments
SELECT COUNT(*) AS TotalAppointments
FROM APPOINTMENT;


--Total admissions
SELECT COUNT(*) AS TotalAdmissions
FROM ADMISSION;


-- Patient management
--Display all patients
SELECT *
FROM PATIENT
ORDER BY PatientID;


--Search for a specific patient
SELECT *
FROM PATIENT
WHERE PatientID = 5;

-- Doctor management
--Display doctors
SELECT *
FROM DOCTOR;


--Display doctors with their staff details
SELECT D.StaffID, S.*
FROM DOCTOR D
INNER JOIN STAFF S
ON D.StaffID = S.StaffID;


-- Appointment management
--Display appointments with patient and doctor IDs
SELECT *
FROM APPOINTMENT
ORDER BY CheckupDate;


--Display appointments with patient names
SELECT A.AppointmentID, A.PatientID,
       P. FullName, A.DoctorID,
       A.CheckupDate, A.CheckupTime, A.Status
FROM APPOINTMENT A
INNER JOIN PATIENT P
ON A.PatientID = P.PatientID;


--Filter appointments by status
SELECT *
FROM APPOINTMENT
WHERE Status = 'Scheduled';

-- Admission management
--Display admitted patients
SELECT A.AdmissionID, A.PatientID,
       P. FullName, A.HospitalID,
       A.WardName, A.BedNo,
       A.AdmitDate, A.DischargeDate
FROM ADMISSION A
INNER JOIN PATIENT P
ON A.PatientID = P.PatientID;


--Show patients who have not been discharged
SELECT *
FROM ADMISSION
WHERE DischargeDate IS NULL;


-- Prescription and medicine management
--Display prescriptions with medicine details
SELECT PR.PrescriptionID,
       PR.PatientID,
       PR.DoctorID,
       M.FormulaName,
       M.BrandName,
       PR.Dosage,
       PR.Days,
       PR.GivenDate
FROM PRESCRIPTION PR
INNER JOIN MEDICINE M
ON PR.MedicineID = M.MedicineID;


--Search for a particular medicine
SELECT *
FROM MEDICINE
WHERE FormulaName LIKE '%Paracetamol%';

-- Laboratory test management
--Display all laboratory tests
SELECT *
FROM LAB_TEST;


--Show pending tests
SELECT *
FROM LAB_TEST
WHERE Status = 'Pending';


--Count tests by status
SELECT Status, COUNT(*) AS TotalTests
FROM LAB_TEST
GROUP BY Status;


-- Reports and analytics


--Patients per hospital
SELECT HospitalID, COUNT(*) AS TotalAdmissions
FROM ADMISSION
GROUP BY HospitalID;


--Total feedback by rating
SELECT Stars, COUNT(*) AS TotalReviews
FROM FEEDBACK
GROUP BY Stars
ORDER BY Stars;


--Hospital transfers
SELECT FromHospitalID, ToHospitalID,
       COUNT(*) AS TotalTransfers
FROM TRANSFER
GROUP BY FromHospitalID, ToHospitalID;


--Average patient feedback
SELECT AVG(CAST(Stars AS DECIMAL(5,2))) AS AverageRating
FROM FEEDBACK;


-- Show the patient list in a clear order, starting with the first registered patient.
SELECT PatientID, FullName, DOB, Gender, BloodGroup
FROM PATIENT
ORDER BY PatientID;

-- Find a patient by part of their name. Change the word inside the LIKE pattern when needed.
SELECT PatientID, FullName, DOB, Gender, BloodGroup
FROM PATIENT
WHERE FullName LIKE '%Ahmed%';

-- Show appointments that are already booked. The status values follow the table's CHECK constraint.
SELECT AppointmentID, PatientID, DoctorID, CenterID, CheckupDate, CheckupTime, Status
FROM APPOINTMENT
WHERE Status = 'Booked'
ORDER BY CheckupDate, CheckupTime;

-- Find healthcare centers in Islamabad, including both hospitals and clinics.
SELECT CenterID, CenterName, SectorType, City, Province
FROM HOSPITAL_CLINIC
WHERE City = 'Islamabad'
ORDER BY CenterName;




-- Show each appointment with the patient's name, doctor's name and center name.
SELECT
    A.AppointmentID,
    P.FullName AS PatientName,
    DS.FullName AS DoctorName,
    D.Specialty,
    HC.CenterName,
    A.CheckupDate,
    A.CheckupTime,
    A.Status
FROM APPOINTMENT A
INNER JOIN PATIENT P
    ON A.PatientID = P.PatientID
INNER JOIN DOCTOR D
    ON A.DoctorID = D.StaffID
INNER JOIN STAFF DS
    ON D.StaffID = DS.StaffID
INNER JOIN HOSPITAL_CLINIC HC
    ON A.CenterID = HC.CenterID
ORDER BY A.CheckupDate;

-- Show the diagnosis recorded for each patient and the doctor who entered it.
SELECT
    P.PatientID,
    P.FullName AS PatientName,
    DG.DiagnosisID,
    DG.DiseaseCode,
    DG.Notes,
    DS.FullName AS DoctorName,
    DG.DiagnosisDate
FROM DIAGNOSIS DG
INNER JOIN PATIENT P
    ON DG.PatientID = P.PatientID
INNER JOIN DOCTOR D
    ON DG.DoctorID = D.StaffID
INNER JOIN STAFF DS
    ON D.StaffID = DS.StaffID
ORDER BY DG.DiagnosisDate;

-- Show each prescription with the patient's name and the medicine's generic and brand names.
SELECT
    PR.PrescriptionID,
    P.FullName AS PatientName,
    DS.FullName AS DoctorName,
    M.FormulaName,
    M.BrandName,
    PR.Dosage,
    PR.Days,
    PR.GivenDate
FROM PRESCRIPTION PR
INNER JOIN PATIENT P
    ON PR.PatientID = P.PatientID
INNER JOIN DOCTOR D
    ON PR.DoctorID = D.StaffID
INNER JOIN STAFF DS
    ON D.StaffID = DS.StaffID
INNER JOIN MEDICINE M
    ON PR.MedicineID = M.MedicineID
ORDER BY PR.GivenDate;

-- Show admitted patients with the hospital where each admission was recorded.
SELECT
    A.AdmissionID,
    P.FullName AS PatientName,
    HC.CenterName AS HospitalName,
    DS.FullName AS AttendingDoctor,
    A.WardName,
    A.BedNo,
    A.AdmitDate,
    A.DischargeDate
FROM ADMISSION A
INNER JOIN PATIENT P
    ON A.PatientID = P.PatientID
INNER JOIN HOSPITAL H
    ON A.HospitalID = H.CenterID
INNER JOIN HOSPITAL_CLINIC HC
    ON H.CenterID = HC.CenterID
INNER JOIN DOCTOR D
    ON A.DoctorID = D.StaffID
INNER JOIN STAFF DS
    ON D.StaffID = DS.StaffID
ORDER BY A.AdmitDate;

-- Show laboratory test details together with the patient and ordering doctor's names.
SELECT
    L.TestID,
    P.FullName AS PatientName,
    DS.FullName AS DoctorName,
    L.TestName,
    L.OrderDate,
    L.Result,
    L.Status
FROM LAB_TEST L
INNER JOIN PATIENT P
    ON L.PatientID = P.PatientID
INNER JOIN DOCTOR D
    ON L.DoctorID = D.StaffID
INNER JOIN STAFF DS
    ON D.StaffID = DS.StaffID
ORDER BY L.OrderDate;

-- Show each department with the name and city of the center it belongs to.
SELECT
    HC.CenterName,
    HC.City,
    D.DeptNo,
    D.DeptName,
    D.FloorNo
FROM DEPARTMENT D
INNER JOIN HOSPITAL_CLINIC HC
    ON D.CenterID = HC.CenterID
ORDER BY HC.CenterName, D.DeptName;

-- Show staff members with their department and workplace details.
SELECT
    S.StaffID,
    S.FullName AS StaffName,
    D.DeptName,
    HC.CenterName,
    HC.City,
    S.JoinDate,
    S.Salary
FROM STAFF S
INNER JOIN DEPARTMENT D
    ON S.CenterID = D.CenterID
   AND S.DeptNo = D.DeptNo
INNER JOIN HOSPITAL_CLINIC HC
    ON S.CenterID = HC.CenterID
ORDER BY S.FullName;

-- Show patient transfers with the names of the sending and receiving hospitals.
SELECT
    T.TransferID,
    P.FullName AS PatientName,
    FromHC.CenterName AS FromHospital,
    ToHC.CenterName AS ToHospital,
    T.Reason,
    T.TransferTime
FROM TRANSFER T
INNER JOIN PATIENT P
    ON T.PatientID = P.PatientID
INNER JOIN HOSPITAL FromH
    ON T.FromHospitalID = FromH.CenterID
INNER JOIN HOSPITAL_CLINIC FromHC
    ON FromH.CenterID = FromHC.CenterID
INNER JOIN HOSPITAL ToH
    ON T.ToHospitalID = ToH.CenterID
INNER JOIN HOSPITAL_CLINIC ToHC
    ON ToH.CenterID = ToHC.CenterID
ORDER BY T.TransferTime;


/* 11.3 LEFT JOIN QUERIES
   LEFT JOIN keeps every row from the first table, even when the related
   table does not have a matching record.
*/

-- Keep every patient in the result, even if no diagnosis has been recorded yet.
SELECT
    P.PatientID,
    P.FullName AS PatientName,
    DG.DiagnosisID,
    DG.DiseaseCode,
    DG.DiagnosisDate
FROM PATIENT P
LEFT JOIN DIAGNOSIS DG
    ON P.PatientID = DG.PatientID
ORDER BY P.PatientID;

-- Keep every patient in the result and show appointment details where available.
SELECT
    P.PatientID,
    P.FullName AS PatientName,
    A.AppointmentID,
    A.CheckupDate,
    A.CheckupTime,
    A.Status
FROM PATIENT P
LEFT JOIN APPOINTMENT A
    ON P.PatientID = A.PatientID
ORDER BY P.PatientID, A.CheckupDate;




-- List every hospital or clinic, including centers that have no hospital subtype row.
SELECT
    HC.CenterID,
    HC.CenterName,
    HC.City,
    H.TotalBeds,
    H.HasEmergency,
    H.TraumaLevel
FROM HOSPITAL H
RIGHT JOIN HOSPITAL_CLINIC HC
    ON H.CenterID = HC.CenterID
ORDER BY HC.CenterID;




-- Find patients who do not have any appointment recorded.
SELECT
    P.PatientID,
    P.FullName
FROM PATIENT P
LEFT JOIN APPOINTMENT A
    ON P.PatientID = A.PatientID
WHERE A.AppointmentID IS NULL;

-- Find patients who do not have any prescription recorded.
SELECT
    P.PatientID,
    P.FullName
FROM PATIENT P
LEFT JOIN PRESCRIPTION PR
    ON P.PatientID = PR.PatientID
WHERE PR.PrescriptionID IS NULL;




-- Compare the hospital and clinic subtype rows for all healthcare centers.
SELECT
    HC.CenterID,
    HC.CenterName,
    H.TotalBeds,
    H.HasEmergency,
    C.OpenHours,
    C.WalkInAllowed,
    C.RoomCount
FROM HOSPITAL H
FULL OUTER JOIN CLINIC C
    ON H.CenterID = C.CenterID
INNER JOIN HOSPITAL_CLINIC HC
    ON HC.CenterID = COALESCE(H.CenterID, C.CenterID)
ORDER BY HC.CenterID;




-- Display a small sample of possible doctor and department combinations.
SELECT TOP 20
    DS.FullName AS DoctorName,
    D.Specialty,
    DP.DeptName AS DepartmentName
FROM DOCTOR D
INNER JOIN STAFF DS
    ON D.StaffID = DS.StaffID
CROSS JOIN DEPARTMENT DP
ORDER BY DS.FullName, DP.DeptName;




-- Show each staff member alongside their supervisor. Staff without a supervisor stay visible.
SELECT
    Employee.StaffID,
    Employee.FullName AS EmployeeName,
    Supervisor.FullName AS SupervisorName
FROM STAFF Employee
LEFT JOIN STAFF Supervisor
    ON Employee.SupervisorID = Supervisor.StaffID
ORDER BY Employee.StaffID;




-- Find doctors whose checkup fee is higher than the average fee of all doctors.
SELECT
    S.StaffID,
    S.FullName AS DoctorName,
    D.Specialty,
    D.CheckupFee
FROM DOCTOR D
INNER JOIN STAFF S
    ON D.StaffID = S.StaffID
WHERE D.CheckupFee >
(
    SELECT AVG(CheckupFee)
    FROM DOCTOR
);

-- Find patients who have at least one appointment at a center in Islamabad.
SELECT
    PatientID,
    FullName
FROM PATIENT
WHERE PatientID IN
(
    SELECT A.PatientID
    FROM APPOINTMENT A
    INNER JOIN HOSPITAL_CLINIC HC
        ON A.CenterID = HC.CenterID
    WHERE HC.City = 'Islamabad'
);

-- Find patients who have no prescriptions, using the NOT IN method from the subquery lab.
SELECT
    PatientID,
    FullName
FROM PATIENT
WHERE PatientID NOT IN
(
    SELECT PatientID
    FROM PRESCRIPTION
    WHERE PatientID IS NOT NULL
);

-- Find the doctor or doctors with the highest checkup fee.
SELECT
    S.StaffID,
    S.FullName AS DoctorName,
    D.Specialty,
    D.CheckupFee
FROM DOCTOR D
INNER JOIN STAFF S
    ON D.StaffID = S.StaffID
WHERE D.CheckupFee =
(
    SELECT MAX(CheckupFee)
    FROM DOCTOR
);



-- Count how many patients are registered at each blood group.
SELECT
    BloodGroup,
    COUNT(*) AS TotalPatients
FROM PATIENT
GROUP BY BloodGroup
ORDER BY BloodGroup;

-- Count admissions for each hospital and include the hospital's name.
SELECT
    HC.CenterName AS HospitalName,
    COUNT(A.AdmissionID) AS TotalAdmissions
FROM HOSPITAL H
INNER JOIN HOSPITAL_CLINIC HC
    ON H.CenterID = HC.CenterID
LEFT JOIN ADMISSION A
    ON H.CenterID = A.HospitalID
GROUP BY HC.CenterID, HC.CenterName
ORDER BY TotalAdmissions DESC;

-- Show how many laboratory tests are waiting and how many reports are ready.
SELECT
    Status,
    COUNT(*) AS TotalTests
FROM LAB_TEST
GROUP BY Status;

-- Calculate the average star rating received by each healthcare center.
SELECT
    HC.CenterID,
    HC.CenterName,
    AVG(CAST(F.Stars AS DECIMAL(5,2))) AS AverageRating,
    COUNT(F.FeedbackID) AS TotalReviews
FROM HOSPITAL_CLINIC HC
LEFT JOIN FEEDBACK F
    ON HC.CenterID = F.CenterID
GROUP BY HC.CenterID, HC.CenterName
ORDER BY HC.CenterName;

-- Show the number of transfers handled by each hospital as the sending hospital.
SELECT
    HC.CenterName AS FromHospital,
    COUNT(T.TransferID) AS TransfersSent
FROM HOSPITAL H
INNER JOIN HOSPITAL_CLINIC HC
    ON H.CenterID = HC.CenterID
LEFT JOIN TRANSFER T
    ON H.CenterID = T.FromHospitalID
GROUP BY HC.CenterID, HC.CenterName
ORDER BY TransfersSent DESC;

-- Show how many staff members work in each department at each center.
SELECT
    HC.CenterName,
    D.DeptName,
    COUNT(S.StaffID) AS TotalStaff
FROM DEPARTMENT D
INNER JOIN HOSPITAL_CLINIC HC
    ON D.CenterID = HC.CenterID
LEFT JOIN STAFF S
    ON D.CenterID = S.CenterID
   AND D.DeptNo = S.DeptNo
GROUP BY HC.CenterName, D.DeptName
ORDER BY HC.CenterName, D.DeptName;

-- Show the number of vehicles currently recorded as still inside each parking area.
SELECT
    P.ParkingID,
    HC.CenterName,
    P.AreaName,
    COUNT(C.LogID) AS VehiclesStillParked
FROM PARKING P
INNER JOIN HOSPITAL_CLINIC HC
    ON P.CenterID = HC.CenterID
LEFT JOIN CAR_ENTRY_LOG C
    ON P.ParkingID = C.ParkingID
   AND C.ExitTime IS NULL
GROUP BY P.ParkingID, HC.CenterName, P.AreaName
ORDER BY HC.CenterName, P.AreaName;

-- Show the available blood stock for each hospital and blood group.
SELECT
    HC.CenterName AS HospitalName,
    B.BloodGroup,
    SUM(B.BagsAvailable) AS TotalBagsAvailable
FROM BLOOD_BANK B
INNER JOIN HOSPITAL H
    ON B.HospitalID = H.CenterID
INNER JOIN HOSPITAL_CLINIC HC
    ON H.CenterID = HC.CenterID
GROUP BY HC.CenterName, B.BloodGroup
ORDER BY HC.CenterName, B.BloodGroup;

-- Show the count of machines in each condition at every healthcare center.
SELECT
    HC.CenterName,
    M.ConditionStatus,
    COUNT(M.MachineID) AS TotalMachines
FROM HOSPITAL_CLINIC HC
LEFT JOIN MACHINE M
    ON HC.CenterID = M.CenterID
GROUP BY HC.CenterName, M.ConditionStatus
ORDER BY HC.CenterName, M.ConditionStatus;

-- Show total medical waste collected by type at each center.
SELECT
    HC.CenterName,
    W.WasteType,
    SUM(W.WeightKg) AS TotalWeightKg
FROM WASTE_LOG W
INNER JOIN HOSPITAL_CLINIC HC
    ON W.CenterID = HC.CenterID
GROUP BY HC.CenterName, W.WasteType
ORDER BY HC.CenterName, W.WasteType;

-- Show the total number of appointments for each doctor.
SELECT
    S.FullName AS DoctorName,
    D.Specialty,
    COUNT(A.AppointmentID) AS TotalAppointments
FROM DOCTOR D
INNER JOIN STAFF S
    ON D.StaffID = S.StaffID
LEFT JOIN APPOINTMENT A
    ON D.StaffID = A.DoctorID
GROUP BY D.StaffID, S.FullName, D.Specialty
ORDER BY TotalAppointments DESC;

-- Display record counts for the main project tables.
SELECT 'Patients' AS RecordType, COUNT(*) AS TotalRecords FROM PATIENT
UNION ALL
SELECT 'Doctors', COUNT(*) FROM DOCTOR
UNION ALL
SELECT 'Hospitals', COUNT(*) FROM HOSPITAL
UNION ALL
SELECT 'Clinics', COUNT(*) FROM CLINIC
UNION ALL
SELECT 'Appointments', COUNT(*) FROM APPOINTMENT
UNION ALL
SELECT 'Admissions', COUNT(*) FROM ADMISSION
UNION ALL
SELECT 'Diagnoses', COUNT(*) FROM DIAGNOSIS
UNION ALL
SELECT 'Prescriptions', COUNT(*) FROM PRESCRIPTION
UNION ALL
SELECT 'Laboratory Tests', COUNT(*) FROM LAB_TEST;

-- End of the additional project queries.
