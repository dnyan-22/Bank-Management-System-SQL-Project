
create database BankingManagementSystem
USE BankingManagementSystem;

CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    PhoneNo VARCHAR(15),
    City VARCHAR(50),
    AccountType VARCHAR(20),
    AccountNo INT
);

insert into Customers values
(1,'Rahul Sharma','9876543210','Pune','Savings',1001),
(2,'Sneha Patil','9988776655','Mumbai','Current',1002),
(3,'Aman Verma','9123456780','Nagpur','Savings',1003),
(4,'Priya Singh','9012345678','Delhi','Current',1004),
(5,'Karan Mehta','9871203456','Hyderabad','Savings',1005),
(6,'Neha Joshi','9988001122','Pune','Current',1006),
(7,'Rohit Kumar','9765432109','Bangalore','Savings',1007),
(8,'Pooja Sharma','9876540001','Chennai','Savings',1008),
(9,'Vivek Shah','9001122334','Ahmedabad','Current',1009),
(10,'Anjali Verma','9988771100','Jaipur','Savings',1010);

select * from customers;

create table Accounts
(
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    Balance DECIMAL(12,2),
    OpenDate DATE,
    FOREIGN KEY(CustomerID)
    REFERENCES Customers(CustomerID)
);

insert into Accounts values
(1001,1,55000,'2025-01-10'),
(1002,2,120000,'2024-11-20'),
(1003,3,35000,'2025-03-15'),
(1004,4,98000,'2025-02-01'),
(1005,5,75000,'2025-01-25'),
(1006,6,150000,'2024-12-18'),
(1007,7,42000,'2025-04-10'),
(1008,8,88000,'2025-05-05'),
(1009,9,200000,'2024-09-30'),
(1010,10,67000,'2025-03-22');

select * from Accounts;


create table Transactions
(
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionType VARCHAR(20),
    Amount DECIMAL(12,2),
    TransactionDate DATE,
    FOREIGN KEY(AccountID)
    REFERENCES Accounts(AccountID)
);

insert into Transactions values
(1,1001,'Deposit',10000,'2026-06-01'),
(2,1001,'Withdraw',5000,'2026-06-02'),
(3,1002,'Deposit',25000,'2026-06-02'),
(4,1003,'Withdraw',3000,'2026-06-03'),
(5,1004,'Deposit',15000,'2026-06-04'),
(6,1005,'Deposit',12000,'2026-06-05'),
(7,1006,'Withdraw',7000,'2026-06-05'),
(8,1007,'Deposit',9000,'2026-06-06'),
(9,1008,'Withdraw',4500,'2026-06-06'),
(10,1009,'Deposit',30000,'2026-06-07'),
(11,1010,'Withdraw',2000,'2026-06-07'),
(12,1002,'Withdraw',10000,'2026-06-08'),
(13,1003,'Deposit',5000,'2026-06-08'),
(14,1005,'Withdraw',3500,'2026-06-09'),
(15,1007,'Deposit',15000,'2026-06-09');

select * from Transactions;

create table Loans
(
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanAmount DECIMAL(12,2),
    LoanType VARCHAR(50),
    FOREIGN KEY(CustomerID)
    REFERENCES Customers(CustomerID)
);

insert into Loans values
(1,1,500000,'Home Loan'),
(2,2,200000,'Car Loan'),
(3,4,100000,'Education Loan'),
(4,5,300000,'Business Loan'),
(5,6,150000,'Personal Loan'),
(6,8,250000,'Home Loan'),
(7,9,400000,'Business Loan'),
(8,10,180000,'Car Loan');

select * from Loans;

/*Q1. Display Customer Names, Account Numbers and Balances using (INNER JOIN) */

select C.CustomerName, A.AccountID, A.Balance
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID;

/* Q2. Find Top 3 Customers with Highest Account Balance */

select top 3 C.CustomerName, A.Balance
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID
order by A.Balance desc;

/* Q3. Show All Customers Who Have Taken Loans along withh Loan amount and loan type */

select C.CustomerName, L.LoanAmount, L.LoanType
from Customers C
inner join Loans L
on C.CustomerID = L.CustomerID;

/* Q4. Find the Total Deposit Amount and Withdraw Amount Separately */

select TransactionType, sum(Amount) as TotalAmount
from Transactions
group by TransactionType;

/* Q5. Display Customer-wise Total Transaction Amount using GROUP BY */

select C.CustomerName, sum(T.Amount) AS TotalTransactionAmount
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID
inner join Transactions T
on A.AccountID = T.AccountID
group by C.CustomerName;

/*Q6. Find Customers Whose Balances are Greater Than Average Bank Balance */

select C.CustomerName, A.Balance
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID
where A.Balance >
(
    select avg(Balance)
    from Accounts
);

/* Q7. Show the Highest Transaction AMount performed by Each Customer */

select C.CustomerName, max(T.Amount) as HighestTransaction
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID
inner join Transactions T
on A.AccountID = T.AccountID
group by C.CustomerName;

/* Q8. Display all Customers Who Have Not Taken Loans Using LEFT JOIN */

select C.CustomerName
from Customers C
left join Loans L
on C.CustomerID = L.CustomerID
where L.CustomerID is null;

/* Q9. Find the Total Number of Transactions Performed by Each Customer */

select C.CustomerName, count(T.TransactionID) as TotalTransactions
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID
inner join Transactions T
on A.AccountID = T.AccountID
group by C.CustomerName;

/* Q10. Rank custmers based on their account balances using RANK() window Function */

select C.CustomerName, A.Balance, rank() over(order by A.Balance desc) as RankNo
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID;

/* Q11. Display Dense Ranking of Customers According to Balance Using DENSE_RANK(). */

select C.CustomerName, A.Balance,
DENSE_RANK() over(order by A.Balance desc) as DenseRankNo
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID;

/* Q12. Show Previous Transaction Amount using LAG() Function */

select TransactionID, Amount, LAG(Amount)
OVER(order by TransactionID)
as PreviousAmount
from Transactions;

/* Q13. Show Next Transaction Amount using LEAD() Function */

select TransactionID, Amount,
LEAD(Amount)
OVER(order by TransactionID)
as NextAmount
from Transactions;

/* Q14. Calculate Running Total of transaction amounts using SUM() , OVER() */

select TransactionID, Amount,
SUM(Amount)
over(order by TransactionID)
as RunningTotal
from Transactions;

/*Q15. Find the Second Highest Account Balance Using SubQuery or Window Function*/

select * from
(
    select Balance,
        DENSE_RANK() over
        ( order by Balance desc)
         as RankNo
    from Accounts
) X
where RankNo = 2;

/* Q16. Find Customers Who Performed  More Than 2 Transactions */

select C.CustomerName,
count(T.TransactionID) as TransactionCount
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID
inner join Transactions T
on A.AccountID = T.AccountID
group by C.CustomerName
having count(T.TransactionID) > 2;

/* Q17. Display Customer-wise Minimum and Maximum Transaction Amounts*/

select C.CustomerName,
    min(T.Amount) as MinimumTransaction,
    max(T.Amount) as MaximumTransaction
from Customers C
inner join Accounts A
on C.CustomerID = A.CustomerID
inner join Transactions T
on A.AccountID = T.AccountID
group by C.CustomerName;