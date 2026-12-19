# Banking Management System

A MySQL practice project that models customers, accounts, transactions, and loans, with separate employee and branch tables. It includes SQL for everyday queries, account reporting, views, stored procedures, and a database permissions example. It is not a banking app or a production security design.

## Project files

| File | Purpose |
| --- | --- |
| [Table creation and seed SQL](banking%20man%20sys/tablecreation.sql) | Defines six tables, adds sample rows, and links accounts and loans to customers and transactions to accounts |
| [Query examples](banking%20man%20sys/basicquery.sql) | Filters, joins, subqueries, aggregate queries, update and delete examples, views, and stored procedures |
| [Reporting SQL](banking%20man%20sys/report%3Aanalysi.sql) | Top balances, transaction activity, monthly deposit/withdrawal totals, and customer cash-flow summaries |
| [Permissions example](banking%20man%20sys/useraccess.sql) | Demonstrates distinct analyst and teller privileges |
| [ER diagram](banking%20man%20sys/ERR%20DIAGRAM.png), [Excel workbook](banking%20man%20sys/BMS%21.xlsx), and [project PDF](banking%20man%20sys/BMS.pdf) | Schema and supporting deliverables |

## Work through the SQL locally

1. Create and select a new scratch database in MySQL before running `tablecreation.sql`; the script defines and seeds tables but does not select a database.
2. Run the read-only sections of `basicquery.sql` and the reporting script first. The query examples use inconsistent table-name casing. On a case-sensitive installation, match the identifiers in the schema (for example, `Accounts`). The above-average-balance example also uses singular `account`; it needs to reference `Accounts`.
3. Review and run the mutation, view, and procedure sections individually as needed. The UPDATE and DELETE examples can change the seed rows, so don't run them against data you want to retain.
4. Treat `useraccess.sql` as reference material. It contains example passwords and assumes particular privilege targets. Use your own credentials and verify the database, views, and procedures before adapting its statements to a disposable local instance.

**Model limitation:** Employees and accounts do not have branch foreign keys. The employee and branch-report examples infer branch associations from text in the position or customer address; they are not authoritative branch mappings.
