USE RikkeiClinicDB;

DELIMITER //

CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
START TRANSACTION ;
-- Thao tác 1: Giải phóng giường cũ
UPDATE Beds SET patient_id = NULL WHERE patient_id =p_patient_id;

-- Thao tác 2: Gán giường mới
UPDATE Beds SET patient_id = p_patient_id WHERE bed_id=p_new_bed_id;
COMMIT;
END //

DELIMITER ;