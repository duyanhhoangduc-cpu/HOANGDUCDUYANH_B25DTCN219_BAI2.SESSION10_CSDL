CREATE DATABASE bai2;
USE bai2;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Phone VARCHAR(15),
    Room_Number VARCHAR(10)
);

-- (AI)
INSERT INTO Patients (Full_Name, Age, Phone, Room_Number)
SELECT 
    CONCAT('Patient ', t1.n, t2.n, t3.n),
    FLOOR(RAND()*100),
    CONCAT('09', LPAD(FLOOR(RAND()*100000000),8,'0')),
    CONCAT('R', FLOOR(RAND()*100))
FROM 
(SELECT 1 n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t1,
(SELECT 1 n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t2,
(SELECT 1 n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 
 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) t3;

EXPLAIN SELECT * 
FROM Patients
WHERE Phone = '0912345678';


CREATE INDEX idx_phone ON Patients(Phone);

EXPLAIN SELECT * 
FROM Patients
WHERE Phone = '0912345678';


DROP INDEX idx_phone ON Patients;

SET @start = NOW();

INSERT INTO Patients (Full_Name, Age, Phone, Room_Number)
VALUES ('hoang duc duy A', 25, '0911111111', 'R1'),
       ('hoang duc duy B', 30, '0922222222', 'R2'),
       ('hoang duc duy C', 22, '0933333333', 'R3');

SELECT TIMESTAMPDIFF(MICROSECOND, @start, NOW()) AS insert_no_index;

-- ✅ CÓ INDEX
CREATE INDEX idx_phone ON Patients(Phone);

SET @start = NOW();

INSERT INTO Patients (Full_Name, Age, Phone, Room_Number)
VALUES ('nguyen ngoc thanh D', 25, '0944444444', 'R1'),
       ('nguyen ngoc thanh E', 30, '0955555555', 'R2'),
       ('nguyen ngoc thanh F', 22, '0966666666', 'R3');

SELECT TIMESTAMPDIFF(MICROSECOND, @start, NOW()) AS insert_with_index;

