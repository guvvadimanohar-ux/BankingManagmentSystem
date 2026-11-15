--  Top 5 customers with highest balance
SELECT c.customer_id, c.name, SUM(a.balance) AS total_balance
FROM Customers c
JOIN Accounts a ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_balance DESC
LIMIT 5;

--  Most active customers (by number of transactions)
SELECT c.customer_id, c.name, COUNT(t.transaction_id) AS total_transactions
FROM Customers c
JOIN Accounts a     ON c.customer_id = a.customer_id
JOIN Transactions t ON a.account_id = t.account_id
GROUP BY c.customer_id, c.name
ORDER BY total_transactions DESC;

--  Monthly transaction report
SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
       COUNT(*) AS total_transactions,
       SUM(CASE WHEN transaction_type = 'Deposit'    THEN amount ELSE 0 END) AS total_deposits,
       SUM(CASE WHEN transaction_type = 'Withdrawal' THEN amount ELSE 0 END) AS total_withdrawals
FROM Transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY month;

--  Branch with highest deposits
SELECT b.branch_id, b.branch_name, SUM(t.amount) AS total_deposits
FROM Transactions t
JOIN Accounts a  ON t.account_id = a.account_id
JOIN Customers c ON a.customer_id = c.customer_id
JOIN Branches b  ON c.address LIKE CONCAT('%', b.location, '%')
WHERE t.transaction_type = 'Deposit'
GROUP BY b.branch_id, b.branch_name
ORDER BY total_deposits DESC
LIMIT 1;

--  Customer transaction analysis
SELECT c.customer_id,
       c.name,
       COUNT(t.transaction_id) AS total_transactions,
       SUM(CASE WHEN t.transaction_type = 'Deposit'    THEN t.amount ELSE 0 END) AS total_deposits,
       SUM(CASE WHEN t.transaction_type = 'Withdrawal' THEN t.amount ELSE 0 END) AS total_withdrawals,
       SUM(CASE WHEN t.transaction_type = 'Deposit' THEN t.amount ELSE -t.amount END) AS net_flow,
       ROUND(AVG(t.amount), 2) AS avg_transaction_amount
FROM Customers c
JOIN Accounts a     ON c.customer_id = a.customer_id
JOIN Transactions t ON a.account_id = t.account_id
GROUP BY c.customer_id, c.name
ORDER BY total_transactions DESC;