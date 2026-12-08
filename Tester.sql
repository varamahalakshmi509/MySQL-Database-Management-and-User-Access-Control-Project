USE BANKING;
SELECT*FROM CUSTOMERS;

INSERT INTO transactions (account_id, amount,type, transaction_date) VALUES
(1, 1000.00, 'deposit', '2024-01-01')