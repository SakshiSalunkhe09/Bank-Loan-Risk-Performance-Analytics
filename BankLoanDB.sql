CREATE DATABASE BankLoanDB;
USE BankLoanDB;
CREATE TABLE Loan_Data (
    Loan_ID INT PRIMARY KEY,
    Customer_ID INT,
    Customer_Name VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    State VARCHAR(50),
    Loan_Type VARCHAR(50),
    Loan_Amount DECIMAL(12,2),
    Interest_Rate DECIMAL(5,2),
    Loan_Term INT,
    Loan_Status VARCHAR(20),
    Monthly_Income DECIMAL(10,2),
    Credit_Score INT,
    Application_Date DATE,
    Approval_Date DATE
);
SHOW TABLES;
DESC Loan_Data;
INSERT INTO Loan_Data
VALUES
(
101,
1001,
'Rahul Sharma',
'Male',
35,
'Maharashtra',
'Home Loan',
2500000,
8.5,
240,
'Approved',
80000,
750,
'2026-01-10',
'2026-01-15'
);
SELECT * FROM Loan_Data;
INSERT INTO Loan_Data
VALUES
(102,1002,'Priya Patil','Female',29,'Maharashtra','Personal Loan',450000,11.5,60,'Approved',65000,720,'2026-01-12','2026-01-16'),

(103,1003,'Amit Shah','Male',45,'Gujarat','Business Loan',1800000,9.75,84,'Approved',95000,780,'2026-01-15','2026-01-20'),

(104,1004,'Neha Joshi','Female',32,'Karnataka','Education Loan',800000,7.5,120,'Approved',55000,690,'2026-01-18','2026-01-25'),

(105,1005,'Rohan Mehta','Male',27,'Delhi','Vehicle Loan',650000,10.25,60,'Rejected',42000,610,'2026-01-20',NULL),

(106,1006,'Sneha Kulkarni','Female',38,'Maharashtra','Home Loan',3200000,8.25,240,'Approved',110000,810,'2026-01-22','2026-01-27'),

(107,1007,'Vikas Verma','Male',41,'Uttar Pradesh','Personal Loan',300000,12.5,48,'Rejected',48000,590,'2026-01-25',NULL),

(108,1008,'Anjali Rao','Female',26,'Karnataka','Education Loan',600000,7.25,120,'Approved',50000,735,'2026-01-28','2026-02-03'),

(109,1009,'Karan Singh','Male',52,'Punjab','Home Loan',2100000,8.75,180,'Approved',125000,770,'2026-02-01','2026-02-06'),

(110,1010,'Pooja Deshmukh','Female',34,'Maharashtra','Vehicle Loan',900000,9.5,72,'Pending',70000,680,'2026-02-05',NULL);
SELECT COUNT(*) AS Total_Loans
FROM Loan_Data;
USE BankLoanDB;
CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    State VARCHAR(50),
    City VARCHAR(50),
    Employment_Type VARCHAR(50),
    Monthly_Income DECIMAL(12,2),
    Credit_Score INT,
    Existing_Loans INT,
    Dependents INT
);
SHOW TABLES;
DESC Customers;
CREATE TABLE Branches (
    Branch_ID INT PRIMARY KEY,
    Branch_Name VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    Branch_Manager VARCHAR(100)
);
SELECT COUNT(*) AS Total_Loans
FROM Loan_Data;
SELECT AVG(Loan_Amount) AS Avg_Loan_Amount
FROM Loan_Data;
SELECT SUM(Loan_Amount) AS Total_Loan_Amount
FROM Loan_Data;
SELECT MAX(Loan_Amount) AS Highest_Loan
FROM Loan_Data;
SELECT MIN(Loan_Amount) AS Lowest_Loan
FROM Loan_Data;
SELECT Loan_Status,
       COUNT(*) AS Total_Count
FROM Loan_Data
GROUP BY Loan_Status;
SELECT 
    ROUND(
        (SUM(CASE WHEN Loan_Status = 'Approved' THEN 1 ELSE 0 END) * 100.0)
        / COUNT(*),
        2
    ) AS Approval_Rate
FROM Loan_Data;
SELECT State,
       COUNT(*) AS Total_Loans
FROM Loan_Data
GROUP BY State
ORDER BY Total_Loans DESC;
SELECT State,
       ROUND(AVG(Loan_Amount),2) AS Avg_Loan_Amount
FROM Loan_Data
GROUP BY State
ORDER BY Avg_Loan_Amount DESC;
SELECT *
FROM Customers;
INSERT INTO Customers
VALUES
(1001,'Rahul Sharma','Male',35,'Maharashtra','Mumbai','Salaried',80000,750,1,2),
(1002,'Priya Patil','Female',29,'Maharashtra','Pune','Salaried',65000,720,0,1),
(1003,'Amit Shah','Male',45,'Gujarat','Ahmedabad','Business',95000,780,2,3),
(1004,'Neha Joshi','Female',32,'Karnataka','Bangalore','Salaried',55000,690,1,0),
(1005,'Rohan Mehta','Male',27,'Delhi','Delhi','Salaried',42000,610,0,0),
(1006,'Sneha Kulkarni','Female',38,'Maharashtra','Nagpur','Business',110000,810,2,2),
(1007,'Vikas Verma','Male',41,'Uttar Pradesh','Lucknow','Self-Employed',48000,590,1,3),
(1008,'Anjali Rao','Female',26,'Karnataka','Mysore','Salaried',50000,735,0,0),
(1009,'Karan Singh','Male',52,'Punjab','Chandigarh','Business',125000,770,3,2),
(1010,'Pooja Deshmukh','Female',34,'Maharashtra','Nashik','Salaried',70000,680,1,1);
SELECT COUNT(*) AS Total_Customers
FROM Customers;
SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.State,
    l.Loan_Amount,
    l.Loan_Status
FROM Customers c
INNER JOIN Loan_Data l
ON c.Customer_ID = l.Customer_ID;
SELECT
    Customer_Name,
    Monthly_Income,
    State
FROM Customers
ORDER BY Monthly_Income DESC;
SELECT State,
       COUNT(*) AS Total_Customers
FROM Customers
GROUP BY State
HAVING COUNT(*) > 1;
SELECT State,
       COUNT(*) AS Total_Customers
FROM Customers
GROUP BY State
HAVING COUNT(*) > 1
ORDER BY Total_Customers DESC;
SELECT State,
       Loan_Status,
       COUNT(*) AS Total_Loans
FROM Loan_Data
GROUP BY State, Loan_Status
ORDER BY State;
SELECT Loan_Type,
       ROUND(AVG(Loan_Amount),2) AS Avg_Loan_Amount
FROM Loan_Data
GROUP BY Loan_Type
ORDER BY Avg_Loan_Amount DESC;
SELECT
    c.State,
    ROUND(AVG(l.Loan_Amount),2) AS Avg_Loan_Amount
FROM Customers c
INNER JOIN Loan_Data l
ON c.Customer_ID = l.Customer_ID
GROUP BY c.State
ORDER BY Avg_Loan_Amount DESC;
SELECT
    c.State,
    ROUND(AVG(l.Loan_Amount),2) AS Avg_Loan_Amount
FROM Customers c
INNER JOIN Loan_Data l
ON c.Customer_ID = l.Customer_ID
GROUP BY c.State
ORDER BY Avg_Loan_Amount DESC;
SELECT
    c.State,
    COUNT(*) AS Total_Loans,
    SUM(CASE
            WHEN l.Loan_Status = 'Approved'
            THEN 1
            ELSE 0
        END) AS Approved_Loans
FROM Customers c
INNER JOIN Loan_Data l
ON c.Customer_ID = l.Customer_ID
GROUP BY c.State;
SELECT
    Loan_Status,
    COUNT(*) AS Total_Loans
FROM Loan_Data
GROUP BY Loan_Status;
select * from Loan_Data;
select * from customers;
SELECT Customer_Name,
       Loan_Amount
FROM Loan_Data
WHERE Loan_Amount >
(
    SELECT AVG(Loan_Amount)
    FROM Loan_Data
);
SELECT Customer_Name,
       Loan_Amount
FROM Loan_Data
WHERE Loan_Amount =
(
    SELECT MAX(Loan_Amount)
    FROM Loan_Data
);
SELECT c.Customer_Name,
       l.Loan_Amount,
       c.Credit_Score
FROM Customers c
INNER JOIN Loan_Data l
ON c.Customer_ID = l.Customer_ID
WHERE l.Loan_Status = 'Approved'
AND c.Credit_Score > 700;
SELECT Loan_Type,
       SUM(Loan_Amount) AS Total_Loan_Amount
FROM Loan_Data
GROUP BY Loan_Type
ORDER BY Total_Loan_Amount DESC;
SELECT State,
       ROUND(AVG(Credit_Score),2) AS Avg_Credit_Score
FROM Customers
GROUP BY State
ORDER BY Avg_Credit_Score DESC;
SELECT Customer_Name,
       Existing_Loans
FROM Customers
WHERE Existing_Loans > 1;
SELECT State,
       ROUND(
           SUM(CASE
                   WHEN Loan_Status = 'Approved'
                   THEN 1
                   ELSE 0
               END) * 100.0 /
           COUNT(*),
           2
       ) AS Approval_Percentage
FROM Loan_Data
GROUP BY State;
SELECT Customer_Name,
       Loan_Amount
FROM Loan_Data
ORDER BY Loan_Amount DESC
LIMIT 3;
SELECT Employment_Type,
       ROUND(AVG(Monthly_Income),2) AS Avg_Income
FROM Customers
GROUP BY Employment_Type
ORDER BY Avg_Income DESC;
SELECT Loan_ID,
       Customer_Name,
       DATEDIFF(Approval_Date, Application_Date) AS Processing_Days
FROM Loan_Data
WHERE Approval_Date IS NOT NULL;
SELECT Customer_Name,
       Loan_Amount,
       RANK() OVER(ORDER BY Loan_Amount DESC) AS Loan_Rank
FROM Loan_Data;
SELECT Customer_Name,
       Loan_Amount,
       DENSE_RANK() OVER(ORDER BY Loan_Amount DESC) AS Loan_Rank
FROM Loan_Data;
SELECT Customer_Name,
       Loan_Amount,
       ROW_NUMBER() OVER(ORDER BY Loan_Amount DESC) AS Row_Num
FROM Loan_Data;
SELECT Customer_Name,
       Loan_Amount,
       SUM(Loan_Amount)
       OVER(ORDER BY Loan_Amount) AS Running_Total
FROM Loan_Data;
SELECT Customer_Name,
       State,
       Loan_Amount,
       AVG(Loan_Amount)
       OVER(PARTITION BY State) AS State_Avg
FROM Loan_Data;
WITH ApprovedLoans AS
(
    SELECT *
    FROM Loan_Data
    WHERE Loan_Status = 'Approved'
)
SELECT *
FROM ApprovedLoans;
WITH StateLoanSummary AS
(
    SELECT State,
           SUM(Loan_Amount) AS Total_Loan
    FROM Loan_Data
    GROUP BY State
)
SELECT *
FROM StateLoanSummary;
WITH HighIncomeCustomers AS
(
    SELECT *
    FROM Customers
    WHERE Monthly_Income > 70000
)
SELECT Customer_Name,
       Monthly_Income
FROM HighIncomeCustomers;
SELECT State,
       SUM(Loan_Amount) AS Total_Loan
FROM Loan_Data
GROUP BY State
ORDER BY Total_Loan DESC
LIMIT 1;
SELECT Loan_Type,
       COUNT(*) AS Total_Count
FROM Loan_Data
GROUP BY Loan_Type
ORDER BY Total_Count DESC
LIMIT 1;
SELECT ROUND(
       SUM(CASE
               WHEN Loan_Status='Rejected'
               THEN 1
               ELSE 0
           END) * 100.0 /
       COUNT(*),2
       ) AS Rejection_Rate
FROM Loan_Data;
SELECT *
FROM Loan_Data
WHERE Loan_Status = 'Pending';
SELECT Customer_Name,
       Credit_Score,
       State
FROM Customers c
WHERE Credit_Score >
(
    SELECT AVG(Credit_Score)
    FROM Customers
    WHERE State = c.State
);
SELECT
COUNT(*) AS Total_Loans,
SUM(Loan_Amount) AS Total_Loan_Amount,
AVG(Loan_Amount) AS Avg_Loan_Amount,
SUM(CASE WHEN Loan_Status='Approved' THEN 1 ELSE 0 END) AS Approved_Loans,
SUM(CASE WHEN Loan_Status='Rejected' THEN 1 ELSE 0 END) AS Rejected_Loans,
SUM(CASE WHEN Loan_Status='Pending' THEN 1 ELSE 0 END) AS Pending_Loans
FROM Loan_Data;
INSERT INTO Branches
VALUES
(1,'Mumbai Central','Mumbai','Maharashtra','Rajesh Gupta'),
(2,'Pune Main','Pune','Maharashtra','Snehal Patil'),
(3,'Ahmedabad Branch','Ahmedabad','Gujarat','Amit Trivedi'),
(4,'Bangalore Branch','Bangalore','Karnataka','Rohit Rao'),
(5,'Delhi Branch','Delhi','Delhi','Manish Sharma');
ALTER TABLE Loan_Data
ADD Branch_ID INT;
UPDATE Loan_Data SET Branch_ID = 1 WHERE Loan_ID IN (101,106);
UPDATE Loan_Data SET Branch_ID = 2 WHERE Loan_ID IN (102,110);
UPDATE Loan_Data SET Branch_ID = 3 WHERE Loan_ID IN (103);
UPDATE Loan_Data SET Branch_ID = 4 WHERE Loan_ID IN (104,108);
UPDATE Loan_Data SET Branch_ID = 5 WHERE Loan_ID IN (105,107,109);
ALTER TABLE Loan_Data
ADD CONSTRAINT fk_branch
FOREIGN KEY (Branch_ID)
REFERENCES Branches(Branch_ID);
SELECT
    b.Branch_Name,
    SUM(l.Loan_Amount) AS Total_Loan_Amount
FROM Loan_Data l
JOIN Branches b
ON l.Branch_ID = b.Branch_ID
GROUP BY b.Branch_Name
ORDER BY Total_Loan_Amount DESC;
SELECT
    b.Branch_Name,
    ROUND(
        SUM(CASE WHEN l.Loan_Status='Approved' THEN 1 ELSE 0 END)
        *100.0/COUNT(*),
        2
    ) AS Approval_Rate
FROM Loan_Data l
JOIN Branches b
ON l.Branch_ID=b.Branch_ID
GROUP BY b.Branch_Name;
SELECT
    b.Branch_Name,
    SUM(l.Loan_Amount) AS Total_Loan_Amount
FROM Loan_Data l
JOIN Branches b
ON l.Branch_ID=b.Branch_ID
GROUP BY b.Branch_Name
ORDER BY Total_Loan_Amount DESC
LIMIT 1;
SELECT
    b.Branch_Name,
    ROUND(AVG(l.Loan_Amount),2) AS Avg_Loan_Amount
FROM Loan_Data l
JOIN Branches b
ON l.Branch_ID=b.Branch_ID
GROUP BY b.Branch_Name
ORDER BY Avg_Loan_Amount DESC;
SELECT
    b.Branch_Name,
    l.Loan_Status,
    COUNT(*) AS Total_Loans
FROM Loan_Data l
JOIN Branches b
ON l.Branch_ID=b.Branch_ID
GROUP BY b.Branch_Name,l.Loan_Status
ORDER BY b.Branch_Name;
SELECT
    b.Branch_Name,
    COUNT(*) AS Approved_Loans
FROM Loan_Data l
JOIN Branches b
ON l.Branch_ID=b.Branch_ID
WHERE l.Loan_Status='Approved'
GROUP BY b.Branch_Name
ORDER BY Approved_Loans DESC
LIMIT 1;
SELECT * FROM Customers;
SELECT * FROM Loan_Data;
SELECT * FROM Branches;