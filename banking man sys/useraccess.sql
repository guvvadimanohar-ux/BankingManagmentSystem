-- Separate users, allowed only from the local machine
CREATE USER 'bank_analyst'@'localhost' IDENTIFIED BY 'Str0ng#Pass_2025';
CREATE USER 'bank_teller'@'localhost'  IDENTIFIED BY 'An0ther#Pass_2025';

-- Analyst: read-only, and only through views
GRANT SELECT ON bank_db.vw_customer_total_balance TO 'bank_analyst'@'localhost';
GRANT SELECT ON bank_db.vw_high_value_transactions TO 'bank_analyst'@'localhost';

-- Teller: can add transactions and run specific procedures, nothing else
GRANT SELECT, INSERT ON bank_db.Transactions TO 'bank_teller'@'localhost';
GRANT EXECUTE ON PROCEDURE bank_db.sp_customer_accounts TO 'bank_teller'@'localhost';

-- Check or remove permissions
SHOW GRANTS FOR 'bank_teller'@'localhost';
REVOKE INSERT ON bank_db.Transactions FROM 'bank_teller'@'localhost';