UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

-- Phải dùng OLD.status vì cần kiểm tra trạng thái trước khi UPDATE.
-- Nếu lịch khám trước đó đã là 'Completed' thì mới không cho phép sửa đổi


DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Khong thao tac tren lich kham da Completed!';
    END IF;
END //

DELIMITER ;