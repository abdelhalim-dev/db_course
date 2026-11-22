
USE lab7;

SELECT * FROM reservation;

-- part 1 :

-- 1)

SELECT CONCAT(B.firstName, ' ', B.lastName) AS employeeName,  -- CONCAT glues texts together: firstName + space + lastName (used in the Lab 6 solution)
       CONCAT(D.firstName, ' ', D.lastName) AS supervisorName
FROM employee AS A
JOIN person AS B ON A.pid = B.pid
LEFT JOIN employee AS C ON A.supervisorPid = C.pid
LEFT JOIN person AS D ON C.pid = D.pid;

-- 2)

SELECT A.resId, A.status,
       CONCAT(B.firstName, ' ', B.lastName) AS approverName
FROM reservation AS A
LEFT JOIN person AS B ON A.approverPid = B.pid;

-- 3)

SELECT A.serialNo AS unit1, A.labId AS lab1,
       B.serialNo AS unit2, B.labId AS lab2,
       A.modelId
FROM equipmentunit AS A JOIN equipmentunit AS B ON A.modelId = B.modelId
WHERE A.labId <> B.labId AND A.serialNo < B.serialNo;

-- 4)

SELECT A.commercialName,count(B.serialNo) AS numberOfPhysicalUnits
FROM equipmentmodel AS A LEFT JOIN equipmentunit AS B ON A.modelId = B.modelId
GROUP BY A.modelId; 

--  5) 

select A.labId , B.serialNo
FROM laboratory AS A JOIN equipmentunit AS B ON A.labId = B.labId
WHERE B.purchaseCost = (select MAX(equipmentunit.purchaseCost) AS maxPurchaseCost FROM equipmentunit WHERE equipmentunit.labId = A.labId);

-- 6)

SELECT * FROM (SELECT stocks.labId , SUM(stocks.quantityOnHand) AS totalQuantity  FROM stocks  GROUP BY stocks.labId ) AS A WHERE A.totalQuantity > (select AVG(totalQuantity) FROM (SELECT stocks.labId , SUM(stocks.quantityOnHand) AS totalQuantity  FROM stocks  GROUP BY stocks.labId) AS B);

-- 7)


SELECT DISTINCT A.consId  FROM stocks AS A WHERE (NOT EXISTS(
    
    select labId FROM laboratory  WHERE not labId IN  (SELECT  B.labId FROM stocks AS B WHERE  B.consId = A.consId)
)
);

