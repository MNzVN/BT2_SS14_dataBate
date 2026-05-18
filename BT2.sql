DROP DATABASE IF EXISTS HospitalDB;
CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    bed_name VARCHAR(50),
    patient_id INT
);

INSERT INTO Beds VALUES
(1, 'Bed A1', 101),
(2, 'Bed A2', NULL),
(3, 'Bed B1', 102),
(4, 'Bed B2', NULL);

DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER //

CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;

        SELECT 'Chuyen giuong that bai - Da rollback' AS message;
    END;

    START TRANSACTION;

    UPDATE Beds
    SET patient_id = NULL
    WHERE patient_id = p_patient_id;

    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Loi he thong khi chuyen giuong';

    UPDATE Beds
    SET patient_id = p_patient_id
    WHERE bed_id = p_new_bed_id;

    COMMIT;

END //

DELIMITER ;

CALL TransferBed(101, 2);

SELECT * FROM Beds;