CREATE TABLE Customers (
 	customer_id INT PRIMARY KEY,
 	name VARCHAR(100) NOT NULL,
 	email VARCHAR(100) UNIQUE,
 	phone VARCHAR(15),
 	address VARCHAR(255),
 	registration_date DATE
 );
 

  CREATE TABLE Accounts (
 	account_id INT PRIMARY KEY,
 	customer_id INT,
 	account_type VARCHAR(50),
 	balance DECIMAL(12,2),
 	opening_date DATE,
 	FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
 );
 
  CREATE TABLE Transactions (
 	transaction_id INT PRIMARY KEY,
 	account_id INT,
 	transaction_type VARCHAR(20),
 	amount DECIMAL(10,2),
 	transaction_date DATE,
 	FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
 );
 
  CREATE TABLE Loans (
 	loan_id INT PRIMARY KEY,
 	customer_id INT,
 	loan_amount DECIMAL(12,2),
 	interest_rate DECIMAL(5,2),
 	loan_date DATE,
 	FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
 );
 
  CREATE TABLE Employees (
 	employee_id INT PRIMARY KEY,
 	employee_name VARCHAR(100),
 	position VARCHAR(50),
 	salary DECIMAL(10,2),
 	joining_date DATE
 );
 
  CREATE TABLE Branches (
 	branch_id INT PRIMARY KEY,
 	branch_name VARCHAR(100),
 	location VARCHAR(100)
 );

-- 1. BRANCHES 
INSERT INTO Branches (branch_id, branch_name, location) VALUES
(1,  'Hyderabad Main Branch',  'Hyderabad'),
(2,  'Bengaluru Central',      'Bengaluru'),
(3,  'Chennai Anna Nagar',     'Chennai'),
(4,  'Mumbai Fort Branch',     'Mumbai'),
(5,  'Delhi Connaught Place',  'New Delhi'),
(6,  'Kolkata Park Street',    'Kolkata'),
(7,  'Pune Camp Branch',       'Pune'),
(8,  'Ahmedabad CG Road',      'Ahmedabad'),
(9,  'Kochi Marine Drive',     'Kochi'),
(10, 'Lucknow Hazratganj',     'Lucknow'),
(11, 'Chandigarh Sector 17',   'Chandigarh');

-- Customers
INSERT INTO Customers (customer_id, name, email, phone, address, registration_date) VALUES
(1,  'Ravi Kumar',     'ravi.kumar@gmail.com',     '9876543210', '12-3-45, Banjara Hills, Hyderabad', '2021-01-15'),
(2,  'Priya Sharma',   'priya.sharma@gmail.com',   '9876543211', '45 MG Road, Bengaluru',             '2021-03-22'),
(3,  'Arjun Reddy',    'arjun.reddy@yahoo.com',    '9876543212', '7-1-23, Ameerpet, Hyderabad',       '2021-06-10'),
(4,  'Sneha Patel',    'sneha.patel@gmail.com',    '9876543213', '23 CG Road, Ahmedabad',             '2021-08-05'),
(5,  'Karthik Rao',    'karthik.rao@outlook.com',  '9876543214', '88 Anna Salai, Chennai',            '2022-01-18'),
(6,  'Ananya Iyer',    'ananya.iyer@gmail.com',    '9876543215', '14 Jayanagar, Bengaluru',           '2022-02-27'),
(7,  'Vikram Singh',   'vikram.singh@gmail.com',   '9876543216', '56 Connaught Place, New Delhi',     '2022-05-14'),
(8,  'Meera Nair',     'meera.nair@yahoo.com',     '9876543217', '9 Marine Drive, Kochi',             '2022-07-30'),
(9,  'Rahul Verma',    'rahul.verma@gmail.com',    '9876543218', '33 Hazratganj, Lucknow',            '2022-09-12'),
(10, 'Divya Menon',    'divya.menon@outlook.com',  '9876543219', '21 Park Street, Kolkata',           '2023-01-08'),
(11, 'Suresh Babu',    'suresh.babu@gmail.com',    '9876543220', '5-9-11, Gachibowli, Hyderabad',     '2023-03-19'),
(12, 'Lakshmi Devi',   'lakshmi.devi@gmail.com',   '9876543221', '17 T Nagar, Chennai',               '2023-05-25'),
(13, 'Aman Gupta',     'aman.gupta@yahoo.com',     '9876543222', '78 Sector 17, Chandigarh',          '2023-08-02'),
(14, 'Pooja Joshi',    'pooja.joshi@gmail.com',    '9876543223', '41 FC Road, Pune',                  '2024-01-20'),
(15, 'Nikhil Desai',   'nikhil.desai@outlook.com', '9876543224', '62 Bandra West, Mumbai',            '2024-04-11'),
(16, 'Rohit Mehta',    'rohit.mehta@gmail.com',    '9876543225', '10 Madhapur, Hyderabad',            '2025-02-10'),
(17, 'Swati Kulkarni', 'swati.kulkarni@gmail.com', '9876543226', '27 Kothrud, Pune',                   '2025-03-05');

-- Employees
INSERT INTO Employees (employee_id, employee_name, position, salary, joining_date) VALUES
(1,  'Amit Chandra',    'Branch Manager - Hyderabad',        95000.00, '2015-04-01'),
(2,  'Sunita Rao',      'Branch Manager - Bengaluru',        92000.00, '2016-07-15'),
(3,  'Rajesh Khanna',   'Loan Officer - Hyderabad',          65000.00, '2018-02-10'),
(4,  'Deepa Krishnan',  'Loan Officer - Chennai',            62000.00, '2019-06-20'),
(5,  'Manoj Tiwari',    'Teller - Hyderabad',                35000.00, '2020-01-12'),
(6,  'Kavita Mishra',   'Teller - Bengaluru',                34000.00, '2020-08-03'),
(7,  'Sanjay Pillai',   'Relationship Manager - Mumbai',     55000.00, '2019-11-25'),
(8,  'Neha Kapoor',     'Relationship Manager - New Delhi',  57000.00, '2021-03-14'),
(9,  'Prakash Naidu',   'Accountant - Kolkata',              48000.00, '2017-09-05'),
(10, 'Rekha Banerjee',  'Customer Service - Chennai',        30000.00, '2022-05-18'),
(11, 'Vivek Malhotra',  'Security Officer - Hyderabad',      25000.00, '2021-10-01'),
(12, 'Anjali Saxena',   'Clerk - Bengaluru',                 28000.00, '2023-02-07'),
(13, 'Imran Sheikh',    'Teller - Mumbai',                   36000.00, '2023-07-10'),
(14, 'Harish Goud',     'Branch Manager - Ahmedabad',        90000.00, '2023-09-01'),
(15, 'Tanvi Bhat',      'Loan Officer - New Delhi',          60000.00, '2023-11-20'),
(16, 'Gaurav Sinha',    'Relationship Manager - Kolkata',    54000.00, '2024-03-04'),
(17, 'Pallavi Rao',     'Customer Service - Pune',           31000.00, '2024-08-19');

-- Accounts
INSERT INTO Accounts (account_id, customer_id, account_type, balance, opening_date) VALUES
(101, 1,  'Savings',       125000.50, '2021-01-20'),
(102, 1,  'Current',       450000.00, '2021-02-10'),
(103, 2,  'Savings',        78500.75, '2021-03-25'),
(104, 3,  'Savings',       210000.00, '2021-06-15'),
(105, 4,  'Current',       890000.25, '2021-08-10'),
(106, 5,  'Savings',        45000.00, '2022-01-25'),
(107, 6,  'Savings',       156700.40, '2022-03-05'),
(108, 7,  'Fixed Deposit', 500000.00, '2022-05-20'),
(109, 8,  'Savings',        32000.00, '2022-08-05'),
(110, 9,  'Current',       275000.80, '2022-09-18'),
(111, 10, 'Savings',        89000.00, '2023-01-15'),
(112, 11, 'Savings',       134500.60, '2023-03-25'),
(113, 12, 'Fixed Deposit', 300000.00, '2023-06-01'),
(114, 13, 'Savings',        67800.25, '2023-08-10'),
(115, 14, 'Savings',        92300.00, '2024-01-25'),
(116, 15, 'Current',       620000.00, '2024-04-18'),
(117, 3,  'Fixed Deposit', 400000.00, '2022-02-14'),
(118, 7,  'Savings',       185000.90, '2022-06-01'),
(119, 10, 'Current',       340000.00, '2023-02-20'),
(120, 5,  'Fixed Deposit', 250000.00, '2023-04-12'),
(121, 6,  'Savings',            0.00, '2024-11-05'),
(122, 8,  'Savings',          500.00, '2024-12-10'),
(123, 12, 'Current',            0.00, '2025-01-15');

-- Transactions
INSERT INTO Transactions (transaction_id, account_id, transaction_type, amount, transaction_date) VALUES
(1001, 101, 'Deposit',     25000.00, '2024-01-05'),
(1002, 101, 'Withdrawal',   5000.00, '2024-01-12'),
(1003, 102, 'Deposit',    100000.00, '2024-01-15'),
(1004, 103, 'Deposit',     15000.00, '2024-02-01'),
(1005, 103, 'Withdrawal',   8000.00, '2024-02-10'),
(1006, 104, 'Deposit',     50000.00, '2024-02-14'),
(1007, 105, 'Withdrawal',  75000.00, '2024-02-20'),
(1008, 106, 'Deposit',     12000.00, '2024-03-03'),
(1009, 107, 'Withdrawal',  20000.00, '2024-03-10'),
(1010, 108, 'Deposit',    200000.00, '2024-03-15'),
(1011, 109, 'Deposit',      6500.00, '2024-03-22'),
(1012, 110, 'Withdrawal',  45000.00, '2024-04-02'),
(1013, 111, 'Deposit',     30000.00, '2024-04-08'),
(1014, 112, 'Deposit',     22000.00, '2024-04-15'),
(1015, 112, 'Withdrawal',  10000.00, '2024-04-25'),
(1016, 113, 'Deposit',    150000.00, '2024-05-05'),
(1017, 114, 'Withdrawal',  12000.00, '2024-05-12'),
(1018, 115, 'Deposit',     18000.00, '2024-05-20'),
(1019, 116, 'Deposit',    250000.00, '2024-06-01'),
(1020, 116, 'Withdrawal', 100000.00, '2024-06-10'),
(1021, 117, 'Deposit',     80000.00, '2024-06-18'),
(1022, 118, 'Withdrawal',  35000.00, '2024-07-02'),
(1023, 119, 'Deposit',     90000.00, '2024-07-14'),
(1024, 120, 'Deposit',     50000.00, '2024-07-25'),
(1025, 101, 'Deposit',     40000.00, '2024-08-05'),
(1026, 104, 'Withdrawal',  25000.00, '2024-08-12'),
(1027, 107, 'Deposit',     60000.00, '2024-09-01'),
(1028, 110, 'Deposit',    120000.00, '2024-09-15'),
(1029, 115, 'Withdrawal',   9000.00, '2024-10-03'),
(1030, 102, 'Withdrawal', 150000.00, '2024-10-20'),
(1031, 101, 'Withdrawal',  10000.00, '2024-11-08'),
(1032, 101, 'Deposit',     30000.00, '2024-12-02'),
(1033, 103, 'Deposit',     20000.00, '2024-12-18'),
(1034, 105, 'Deposit',    300000.00, '2025-01-10'),
(1035, 107, 'Withdrawal',  15000.00, '2025-01-22'),
(1036, 111, 'Withdrawal',  12000.00, '2025-02-05'),
(1037, 112, 'Deposit',     45000.00, '2025-02-14'),
(1038, 116, 'Deposit',    175000.00, '2025-03-03'),
(1039, 118, 'Deposit',     70000.00, '2025-03-17'),
(1040, 119, 'Withdrawal',  60000.00, '2025-04-09'),
(1041, 101, 'Deposit',     15000.00, '2025-04-21'),
(1042, 104, 'Deposit',     85000.00, '2025-05-06'),
(1043, 110, 'Withdrawal',  30000.00, '2025-05-19'),
(1044, 114, 'Deposit',     25000.00, '2025-06-02'),
(1045, 102, 'Deposit',    200000.00, '2025-06-16');

-- Loans
INSERT INTO Loans (loan_id, customer_id, loan_amount, interest_rate, loan_date) VALUES
(1,  1,   500000.00,  8.50, '2022-01-10'),
(2,  2,   250000.00,  9.25, '2022-04-15'),
(3,  3,  1200000.00,  7.75, '2022-07-20'),
(4,  4,   800000.00,  8.00, '2022-10-05'),
(5,  5,   150000.00, 10.50, '2023-01-18'),
(6,  7,  2000000.00,  7.50, '2023-03-12'),
(7,  9,   350000.00,  9.00, '2023-06-25'),
(8,  10,  600000.00,  8.25, '2023-09-08'),
(9,  11,  450000.00,  8.75, '2023-11-30'),
(10, 13,  300000.00,  9.50, '2024-02-14'),
(11, 14, 1000000.00,  7.90, '2024-05-22'),
(12, 15,  750000.00,  8.40, '2024-08-09'),
(13, 7,   500000.00,  8.10, '2024-11-15'),
(14, 3,   300000.00,  8.60, '2025-02-10');
 