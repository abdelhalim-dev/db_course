
USE lab7;

-- part 4:

-- 1)

DELIMITER $$   -- changes the end-of-statement symbol to $$ so the ; inside the trigger don't end it too early

CREATE TRIGGER participation_rules_insert
BEFORE INSERT ON participates
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT pid FROM administrative WHERE pid = NEW.pid) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Administrative staff cannot participate in research projects';
    END IF;

    IF NEW.role IN ('PI', 'Co-PI')
       AND NOT EXISTS (SELECT pid FROM academic WHERE pid = NEW.pid) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'A PI or Co-PI must be an academic';
    END IF;

    IF NEW.role = 'PI'
       AND EXISTS (SELECT pid FROM participates
                   WHERE projectCode = NEW.projectCode AND role = 'PI') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This project already has a PI';
    END IF;

    IF NEW.role = 'Co-PI'
       AND EXISTS (SELECT pid FROM participates
                   WHERE projectCode = NEW.projectCode AND role = 'Co-PI') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This project already has a Co-PI';
    END IF;
END$$

CREATE TRIGGER participation_rules_update
BEFORE UPDATE ON participates
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT pid FROM administrative WHERE pid = NEW.pid) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Administrative staff cannot participate in research projects';
    END IF;

    IF NEW.role IN ('PI', 'Co-PI')
       AND NOT EXISTS (SELECT pid FROM academic WHERE pid = NEW.pid) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'A PI or Co-PI must be an academic';
    END IF;

    IF NEW.role = 'PI'
       AND EXISTS (SELECT pid FROM participates
                   WHERE projectCode = NEW.projectCode AND role = 'PI'
                     AND pid <> OLD.pid) THEN   -- OLD.pid = the row being updated: don't count it as a conflict
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This project already has a PI';
    END IF;

    IF NEW.role = 'Co-PI'
       AND EXISTS (SELECT pid FROM participates
                   WHERE projectCode = NEW.projectCode AND role = 'Co-PI'
                     AND pid <> OLD.pid) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This project already has a Co-PI';
    END IF;
END$$

DELIMITER ;

-- trigger 2
CREATE TRIGGER prevent_double_booking
BEFORE INSERT ON reserves
FOR EACH ROW
BEGIN
  DECLARE v_status varchar(20);
  DECLARE v_plannedStart TIMESTAMP;
  DECLARE v_plannedEnd   TIMESTAMP;

  SELECT status, plannedStart, plannedEnd
  INTO v_status, v_plannedStart, v_plannedEnd
  FROM reservation
  WHERE resId = NEW.resId;
  
  
  IF v_status = 'Approved' 
    AND EXISTS(
      SELECT 1 
      FROM reserves L, reservation R 
      WHERE L.resId = R.resId 
        AND L.serialNo = NEW.serialNo 
        AND R.status = 'Approved'
        AND R.plannedStart < v_plannedEnd 
        AND R.plannedEnd > v_plannedStart
  ) THEN 
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Reservation rejected: equipementUnit already used in another approved reservation';
  END IF;

END;

CREATE TRIGGER prevent_double_booking_update
BEFORE UPDATE ON reservation
FOR EACH ROW
BEGIN

  IF NEW.status = 'Approved' 
    AND EXISTS(
      SELECT 1 
      FROM reserves L1
      JOIN reserves L2 ON L1.serialNo = L2.serialNo
      JOIN reservation R ON L2.resId = R.resId
      WHERE L1.resId <> L2.resId
        AND L1.resId = new.resId
        AND R.status = 'Approved'
        AND NEW.plannedStart < R.plannedEnd
        AND NEW.plannedEnd > R.plannedStart
    )
  THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Update rejected: One or more assigned equipment units conflict with another approved reservation.';
  END IF;

END;

-- 3)

-- i do search in google because i do not found the syntax of my sql in slide

DELIMITER $$

CREATE TRIGGER Enforce_eligibility
BEFORE INSERT ON reserves
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT requires.certCode
        FROM equipmentunit
        JOIN requires
            ON equipmentunit.modelId = requires.modelId
        WHERE equipmentunit.serialNo = NEW.serialNo

        EXCEPT

        SELECT holds.certCode
        FROM reservation
        JOIN holds
            ON reservation.madeByPid = holds.pid
        WHERE reservation.resId = NEW.resId AND holds.expirationDate >= reservation.plannedStart)
     THEN
        SIGNAL SQLSTATE '45000';
    END IF;
END$$

DELIMITER ;

-- trigger 4

CREATE TRIGGER validate_consumption
BEFORE INSERT ON consumes
FOR EACH ROW
BEGIN

  IF NEW.quantityUsed <= 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'quantity used cannot be negative';
  END IF;

  IF NOT EXISTS(SELECT 1 FROM stocks WHERE labId = NEW.labId AND consId = NEW.consId) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'CORRESPONDING STOCK NOT FOUND';
  END IF;
  
  IF NEW.quantityUsed > (SELECT quantityOnHand FROM stocks WHERE labId = NEW.labId AND consId = NEW.consId) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'NOT ENOUGH QUANTITY TO USE';
  END IF;

END

CREATE TRIGGER stock_update
AFTER INSERT ON consumes
FOR EACH ROW
BEGIN

  UPDATE stocks
  SET quantityOnhand = quantityOnhand - New.quantityUsed
  WHERE labId = NEW.labId
    AND consId = NEW.consId;

END

-- 5)

DELIMITER $$

CREATE TRIGGER maintenance_starts
AFTER INSERT ON maintenance
FOR EACH ROW
BEGIN
    UPDATE equipmentunit
    SET status = 'UnderMaintenance'
    WHERE serialNo = NEW.serialNo;
END$$

CREATE TRIGGER maintenance_resolved
AFTER UPDATE ON maintenance
FOR EACH ROW
BEGIN
    IF OLD.outcome <> 'Resolved' AND NEW.outcome = 'Resolved' THEN
        UPDATE equipmentunit
        SET status = 'InService'
        WHERE serialNo = NEW.serialNo;
    END IF;
END$$

DELIMITER ;


-- 6)
-- a
DELIMITER $$

CREATE TRIGGER Enforce_student_not_employee
BEFORE INSERT ON student
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT pid FROM employee WHERE pid = NEW.pid
        )
     THEN
        SIGNAL SQLSTATE '45000';
    END IF;
END$$

DELIMITER ;

-- b 

DELIMITER $$

CREATE TRIGGER Enforce_employee_not_student
BEFORE INSERT ON employee
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT pid FROM student WHERE pid = NEW.pid
        )
     THEN
        SIGNAL SQLSTATE '45000';
    END IF;
END$$

DELIMITER ;

-- c   

DELIMITER $$

CREATE TRIGGER Enforce_report_to_dean
BEFORE INSERT ON faculty
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT pid
        FROM employee
        WHERE employee.pid = NEW.pid
          AND employee.supervisorPid = (
              SELECT pid
              FROM employee
              WHERE position = 'dean'
          )
    ) THEN
        SIGNAL SQLSTATE '45000';
    END IF;
END$$

DELIMITER ;
-- d   

DELIMITER $$

CREATE TRIGGER Enforce_dean_no_supervisor
BEFORE INSERT ON employee
FOR EACH ROW
BEGIN
    IF NEW.position = 'dean'
       AND NEW.supervisorPid IS NOT NULL
    THEN
        SIGNAL SQLSTATE '45000';
    END IF;
END$$

DELIMITER ;


