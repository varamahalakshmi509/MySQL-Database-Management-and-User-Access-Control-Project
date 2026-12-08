grant super on *.* to'developer'@'localhost';
flush privileges;
use banking;
DELIMITER $$
CREATE TRIGGER update_balance
AFTER INSERT ON transactions
FOR EACH ROW
BEGIN
    IF NEW.type = 'deposit' THEN
        UPDATE accounts
        SET balance = balance + NEW.amount
        WHERE account_id = NEW.account_id;
    ELSE
        UPDATE accounts
        SET balance = balance - NEW.amount
        WHERE account_id = NEW.account_id;
    END IF;
END $$
DELIMITER ;
SELECT*FROM ACCOUNTS WHERE ACCOUNT_ID=1;


USE HOSPITAL;
DELIMITER $$
CREATE TRIGGER LOGIN_APPOINTMENT
AFTER INSERT ON APPOINTMENTS
FOR EACH ROW
BEGIN
    INSERT INTO APPOINTMENT_LOGIN(MESSAGE)
    VALUES (CONCAT('New appointment added for patient ', NEW.PATIENT_ID));
END $$
DELIMITER ;
SELECT*FROM APPOINTMENTS WHERE PATIENT_ID=1;