USE RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE HospitalFee(
    IN p_total_cost DECIMAL(18,2),
    IN p_patient_type VARCHAR(20)
)
BEGIN
    IF p_total_cost < 0 THEN
        SELECT 0 AS final_amount, 'Loi: Chi phi khong hop le' AS message;
    ELSEIF p_patient_type = 'BHYT' THEN
        SELECT p_total_cost * 0.2 AS final_amount, 'Da tinh toan xong' AS message;
    ELSEIF p_patient_type = 'VIP' THEN
        SELECT p_total_cost * 0.9 AS final_amount, 'Da tinh toan xong' AS message;
    ELSE
		SELECT p_total_cost AS final_amount, 'Da tinh toan xong' AS message;
    END IF;
END //
DELIMITER ;

CALL HospitalFee(1000000, 'BHYT');
CALL HospitalFee(1000000, 'VIP');
CALL HospitalFee(1000000, 'THUONG');
CALL HospitalFee(-500000, 'VIP');

-- Input : p_total_cost , p_patient_type
-- Output : final_amount , message

-- Giải pháp:
-- Tạo Stored Procedure để tự động nhận Tổng chi phí và Diện bệnh nhân, sau đó kiểm tra dữ liệu và tính số tiền phải thu:
-- - BHYT: 20%
-- - VIP: 90%
-- - THUONG: 100%
-- - Nếu chi phí âm: báo lỗi
-- => Giúp tính nhanh, đúng và giảm sai sót.