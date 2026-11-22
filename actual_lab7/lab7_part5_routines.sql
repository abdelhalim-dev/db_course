
USE lab7;

-- part 5 :

CREATE FUNCTION availableUnits(mId INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE unitCount INT;

    SELECT COUNT(*)
    INTO unitCount
    FROM EquipmentUnit
    WHERE modelId = mId
      AND status = 'InService';

    RETURN unitCount;
END;


CREATE PROCEDURE RestockLab(
    IN p_labId INT,
    IN p_consId INT,
    IN p_qty DECIMAL(12,2),
    OUT p_newQuantity DECIMAL(12,2)
)
BEGIN
    -- 1. Reject non-positive quantity
    IF p_qty <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be strictly positive.';
    END IF;

    -- 2. Reject if (labId, consId) does not exist in Stocks
    IF NOT EXISTS (
        SELECT 1 FROM Stocks 
        WHERE labId = p_labId AND consId = p_consId
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Corresponding stock occurrence not found.';
    END IF;

    -- 3. Update quantityOnHand and lastRestockDate
    UPDATE Stocks
    SET quantityOnHand = quantityOnHand + p_qty,
        lastRestockDate = CURDATE()
    WHERE labId = p_labId AND consId = p_consId;

    -- 4. Retrieve the updated quantity into the OUT parameter
    SELECT quantityOnHand INTO p_newQuantity
    FROM Stocks
    WHERE labId = p_labId AND consId = p_consId;
END;

-- see pyhton file 
