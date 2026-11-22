
USE lab7;

-- part 2 :

-- 1)

CREATE VIEW UpcomingApprovedReservationsByLab AS
SELECT C.labId, D.name AS labName,
       DATE(A.plannedStart) AS reservationDate,   -- DATE() keeps only the day of a timestamp (2026-11-25 09:00:00 -> 2026-11-25)
       COUNT(DISTINCT A.resId) AS approvedReservations
FROM reservation AS A
JOIN reserves AS B ON A.resId = B.resId
JOIN equipmentunit AS C ON B.serialNo = C.serialNo
JOIN laboratory AS D ON C.labId = D.labId
WHERE A.status = 'Approved'
  AND A.plannedStart BETWEEN NOW() AND NOW() + INTERVAL 14 DAY   -- NOW() = current date and time, + INTERVAL 14 DAY = 14 days later
GROUP BY C.labId, D.name, DATE(A.plannedStart);

SELECT * FROM UpcomingApprovedReservationsByLab;

-- 2)

CREATE VIEW EquipmentInventoryByLab AS
SELECT A.labId, A.name AS labName,
       C.modelId, C.commercialName, C.category,
       COUNT(B.serialNo) AS totalUnits,
       (
           SELECT COUNT(*)
           FROM equipmentunit AS D
           WHERE D.labId = A.labId AND D.modelId = C.modelId AND D.status = 'InService'
       ) AS inServiceUnits,
       (
           SELECT COUNT(*)
           FROM equipmentunit AS D
           WHERE D.labId = A.labId AND D.modelId = C.modelId AND D.status = 'UnderMaintenance'
       ) AS underMaintenanceUnits
FROM laboratory AS A
JOIN equipmentunit AS B ON A.labId = B.labId
JOIN equipmentmodel AS C ON B.modelId = C.modelId
GROUP BY A.labId, A.name, C.modelId, C.commercialName, C.category;

SELECT * FROM EquipmentInventoryByLab;

-- 3)

CREATE VIEW PersonReservationSummary AS
SELECT A.pid,
       A.firstName,
       A.lastName,
       COUNT(B.resId) AS totalReservations,
       (
           SELECT COUNT(*)
           FROM reservation AS C
           WHERE C.madeByPid = A.pid AND C.status = 'Approved'
       ) AS approvedReservations,
       (
           SELECT COUNT(*)
           FROM reservation AS C
           WHERE C.madeByPid = A.pid AND C.status = 'Pending'
       ) AS pendingReservations,
       (
           SELECT COUNT(*)
           FROM reservation AS C
           WHERE C.madeByPid = A.pid AND C.status = 'Cancelled'
       ) AS cancelledReservations
FROM person AS A
LEFT JOIN reservation AS B ON A.pid = B.madeByPid
GROUP BY A.pid, A.firstName, A.lastName;

-- 4)

CREATE VIEW ProjectReservationSummary AS
SELECT A.code AS projectCode,
       A.title AS projectTitle,
       A.status AS projectStatus,
       COUNT(B.resId) AS totalReservations,
       (
           SELECT COUNT(*)
           FROM reservation AS C
           WHERE C.projectCode = A.code
             AND C.status = 'Approved'
       ) AS approvedReservations,
       (
           SELECT MIN(C.plannedStart)
           FROM reservation AS C
           WHERE C.projectCode = A.code
             AND C.status = 'Approved'
             AND C.plannedStart >= '2026-11-21 10:27:27'
       ) AS nextApprovedReservation
FROM researchproject AS A
LEFT JOIN reservation AS B ON A.code = B.projectCode
GROUP BY A.code, A.title, A.status;

-- 5)

-- just a table for the view this is the only methode i found

CREATE TABLE Level (
    stockLevel varchar(15)
);

INSERT INTO Level(stockLevel)
VALUES ('Low'), ('OK');

CREATE VIEW LaboratoryStockSummary AS
SELECT B.labId, B.name AS laboratory_name, C.consId, C.name AS consumable_name,
       C.unitOfMeasure, A.quantityOnHand, C.reorderThreshold,
       A.technicalPid, A.monitoringSince, D.stockLevel
FROM stocks AS A
JOIN laboratory AS B ON A.labId = B.labId
JOIN consumable AS C ON A.consId = C.consId
JOIN Level AS D
    ON (A.quantityOnHand > C.reorderThreshold AND D.stockLevel = 'OK')
    OR (A.quantityOnHand <= C.reorderThreshold AND D.stockLevel = 'LOW');

