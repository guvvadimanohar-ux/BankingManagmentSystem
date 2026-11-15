-- Basic queris
-- Display accounts with balance greater than 50000.
select * from accounts 
where balance > 50000;

--  Show all customers from Hyderabad.
SELECT * FROM Customers
WHERE address LIKE '%Hyderabad%';

-- List savings accounts.
select * from accounts
where account_type = 'Savings';

-- Display employees joined after 2022.
select * from employees 
where joining_date > "2022-01-01";

-- Aggregate Queries 

-- Count total number of customers
select count(*) as TOTAL_CUSTOMER from customers;

--  Find average account balance.
select avg(balance) AS AVERAGE_ACC_BALANCE from accounts ;

-- Calculate total loan amount.
select sum(loan_amount) AS TOTAL_LOAN_AMOUNT from loans;

-- Count total transactions.
select count(transaction_id) AS TOTAL_TRANSACTIONS from transactions;

-- Find highest account balance.
select max(balance) as Highest_Account_Balance from accounts;

-- Joins
-- Show customer name with their accounts
SELECT c.customer_id, c.name, a.account_id, a.account_type, a.balance
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id
ORDER BY c.customer_id;

--  Display account with transaction details
SELECT a.account_id, a.account_type, a.balance,
       t.transaction_id, t.transaction_type, t.amount, t.transaction_date
FROM Accounts a
JOIN Transactions t ON a.account_id = t.account_id
ORDER BY a.account_id, t.transaction_date;

--  Show loan details with customer information
SELECT l.loan_id, l.loan_amount, l.interest_rate, l.loan_date,
       c.customer_id, c.name, c.email, c.phone, c.address
FROM Loans l
JOIN Customers c ON l.customer_id = c.customer_id
ORDER BY l.loan_id;

--  List employees with their branch
SELECT e.employee_id, e.employee_name, e.position, e.salary,
       b.branch_id, b.branch_name, b.location
FROM Employees e
JOIN Branches b ON e.position LIKE CONCAT('%- ', b.location)
ORDER BY b.branch_id, e.employee_id;

--  Show customers with their transactions
SELECT c.customer_id, c.name, a.account_id,
       t.transaction_id, t.transaction_type, t.amount, t.transaction_date
FROM Customers c
JOIN Accounts a     ON c.customer_id = a.customer_id
JOIN Transactions t ON a.account_id = t.account_id
ORDER BY c.customer_id, t.transaction_date;

-- Subqueries 
-- Find customers who have no accounts.
select * from customers
where customer_id not in 
(select customer_id from accounts);

-- Find accounts with no transactions.
select * from accounts 
where account_id not in 
(select account_id from transactions);

-- Show accounts with balance greater than average.
select * from account
where balance > 
(select avg(balance) from accounts);

-- Find customers with loan amount above average.
select c.customer_id,c.name,l.loan_id,l.loan_amount 
from customers c 
join loans l
on l.customer_id = c.customer_id
where l.loan_amount >
(select avg(loan_amount) from loans)
order by loan_amount desc;

-- Show transactions above average amount.
select * from transactions
where amount>
(select avg(amount) from transactions);

-- Updates & Deletes

-- account balance update
update accounts 
set balance = 1000
where customer_id = 12;

 --  Change customer email

 update customers
 set email = 'ravikumar123@gmail.com'
 where customer_id = 1; 
 
-- Update branch location.

update branches
set location = 'NGRI'
where branch_id = 1;
 
--  Delete inactive accounts.
DELETE FROM Accounts
WHERE account_id NOT IN (
    SELECT account_id
    FROM Transactions
    WHERE account_id IS NOT NULL
);

-- Delete customers with no accounts.
SET SQL_SAFE_UPDATES = 0;
 delete from customers
 where customer_id not in (select customer_id from accounts);



--  Views
--  Create a view for customer accounts.
create view customer_accounts AS 
SELECT c.customer_id,c.name,c.email,c.phone,
    a.account_id,a.account_type,a.balance,a.opening_date
FROM Customers c
JOIN Accounts a
    ON a.customer_id = c.customer_id;

select * from customer_accounts;

--  View for transaction details
CREATE  VIEW vw_transaction_details AS
SELECT t.transaction_id,
       t.transaction_type,
       t.amount,
       t.transaction_date,
       a.account_id,
       a.account_type,
       c.customer_id,
       c.name AS customer_name
FROM Transactions t
JOIN Accounts a  ON t.account_id = a.account_id
JOIN Customers c ON a.customer_id = c.customer_id;

SELECT * FROM vw_transaction_details;

--  View for loan details with customers
CREATE  VIEW vw_loan_details AS
SELECT l.loan_id,
       l.loan_amount,
       l.interest_rate,
       l.loan_date,
       c.customer_id,
       c.name AS customer_name,
       c.email,
       c.phone,
       c.address
FROM Loans l
JOIN Customers c ON l.customer_id = c.customer_id;

SELECT * FROM vw_loan_details;

--  View for total balance per customer
CREATE  VIEW vw_customer_total_balance AS
SELECT c.customer_id,
       c.name AS customer_name,
       COUNT(a.account_id) AS number_of_accounts,
       COALESCE(SUM(a.balance), 0) AS total_balance
FROM Customers c
LEFT JOIN Accounts a ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.name;

SELECT * FROM vw_customer_total_balance;	

--  View for high value transactions
CREATE view vw_high_value_transactions AS
SELECT t.transaction_id,
       t.transaction_type,
       t.amount,
       t.transaction_date,
       a.account_id,
       c.customer_id,
       c.name AS customer_name
FROM Transactions t
JOIN Accounts a  ON t.account_id = a.account_id
JOIN Customers c ON a.customer_id = c.customer_id
WHERE t.amount >= 100000;

SELECT * FROM vw_high_value_transactions;

-- Stored Procedures

--  Insert new customer (customer_id is generated as MAX + 1, since the column is not AUTO_INCREMENT)
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_insert_customer$$
CREATE PROCEDURE sp_insert_customer(
    IN p_name VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_phone VARCHAR(15),
    IN p_address VARCHAR(255),
    IN p_registration_date DATE
)
BEGIN
    DECLARE new_id INT;
    SELECT COALESCE(MAX(customer_id), 0) + 1 INTO new_id FROM Customers;

    INSERT INTO Customers (customer_id, name, email, phone, address, registration_date)
    VALUES (new_id, p_name, p_email, p_phone, p_address, p_registration_date);

    SELECT * FROM Customers WHERE customer_id = new_id;
END$$
DELIMITER ;

CALL sp_insert_customer('Test User', 'test.user@gmail.com', '9876543299', '5 Kondapur, Hyderabad', '2025-07-01');

--  Update account balance
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_update_account_balance$$
CREATE PROCEDURE sp_update_account_balance(
    IN p_account_id INT,
    IN p_new_balance DECIMAL(12,2)
)
BEGIN
    UPDATE Accounts
    SET balance = p_new_balance
    WHERE account_id = p_account_id;

    SELECT * FROM Accounts WHERE account_id = p_account_id;
END$$
DELIMITER ;

CALL sp_update_account_balance(101, 150000.00);

--  Display transactions of an account
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_account_transactions$$
CREATE PROCEDURE sp_account_transactions(IN p_account_id INT)
BEGIN
    SELECT transaction_id, account_id, transaction_type, amount, transaction_date
    FROM Transactions
    WHERE account_id = p_account_id
    ORDER BY transaction_date;
END$$
DELIMITER ;

CALL sp_account_transactions(101);

-- Calculate total bank balance
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_total_bank_balance$$
CREATE PROCEDURE sp_total_bank_balance()
BEGIN
    SELECT SUM(balance) AS total_bank_balance FROM Accounts;
END$$
DELIMITER ;

CALL sp_total_bank_balance();

--  List accounts of a customer
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_customer_accounts$$
CREATE PROCEDURE sp_customer_accounts(IN p_customer_id INT)
BEGIN
    SELECT a.account_id, c.name, a.account_type, a.balance, a.opening_date
    FROM Accounts a
    JOIN Customers c ON a.customer_id = c.customer_id
    WHERE a.customer_id = p_customer_id;
END$$
DELIMITER ;

CALL sp_customer_accounts(1);




