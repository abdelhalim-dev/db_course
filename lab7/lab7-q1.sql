INSERT INTO person(firstName, lastName, email, affiliation, startDate)
VALUES
('Reda','MAAYTOUCH','reda.maaytouch@um6p.ma','UM6P','2025-09-15'),
('Abdelhalim','MAZGOUR','abdelhalim.mazgour@um6p.ma','UM6P','2025-09-15'),
('Hamza','MOUSAALIK','hamza.MOUSAALIK@um6p.ma','UM6P','2025-09-15'),
('AcademicA', 'Testperson', 'academic.a@um6p.ma', 'um6P', '2023-09-01'),
('AcademicB', 'Testperson', 'academic.b@um6p.ma', 'UM6P', '2022-09-01'),
('AcademicC', 'Testperson', 'academic.c@um6p.ma', 'UM6P', '2024-09-01'),
('AdminA', 'Testperson', 'admin.a@um6p.ma', 'UM6P', '2023-01-15'),
('AdminB', 'Testperson', 'admin.b@um6p.ma', 'UM6P', '2022-06-10'),
('AdminC', 'Testperson', 'admin.c@um6p.ma', 'UM6P', '2024-02-01'),
('TechnicalA', 'Testperson', 'technical.a@um6p.ma', 'UM6P', '2023-03-01'),
('TechnicalB', 'Testperson', 'technical.b@um6p.ma', 'UM6P', '2022-11-15'),
('TechnicalC', 'Testperson', 'technical.c@um6p.ma', 'UM6P', '2024-05-01'),
('Dean', 'Testperson', 'dean@um6p.ma', 'UM6P', '2017-09-01');

INSERT INTO Student (pid, program)
VALUES
(1, 'CPI'),
(2, 'CPI'),
(3, 'CPI');

INSERT INTO Employee (pid, phone, office, position, supervisorPid)
VALUES
(13, '0600000013', 'Office10', 'Dean', NULL),
(4, '0600000004', 'Office1', 'Professor', 13),
(5, '0600000005', 'Office2', 'Professor', 4),
(6, '0600000006', 'Office3', 'Professor', 4),
(7, '0600000007', 'Office4', 'Administrator', 13),
(8, '0600000008', 'Office5', 'HR Manager', 7),
(9, '0600000009', 'Office6', 'Secretary', 7),
(10, '0600000010', 'Office7', 'Lab Technician', 13),
(11, '0600000011', 'Office8', 'IT Technician', 10),
(12, '0600000012', 'Office9', 'Maintenance Technician',10);




INSERT INTO Academic(pid)
VALUES
(4),(5),(6);

INSERT INTO Faculty(pid)
VALUES
(4),(5),(6);

INSERT INTO Administrative(pid)
VALUES
(7),(8),(9);

INSERT INTO Technical(pid)
VALUES
(10),(11),(12);

INSERT INTO Laboratory
(labId, name, building, roomNumber, discipline, supervisorPid)
VALUES
(1, 'Artificial Intelligence Lab', 'Building A', '101', 'maputer Science', 4),
(2, 'Robotics Lab', 'Building B', '201', 'Robotics', 5),
(3, 'Chemistry Lab', 'Building C', '301', 'Chemistry', 6),
(4, 'Physics Lab', 'Riad 5', '102', 'Physics', 4),
(5, 'Data Science Lab', 'Building E', '202', 'Data Science', 5),
(6, 'Renewable Energy Lab', 'Building F', '302', 'Energy Engineering', 6);

INSERT INTO ResearchProject (code, title, startDate, endDate, status)
VALUES
('P001', 'Artificial Intelligence for Education',
'2025-01-10', '2027-12-31', 'Active'),

('P002', 'Autonomous Robotics',
'2025-03-01', '2027-06-30', 'Active'),

('P003', 'Renewable Energy Optimization',
'2024-09-01', '2026-12-31', 'Active'),

('P004', 'Machine Learning for Healthcare',
'2026-01-15', '2028-01-15', 'Proposed'),

('P005', 'Smart Laboratory Management',
'2025-02-01', '2026-10-30', 'Cancelled');

INSERT INTO Participates (pid, projectCode, role)
VALUES
(4, 'P001', 'PI'),
(5, 'P001', 'Co-PI'),
(1, 'P001', 'Collaborator'),
(11, 'P001', 'Collaborator'),

(5, 'P002', 'PI'),
(6, 'P002', 'Co-PI'),
(2, 'P002', 'Collaborator'),
(10, 'P002', 'Collaborator'),

(6, 'P003', 'PI'),
(4, 'P003', 'Co-PI'),
(3, 'P003', 'Collaborator'),
(12, 'P003', 'Collaborator'),

(4, 'P004', 'PI'),
(2, 'P004', 'Collaborator'),
(3, 'P004', 'Collaborator'),
(11, 'P004', 'Collaborator'),

(5, 'P005', 'PI'),
(1, 'P005', 'Collaborator'),
(10, 'P005', 'Collaborator'),
(12, 'P005', 'Collaborator');

INSERT INTO Budget
(budgetLine, amountGranted, amountDisbursed,
startDate, endDate, managerPid)
VALUES
('B001', 500000.00, 200000.00, '2025-01-01', '2027-12-31', 4),
('B002', 350000.00, 150000.00, '2025-03-01', '2027-06-30', 5),
('B003', 600000.00, 300000.00, '2024-09-01', '2026-12-31', 6),
('B004', 250000.00,  50000.00, '2026-01-01', '2028-12-31', 4),
('B005', 400000.00, 400000.00, '2025-01-01', '2026-10-30', 5),
('B006', 300000.00, 100000.00, '2025-06-01', '2027-12-31', 6);

INSERT INTO FundsPrj (budgetLine, projectCode)
VALUES
('B001', 'P001'),
('B001', 'P004'),
('B002', 'P002'),
('B003', 'P003'),
('B004', 'P004'),
('B005', 'P005'),
('B006', 'P001'),
('B006', 'P003');

INSERT INTO FundsLab (budgetLine, labId)
VALUES
('B001', 1),
('B001', 5),
('B002', 2),
('B003', 3),
('B003', 6),
('B004', 5),
('B005', 4),
('B006', 1),
('B006', 6);



INSERT INTO EquipmentModel
(modelId, commercialName, manufacturer, category,
requiredEnvironment, trainingMandatory)
VALUES
(1, 'AI Computing Workstation', 'TestTech', 'Computing',
'Air-conditioned Room', FALSE),

(2, 'Robotic Arm', 'RoboTest', 'Robotics',
'Controlled Laboratory', TRUE),

(3, 'Digital Microscope', 'MicroTest', 'Optical Microscope',
'Clean Laboratory', TRUE),

(4, 'Digital Oscilloscope', 'ElectroTest', 'Electronics',
'Dry Laboratory', FALSE),

(5, 'Data Processing Server', 'ServerTest', 'Computing',
'Server Room', TRUE),

(6, 'Solar Panel Analyzer', 'SolarTest', 'Energy',
'Electrical Laboratory', TRUE),

(7, 'Thermometer', 'ThermometerTest', 'Thermometer',
'Thermal Laboratory', TRUE);

INSERT INTO EquipmentUnit
(serialNo, acquisitionDate, purchaseCost, status,
portable, modelId, labId)
VALUES
('EQ001', '2025-01-15', 25000.00, 'InService', TRUE, 1, 1),
('EQ002', '2025-02-10', 27000.00, 'InService', TRUE, 1, 5),

('EQ003', '2024-09-10', 120000.00, 'InService', FALSE, 2, 2),
('EQ004', '2025-03-05', 110000.00, 'UnderMaintenance', FALSE, 2, 2),

('EQ005', '2024-06-20', 45000.00, 'InService', TRUE, 3, 3),
('EQ006', '2025-04-12', 48000.00, 'InService', TRUE, 3, 3),

('EQ007', '2023-11-10', 18000.00, 'InService', TRUE, 4, 4),
('EQ008', '2024-01-20', 20000.00, 'OutOfService', TRUE, 4, 4),

('EQ009', '2024-07-15', 90000.00, 'InService', FALSE, 5, 5),
('EQ010', '2025-05-01', 95000.00, 'InService', FALSE, 5, 1),

('EQ011', '2025-02-15', 35000.00, 'InService', TRUE, 6, 6),
('EQ012', '2024-03-22', 38000.00, 'Retired', TRUE, 6, 6);

INSERT INTO Certification
(code, title, issuingAuthority, validityPeriod, safetyLevel)
VALUES
('C001', 'Robotics Safety Training',
'UM6P Training Center', 24, 'High'),

('C002', 'Laboratory Safety',
'UM6P Training Center', 36, 'Medium'),

('C003', 'Microscope Operation',
'UM6P Research Center', 24, 'Medium'),

('C004', 'Server Administration',
'UM6P IT Department', 36, 'Low'),

('C005', 'Electrical Safety',
'UM6P Training Center', 12, 'High');

INSERT INTO Holds
(pid, certCode, issueDate, expirationDate, grade)
VALUES
(4, 'C001', '2025-01-10', '2027-01-10', 'A'),
(4, 'C002', '2025-02-01', '2028-02-01', 'A'),

(5, 'C001', '2025-03-15', '2027-03-15', 'B'),
(5, 'C003', '2025-04-01', '2027-04-01', 'A'),

(6, 'C002', '2025-06-01', '2028-06-01', 'A'),
(6, 'C005', '2025-07-10', '2026-07-10', 'B'),

(1, 'C002', '2025-10-01', '2028-10-01', 'A'),
(2, 'C001', '2025-10-15', '2027-10-15', 'B'),
(3, 'C003', '2025-11-01', '2027-11-01', 'A'),

(10, 'C001', '2025-02-01', '2027-02-01', 'A'),
(10, 'C005', '2025-02-01', '2026-02-01', 'A'),
(11, 'C004', '2025-03-01', '2028-03-01', 'A'),
(12, 'C005', '2025-04-01', '2026-04-01', 'B');

INSERT INTO Requires (modelId, certCode)
VALUES
(2, 'C001'),
(2, 'C002'),

(3, 'C003'),

(5, 'C004'),

(6, 'C005'),
(6, 'C002');
INSERT INTO Reservation
(resId, submissionTS, plannedStart, plannedEnd,
purpose, status, madeByPid, projectCode, approverPid)
VALUES
(1, '2026-11-07 09:00:00',
'2026-11-12 10:00:00', '2026-11-12 12:00:00',
'AI experiment', 'Pending', 1, 'P001', NULL),

(2, '2026-11-07 09:30:00',
'2026-11-15 10:00:00', '2026-11-15 12:00:00',
'Robotics experiment', 'Approved', 2, 'P002', 7),

(3, '2026-10-01 08:00:00',
'2026-10-05 10:00:00', '2026-10-05 12:00:00',
'Physics experiment', 'Rejected', 4, 'P003', NULL),

(4, '2026-09-01 09:00:00',
'2026-09-10 10:00:00', '2026-09-10 12:00:00',
'Data analysis', 'Cancelled', 5, 'P004', NULL),

(5, '2025-05-01 09:00:00',
'2025-05-10 10:00:00', '2025-05-10 12:00:00',
'Machine learning experiment', 'Completed', 1, 'P001', 7);

INSERT INTO Reserves (resId, serialNo)
VALUES
(1, 'EQ001'),

(2, 'EQ003'),
(2, 'EQ005'),

(3, 'EQ007'),

(4, 'EQ002'),
(4, 'EQ009'),

(5, 'EQ001'),
(5, 'EQ010');

INSERT INTO Maintenance
(serialNo, startTS, endTS, type,
description, cost, outmae, technicalPid)
VALUES
('EQ003', '2025-05-01 09:00:00',
'2025-05-01 12:00:00',
'Preventive', 'Robotic arm inspection',
1500.00, 'Resolved', 11),

('EQ005', '2025-08-10 09:00:00',
'2025-08-10 11:00:00',
'Preventive', 'Microscope cleaning',
500.00, 'Resolved', 12),

('EQ004', '2026-10-01 08:00:00',
'2026-10-02 16:00:00',
'Corrective', 'Motor repair',
4500.00, 'FollowUpRequired', 11),

('EQ007', '2026-02-05 10:00:00',
'2026-02-05 13:00:00',
'Corrective', 'Power supply repair',
1800.00, 'Resolved', 12);

INSERT INTO CalibrationRecord
(serialNo, calibDate, calibrationType,
result, nextDueDate, remarks)
VALUES
('EQ005', '2025-06-01',
'Optical Calibration', 'Pass',
'2026-06-01', 'Measurements within tolerance'),

('EQ006', '2025-09-01',
'Optical Calibration', 'Adjusted',
'2026-09-01', 'Minor adjustment performed'),

('EQ007', '2026-03-01',
'Electrical Calibration', 'Pass',
'2027-03-01', 'Accuracy verified'),

('EQ008', '2025-03-01',
'Electrical Calibration', 'Fail',
'2025-06-01', 'Requires inspection');

INSERT INTO Consumable
(consId, name, unitOfMeasure, hazardLevel, reorderThreshold)
VALUES
(1, 'Laboratory Gloves', 'Box', 'Low', 50.00),
(2, 'Cleaning Solution', 'Liter', 'Medium', 20.00),
(3, 'Microscope Slides', 'Piece', 'Low', 100.00),
(4, 'Air Filters', 'Piece', 'Low', 30.00),
(5, 'Test Kits', 'Kit', 'Medium', 10.00);

INSERT INTO Stocks
(labId, consId, quantityOnHand,
lastRestockDate, storageCondition,
technicalPid, monitoringSince)
VALUES
(1, 1, 20.00, '2026-10-01',
'Dry Storage', 11, '2026-01-01'),

(1, 4, 45.00, '2026-09-15',
'Room Temperature', 11, '2026-01-01'),

(2, 1, 80.00, '2026-10-15',
'Dry Storage', 11, '2026-02-01'),

(2, 2, 35.00, '2026-09-10',
'Ventilated Storage', 11, '2026-02-01'),

(3, 2, 40.00, '2026-10-01',
'Ventilated Storage', 12, '2026-03-01'),

(3, 3, 150.00, '2026-10-10',
'Clean Storage', 12, '2026-03-01'),

(4, 1, 75.00, '2026-10-05',
'Dry Storage', 12, '2026-04-01'),

(4, 5, 15.00, '2026-10-01',
'Room Temperature', 12, '2026-04-01'),

(5, 4, 40.00, '2026-09-01',
'Room Temperature', 12, '2026-05-01'),

(6, 2, 25.00, '2026-10-01',
'Ventilated Storage', 12, '2026-06-01');

INSERT INTO Consumes (resId, labId, consId, quantityUsed)
VALUES
(5, 1, 1, 2.00),
(5, 1, 4, 1.00);

INSERT INTO Supplier (suppId, name, contactEmail, phone)
VALUES
(1, 'LabSupply Test', 'contact@labsupply.example.com', '0600000101'),
(2, 'ScienceMaterials Test', 'contact@sciencematerials.example.com', '0600000102'),
(3, 'TechEquipment Test', 'contact@techequipment.example.com', '0600000103');

-- part 2 

INSERT INTO person(firstName, lastName, email, affiliation, startDate)
VALUES
('Marouane','Nait Salah' ,'marouane.naitsalah@um6p.ma','UM6P','2025-09-15');

INSERT INTO Student (pid, program)
VALUES
(14, 'CPI');

insert into
  `equipmentunit` (
    `acquisitionDate`,
    `labId`,
    `modelId`,
    `portable`,
    `purchaseCost`,
    `serialNo`,
    `status`
  )
values
  (
    '2025-01-15',
    1,
    1,
    0,
    '30000',
    'EQ013',
    'InService'
  );


insert into
  `reservation` (
    `approverPid`,
    `madeByPid`,
    `plannedEnd`,
    `plannedStart`,
    `projectCode`,
    `purpose`,
    `resId`,
    `status`,
    `submissionTS`
  )
values
  (
    7,
    1,
    '2026-07-14 07:00:00',
    '2026-07-13 07:00:00',
    'P001',
    'experiment',
    6,
    'Approved',
    '2026-07-12 07:00:00'
  );



insert into
  `reserves` (`resId`, `serialNo`)
values
  (6, 'EQ001');



update `reservation`
set
  `status` = 'Approved', `approverPid` = 7
where
  `resId` = 1;


update `stocks`
set
  `quantityOnHand` = '100.00'
where
  `labId` = 3
  and `consId` = 3;


insert into
  `consumes` (`consId`, `labId`, `quantityUsed`, `resId`)
values
  (1, 1, '1', 6);


update `reservation` 
set `status` = 'Cancelled' 
where `status` = 'pending' and `projectCode` = (select `code` from `researchproject` where `status` = 'Cancelled');


delete from `participates`
where
  `pid` = 12
  and `projectCode` = 'P005';

-- part 3

select * from `person` order by `lastName`, `firstName`;

select `discipline` from `laboratory`;

select * from `person` where `email` LIKE '%@um6p.ma';

select * from `person` where `endDate` is null;

select * from `reservation` where `plannedStart` <= '2026-11-30' and `plannedStart` >= '2026-11-01';


select A.firstname , A.lastname ,B.title,C.role
from person A , ResearchProject B , Participates C
where A.pid = C.pid and C.projectCode = B.Code;

select A.lastname ,B.budgetLine
from person A , budget B
where A.pid = B.managerPid;

select A.firstname , A.lastname , B.resId,C.title
from person A, reservation B, researchproject C
where A.pid = B.madeByPid AND B.projectCode = C.code;

select A.resId , A.serialNo ,B.modelId,C.name
from Reserves A , EquipmentModel B , Laboratory C , EquipmentUnit D
where A.serialNo = D.serialNo AND D.modelId = B.modelId AND C.labid = D.labid;

select A.resId , B.firstname , B.lastname
from Reservation A , Person B
where A.status = 'Approved' and A.approverPid = B.pid;

select B.name , C.name , A.quantityOnHand , D.firstname , D.lastname
from stocks A, laboratory B , consumable C , person D
where A.labId = B.labId and C.consId = A.consId and A.technicalPid = D.pid ;

SELECT A.labId, COUNT(A.serialNo) AS totalUnits
FROM EquipmentUnit A
GROUP BY labId;

select A.consId , SUM(B.quantityUsed) AS totalquantityused
FROM consumable A, consumes B where A.consId = B.consId
GROUP BY A.consId ;

SELECT A.name , COUNT(B.serialNo) AS totalUnits
FROM EquipmentUnit B, laboratory A where A.labId = B.labId
GROUP BY A.labId
HAVING totalUnits>3;

SELECT A.title, SUM(C.amountGranted) AS totalBudget 
FROM researchproject A, fundsprj B, budget C
WHERE A.code = B.projectCode AND B.budgetLine = C.budgetLine
GROUP BY A.code;

SELECT A.labId, C.category, COUNT(B.serialNo) as equipmentCount, AVG(B.purchaseCost) AS averageCost
FROM laboratory A, equipmentUnit B, equipmentModel C
WHERE A.labId = B.labId AND B.modelId = C.modelId
GROUP BY A.labId, C.category;

SELECT A.suppId, A.labId, COUNT(A.consId) AS suppCount
FROM supplies A
GROUP BY A.suppId, A.labId;

SELECT A.suppId, A.labId, MIN(A.unitPrice) AS minPrice
FROM supplies A
GROUP BY A.suppId, A.labId;

SELECT A.resId, B.firstName, B.lastName, SUM(A.quantityUsed) as totalQuantityUsed
FROM consumes A, Person B, reservation C
WHERE C.resId = A.resId AND C.madeByPid = B.Pid
GROUP BY A.resId;

SELECT A.pid, A.firstName, A.lastName
FROM Person A, Laboratory B
WHERE A.pid = B.supervisorPid
INTERSECT
SELECT A.pid, A.firstName, A.lastName
FROM Person A, Budget C
WHERE A.pid = C.managerPid;

SELECT A.pid, A.firstName, A.lastName
FROM Person A
WHERE A.pid NOT IN (
    SELECT B.madeByPid
    FROM Reservation B
);

SELECT *
FROM EquipmentUnit A
WHERE NOT EXISTS (
    SELECT *
    FROM Reserves B
    WHERE B.serialNo = A.serialNo
);

SELECT *
FROM EquipmentUnit A
WHERE A.purchaseCost >= ALL (
    SELECT B.purchaseCost
    FROM EquipmentUnit B
);

SELECT R.modelId, M.commercialName, P.pid, P.firstName, P.lastName
FROM Requires R, Holds H, EquipmentModel M, Person P
WHERE R.certCode = H.certCode
  AND R.modelId = M.modelId
  AND H.pid = P.pid
GROUP BY R.modelId, M.commercialName, P.pid, P.firstName, P.lastName
HAVING COUNT(DISTINCT R.certCode) = (
    SELECT COUNT(R2.certCode)
    FROM Requires R2
    WHERE R2.modelId = R.modelId
);