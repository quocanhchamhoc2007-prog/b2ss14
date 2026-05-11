-- Dung database
USE RikkeiClinicDB;

-- Giai thich : Roi vao trang thai lo lung do vi pham tính Atomicity (Tính nguyên tử)
-- Vi : Tinh nguyen tu yeu cau thuc hien tron ven day bi ngat giua trung
-- Xoa thu tuc cu
DROP PROCEDURE TransferBed;
-- Sua procedure
DELIMITER //
CREATE PROCEDURE TransferBed(
	IN p_patient_id int,
    IN p_new_bed_id int
)
BEGIN
	-- Bắt đầu transaction
    START TRANSACTION;
    -- Giai phong benh nhan giuong cu
    UPDATE Beds 
    SET patient_id = NULL 
    WHERE patient_id = p_patient_id;

    -- Gan benh nhan giuong moi
    UPDATE Beds 
    SET patient_id = p_patient_id 
    WHERE bed_id = p_new_bed_id;
    
    COMMIT;

END // 
DELIMITER ;