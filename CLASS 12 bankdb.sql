-- CREATE DATABASE mybankdb;
use mybankdb;
SELECT * FROM Customers;
SELECT * FROM ACCOUNTS;
SELECT * FROM TRANSACTIONS;
SELECT * FROM LOANS;
SELECT * FROM  CREDITCARDS;
SELECT * FROM BRANCHES;
SELECT * FROM ATMS;

-- Calculate total number of customers
SELECT COUNT(*) AS Totalcustomers FROM customers;
  
 -- Calculate total number of accounts
 SELECT COUNT(*) AS TotalACCOUNTS FROM ACCOUNTS;

-- Calculate total loan amount
SELECT SUM(Amount) AS TotalloansAmount FROM loans;

-- Calculate total credit limit across all credit cards
SELECT SUM(Creditlimit) AS TotalCreditlimit FROM Creditcards;
 
 -- Find all active accounts
SELECT * FROM Accounts WHERE status = 'ACTIVE';

-- Final all accounts made on 15th Jan 2023
SELECT * FROM Transactions WHERE TransactionDate > '2023-01-15';

-- Find loans with interest rates above 5.0
SELECT * FROM loans where interestRATE > 5.0;

-- Find credit cards with balances exceeding the credit limit
SELECT * FROM CREDITCARDS WHERE balance > creditlimit;

-- Retrieve customer details along with their accounts
SELECT c.customerID,C.Name,c.AGE,a.AccountNumber,a.ACCOUNTTYPE,A.Balance
FROM Customers 
JOIN Accounts a ON C.customerID = A.CUSTOMERID;

-- Retrieve transaction details along with associated account and customer information
SELECT t.transactionID,t.transactionDate,t.Amount,t.TYPE,T.description,
a.AccountNumber,a.accounttype,c.name AS customername
FROM transactionS T
JOIN Accounts a ON t.accountnumber = a.accountnumber
JOIN customerS C ON A.customerID =C.customerID;

-- Top 10 Customers with highest loan amount
SELECT c.NAME,L.AMOUNT AS loanAmount
FROM Customers c
JOIN LOANS L ON C.CUSTOMERID =L.CUSTOMERID
ORDER BY L.AMOUNT DESC
LIMIT 10;

SET SQL_SAFE_UPDATES =0;

-- Delete inactive accounts
DELETE FROM Accounts
WHERE STATUS ='INACTIVE';

-- Find customers with multiple accounts
SELECT c.CUSTOMERID,C.NAME,COUNT(a.AccountNumber) AS NumAccounts
FROM Customers c
JOIN ACCOUNTS a ON c.customerID = A.CustomerId
GROUP BY c.CUSTOMERID, C.NAME
HAVING COUNT(A.ACCOUNTNUMBER) > 1;

-- Print the first 3 characters of Name from Customers table
SELECT SUBSTRING(NAME,1,3) AS FRISTTHREECHARACTERSOFNAME
FROM CUSTOMERS;

-- Print the Name from Customers table into two columns FirstName and LastName
SELECT
      SUBSTRING_INDEX(NAME,' ',1) AS FIRSTNAME,
      SUBSTRING_INDEX(NAME,' ',1) AS LASTNAME
FROM CUSTOMERS;

-- SQL query to show only odd rows from Customers Table
SELECT * FROM CUSTOMERS
WHERE MOD(CUSTOMERID,2) <> 0;

-- SQL query to determine the 5th highest Loan Amount without using LIMIT keyword
SELECT DISTINCT Amount
FROM loans L1
WHERE 5 =(
          SELECT COUNT(DISTINcT Amount)
          FROM loans L2
          WHERE L2.Amount >= l1.Amount
          );
          
          
 -- SQL query to show the second highest Loan from the Loans table using sub-query         
SELECT MAX(Amount) AS SecondHighestlooan
FROM LOANS
WHERE AMOUNT <(
     SELECT MAX(Amount)
     FROM LOANS
     );
     
     --  SQL query to list CustomerID whose account is INACTIVE
     SELECT CUSTOMERID
     FROM Accounts
     WHERE status ='inactive';
     
     
     -- SQL query to fetch the first row of the Customers table
     SELECT *
     FROM CUSTOMERS
     LIMIT 1;
     
     -- SQL query to show the current date and time
     SELECT NOW() AS CurrentDateTime;
     
     -- SQL query to create a new table which consists of data and structure copied from the Customers
    CREATE TABLE Customersclone LIKE Customers;
	INSERT INTO Customersclone  SELECT *  FROM Customers;
    
    
	-- SQL query to calculate how many days are remaining for customers to pay off the loans
     SELECT 
       CustomerID,
       DATEDIFF(ENDDATE,CURDATE()) AS DATRemaining
       FROM loans
       WHERE Enddate > curdate();
       
       -- Query to find the latest transaction date for each account
       SELECT accountNumber,MAX(TRAnsactiondate) as lestestTRAnsactiondate
       FROM TRAnsactionS
       GROUP BY Accountnumber;
       
       -- Find the average age of customers
       SELECT AVG(Age) AS AverageAGE
       FROM Customers;
       
       -- Find accounts with less than minimum amount for accounts opened before 1st Jan 2022
       SELECT Accountnumber,Balance
       FROM Accounts
       WHERE Balance < 25000
       AND opendate <='2022-01-01';
        
        -- Find loans that are currently active
      SELECT *
     FROM loans
     WHERE Enddate >= curdate()
     AND Status ='Active';
     
     -- Find the total amount of transactions for each account for a specific month
	SELECT AccountNumber,SUM(Amount) AS TotalAmount
     FROM Transactions
     WHERE MONTH(TransactionDATE) = 6
     AND YEAR (TransactionDATE) =2023
     GROUP BY Accountnumber;
     
     -- Find the average credit card balance for each customer
     SELECT CustomerID,AVG(Balance) AS averageCreditcardbalance
     FROM CREDITCARDS
     GROUP BY CustomerID;
     
     -- Find the number of Inactive ATMs per location
     SELECT LOCATION,COUNT(*) AS NUMBEROFACTIVEATMS
     FROM ATMS
     WHERE STATUS = 'OUT OF SERVICE'
     GROUP BY LOCATION;
     
     
     -- Categorize customers into three agr groups
     SELECT 
      NAME,
      AGE,
      CASE
      WHEN age < 30 THEN 'Below 30'
      WHEN age BETWEEN 30 AND 60 THEN '30 TO 60'
      ELSE 'ABOVE 60'
      END AS AGE_GROUP
      FROM CUSTOMERS;
	
     

