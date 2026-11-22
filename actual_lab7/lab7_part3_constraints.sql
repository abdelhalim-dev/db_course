
USE lab7;

-- part 3 :

-- 1)
-- Domain checks

ALTER TABLE student
ADD CONSTRAINT student_program
CHECK (program IN ('BSc', 'BEng', 'MSc', 'PhD'));
UPDATE Student SET program = 'Invalid' WHERE pid = 1;

ALTER TABLE employee
ADD CONSTRAINT employee_position
CHECK (position IN (
    'dean','faculty','scientist','postdoc','secretary','technician'
));
UPDATE Employee SET position = 'Invalid' WHERE pid = 4;

ALTER TABLE researchproject
ADD CONSTRAINT researchproject_status
CHECK (status IN ('Proposed', 'Active', 'Suspended', 'Completed', 'Cancelled'));
UPDATE ResearchProject SET status = 'Invalid' WHERE code = 'P001';

ALTER TABLE participates
ADD CONSTRAINT participates_role
CHECK (role IN ('PI', 'Co-PI', 'Collaborator'));
UPDATE Participates SET role = 'Invalid' WHERE pid = 1 AND projectCode = 'P001';

ALTER TABLE equipmentunit
ADD CONSTRAINT equipmentunit_status
CHECK (status IN ('InService', 'UnderMaintenance', 'OutOfService', 'Retired'));
UPDATE EquipmentUnit SET status = 'Invalid' WHERE serialNo = 'EQ001';

ALTER TABLE reservation
ADD CONSTRAINT reservation_status
CHECK (status IN ('Pending', 'Approved', 'Rejected', 'Cancelled', 'Completed'));
UPDATE Reservation SET status = 'Invalid' WHERE resId = 1;

ALTER TABLE maintenance
ADD CONSTRAINT reservation_type_outcome
CHECK (type IN ('Preventive', 'Corrective') AND outcome IN ('Resolved', 'FollowUpRequired'));

UPDATE Maintenance SET type = 'Invalid'
WHERE serialNo = 'EQ003' AND startTS = '2025-05-01 09:00:00';

UPDATE Maintenance SET outcome = 'Invalid'
WHERE serialNo = 'EQ003' AND startTS = '2025-05-01 09:00:00';

ALTER TABLE calibrationrecord
ADD CONSTRAINT calibration_result
CHECK (result IN ('Pass', 'Fail', 'Adjusted'));
UPDATE CalibrationRecord SET result = 'Invalid'
WHERE serialNo = 'EQ005' AND calibDate = '2025-06-01';

-- 2)
-- Numeric checks

ALTER TABLE EquipmentUnit
ADD CONSTRAINT sanity_constraints_equipmentunit
CHECK (purchaseCost >= 0);
UPDATE EquipmentUnit SET purchaseCost = -1 WHERE serialNo = 'EQ001';

ALTER TABLE Maintenance
ADD CONSTRAINT sanity_constraints_Maintenance
CHECK (cost >= 0);

UPDATE Maintenance SET cost = -1
WHERE serialNo = 'EQ003' AND startTS = '2025-05-01 09:00:00';

ALTER TABLE Supplies
ADD CONSTRAINT sanity_constraints_Supplies
CHECK (unitPrice >= 0);

UPDATE Supplies SET unitPrice = -1
WHERE suppId = 1 AND consId = 1 AND labId = 1;

ALTER TABLE Stocks
ADD CONSTRAINT sanity_constraints_Stocks
CHECK (quantityOnHand >= 0);

UPDATE Stocks SET quantityOnHand = -1 WHERE labId = 1 AND consId = 1;

ALTER TABLE Budget
ADD CONSTRAINT sanity_constraints_Budget_amountGranted
CHECK (amountGranted >= 0);
UPDATE Budget SET amountGranted = -1 WHERE budgetLine = 'B001';

ALTER TABLE Budget
ADD CONSTRAINT sanity_constraints_Budget_amountDisbursed
CHECK (amountDisbursed >= 0);
UPDATE Budget SET amountDisbursed = -1 WHERE budgetLine = 'B001';

ALTER TABLE Consumes
ADD CONSTRAINT sanity_constraints_Consumes_quantityUsed
CHECK (quantityUsed > 0);

UPDATE Consumes SET quantityUsed = 0
WHERE resId = 5 AND labId = 1 AND consId = 1;

-- 3)
-- Temporal checks

ALTER TABLE reservation
ADD CONSTRAINT temporal_sanity_reservation
CHECK (plannedEnd > plannedStart);
UPDATE Reservation SET plannedEnd = plannedStart WHERE resId = 1;

ALTER TABLE maintenance
ADD CONSTRAINT temporal_sanity_maintenance
CHECK (endTS >= startTS);

UPDATE Maintenance SET endTS = '2025-05-01 08:59:59'
WHERE serialNo = 'EQ003' AND startTS = '2025-05-01 09:00:00';





