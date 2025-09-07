CREATE DATABASE Hospital;
USE Hospital;

-- Patient Table
CREATE TABLE Patient(
pId INT PRIMARY KEY,
pName VARCHAR(25) NOT NULL,
pPhone VARCHAR(25) UNIQUE,
pAddress VARCHAR(25),
pDisease VARCHAR(20),
pAppointmentDate DATE
);
INSERT INTO Patient(pID,pName,pPhone,pAddress,pDisease,pAppointmentDate) VALUES(21,"Asmitha","7013079617","Delhi","Diabetics",'2025-08-11'),
                                                              (22,"Sudheer","7569729034","Noida","Fever",'2025-08-13'),
                                                              (23,"Karthika","7569246842","Agra","Diarrhea",'2025-08-14'),
                                                              (24,"Swapna","9912326580","Greater Noida","PCOD",'2025-09-05'),
                                                              (25,"Madhuri","6789054321","Lucknow","Typhoid",'2025-09-06');
SELECT * FROM Patient;

-- Doctor Table
CREATE TABLE Doctor(
dId INT PRIMARY KEY,
dName VARCHAR(25) NOT NULL,
dPhone VARCHAR(25) UNIQUE,
patId INT,
CONSTRAINT fk_DoctorId FOREIGN KEY(patId)
REFERENCES Patient(pId)
);

INSERT INTO Doctor(dId,dName,dPhone,patId) VALUES(31,"Bharath","8907652341",22),
                                                 (32,"Tejaswini","743289012",24),
                                                 (33,"Kamal","8901236789",21),
                                                 (34,"Esha","8902346789",25),
                                                 (35,"Tara","7890234590",23);
                                                 
-- To know the details of patient and doctor Management wants to looks for it
SELECT d.dId,d.dName,p.pId,p.pName,p.pDisease FROM Doctor AS d
RIGHT JOIN Patient AS p
ON p.pId=d.patId;

-- Management Table to know patient payment history
CREATE TABLE Management(
receptionistId INT,
receptionist VARCHAR(25) NOT NULL,
patientId INT,
apppointmentBill DOUBLE DEFAULT(500.75),
medBill DOUBLE,
icuBill DOUBLE,
testBill DOUBLE,
CONSTRAINT fk_DoctorId1 FOREIGN KEY(patientId)
REFERENCES Patient(pId)
);

INSERT INTO Management(receptionistId,receptionist,patientId,medBill,icuBill,testBill) VALUES(41,"Lara",21,1200.87,0.00,1500.27),
                                                                                             (41,"Lara",22,789.76,1200.78,2100.87),
																							 (42,"Tina",23,890.78,0.00,789.67),
                                                                                             (42,"Tina",24,980.78,0.00,1806.89),
                                                                                             (41,"Lara",25,345.89,789.56,2100.78);

SELECT * FROM Management;

-- Patient Total Bill from the Management and sorted in ascending order from patientName
SELECT p.pName,p.pId, m.apppointmentBill + m.medBill + m.icuBill + m.testBill AS totalBill FROM Patient AS p
INNER JOIN Management AS m
ON p.pId=m.patientId ORDER BY p.pName; 

CREATE TABLE PaymentDetails(
pId INT PRIMARY KEY,
paymentStatus VARCHAR(10),
paymentMode VARCHAR(25),
paymentDate DATE
);

INSERT INTO PaymentDetails(pId,paymentStatus,paymentMode,paymentDate) VALUES(21,"Yes","Cash",'2025-08-21'),
                                                                            (22,"No",NULL,NULL),
                                                                            (23,"Yes","UPI",'2025-09-04'),
                                                                            (24,"No",NULL,NULL),
                                                                            (25,"Yes","NetBanking",'2025-08-24');
 -- Getting the payment done patient details and mentioning nextschedule date                                                                          
SELECT a.pId,a.pName,d.dId,d.dName, a.pDisease, a.paymentDate, a.paymentDate + 7 AS NextAppointmentSchedule, a.paymentStatus FROM (SELECT pay.pId,p1.pName, p1.pDisease, pay.paymentDate, pay.paymentStatus, pAppointmentDate + 7 AS nextAppointmentScheduleDate FROM Patient AS p1
RIGHT JOIN PaymentDetails AS pay
ON p1.pId=pay.pId
WHERE paymentStatus = "YES") AS a
INNER JOIN Doctor AS d
ON d.patId = a.pId;

 -- Getting the payment pending patient details and mentioning duedate for payment                                                                       
SELECT pId,pName,dId,dName,pDisease,paymentStatus, dueDate FROM (SELECT pay.pId,p1.pName, p1.pDisease, pay.paymentDate, paymentStatus, '2025-09-25' AS dueDate FROM Patient AS p1
INNER JOIN PaymentDetails AS pay
ON p1.pId=pay.pId
WHERE paymentStatus = "NO") AS e
INNER JOIN Doctor AS d2
ON e.pId=d2.patId;
