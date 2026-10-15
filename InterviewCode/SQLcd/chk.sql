
-- -- Create a database
-- CREATE DATABASE pract;

-- https://www.datacamp.com/tutorial/normalization-in-sql



--create database Bootcamp;
USE Bootcamp;
-- Use Company database
USE pract;

-- Create tables
-- this table doesn't have a foreign key
CREATE TABLE Customers (
  id INT,
  first_name VARCHAR(40),
  last_name VARCHAR(40),
  age INT,
  country VARCHAR(10),
  CONSTRAINT CustomersPK PRIMARY KEY (id)
);

-- -- add foreign key to the customer_id field
-- -- the foreign key references the id field of the Customers table
-- CREATE TABLE Orders (
--   order_id INT,
--   product VARCHAR(40),
--   total INT,
--   customer_id INT,
--   CONSTRAINT OrdersPK PRIMARY KEY (order_id),
--   FOREIGN KEY (customer_id) REFERENCES Customers(id)
-- );
drop table Bootcamp.dbo.exl_table;

drop table Bootcamp.dbo.pdf_table;

select * from Bootcamp.dbo.exl_table ORDER BY application_date;


select * FROM Bootcamp.dbo.pdf_table ;


select * from Bootcamp.dbo.T_Reconciliation_Results where Reconciliation_Status='Mismatch';

truncate table Bootcamp.dbo.T_Reconciliation_Results;


select * from Bootcamp.dbo.T_Rule_Master;




IF OBJECT_ID('Bootcamp.dbo.T_Reconciliation_Results', 'U') IS NULL
BEGIN
    CREATE TABLE Bootcamp.dbo.T_Reconciliation_Results
    (
        Result_ID BIGINT IDENTITY(1,1) PRIMARY KEY,
 
        Application_ID NVARCHAR(100),
 
        Column_Name NVARCHAR(128),
 
        PDF_Value NVARCHAR(MAX),
        Excel_Value NVARCHAR(MAX),
 
        Reconciliation_Status NVARCHAR(30) NOT NULL,
 
        Remark NVARCHAR(500) NOT NULL,
 
        Created_At DATETIME2 NOT NULL
            DEFAULT SYSDATETIME()
    );
END;



IF OBJECT_ID('Bootcamp.dbo.T_Rule_Master', 'U') IS NULL
BEGIN
    CREATE TABLE Bootcamp.dbo.T_Rule_Master
    (
        Rule_ID INT IDENTITY(1,1) PRIMARY KEY,
        Rule_Name NVARCHAR(100) NOT NULL,
        Source_Column NVARCHAR(128) NOT NULL,
        Data_Type NVARCHAR(30),
        Is_Active BIT NOT NULL DEFAULT 1
    );
END;



INSERT INTO Bootcamp.dbo.T_Rule_Master (Rule_Name, Source_Column, Data_Type) VALUES
('Application ID match','application_id','NVARCHAR'),
('Application Date match','application_date','DATE'),
('Applicant Name match','applicant_name','NVARCHAR'),
('Date of Birth match','date_of_birth','DATE'),
('Gender match','gender','NVARCHAR'),
('Father Name match','father_name','NVARCHAR'),
('PAN match','pan','NVARCHAR'),
('Address match','address','NVARCHAR'),
('Phone match','phone','NVARCHAR'),
('Email match','email','NVARCHAR'),
('Bank Name match','bank_name','NVARCHAR'),
('IFSC match','ifsc','NVARCHAR'),
('Bank Account No match','bank_account_no','NVARCHAR'),
('Loan Amount match','loan_amount','FLOAT'),
('Tenure match','tenure_months','INT'),
('Interest Rate match','interest_rate','FLOAT'),
('Processing Fee match','processing_fee','FLOAT'),
('Insurance match','insurance','FLOAT'),
('Broken Period Interest match','broken_period_interest','FLOAT'),
('Penal Charges match','penal_charges','NVARCHAR'),
('Full Prepayment Charge match','full_prepayment_charge_pct','FLOAT'),
('Swap Charges match','swap_charges','FLOAT'),
('Bounce Charges match','bounce_charges','FLOAT'),
('EMI match','emi','FLOAT'),
('No of EMIs match','no_of_emis','INT'),
('Total Interest match','total_interest','FLOAT'),
('Net Disbursed match','net_disbursed','FLOAT'),
('Total Payable match','total_payable','FLOAT'),
('APR match','apr','FLOAT');
-- -- Insert data
-- -- insert record into table with no foreign key first
INSERT INTO Customers
VALUES
(1, 'John', 'Doe', 31, 'USA'),
(2, 'Robert', 'Luna', 22, 'USA'),
(3, 'Johnny', 'Mod', 41, 'KA');

Select * FROM Customers;

-- -- insert record into table with foreign key constraint in customer_id column
-- -- Insertion Success
-- INSERT INTO Orders
-- VALUES
-- (1, 'Keyboard', 400, 2),
-- (2, 'Mouse', 300, 2),
-- (3, 'Monitor', 12000, 1);


-- CREATE TABLE Departments (
--     department_id INT PRIMARY KEY,
--     department_name VARCHAR(20),
--     location VARCHAR(30),
--     budget INT,
--     established_year INT
-- )

-- insert into Departments (department_id, department_name, location,budget,established_year) values(1,'HR','NewYork',50000,2010),
-- (2,'IT','SanFranciso',150000,2012),
-- (3,'Finance','Chicago',120000,2008)


CREATE TABLE Employees (
    employee_id INT,
    first_name VARCHAR(20),
    last_name VARCHAR(20),
    department_id INT,
    salary INT
)

insert into Employees (employee_id, first_name, last_name,department_id,salary) values(101,'John','Doe',1,40000),
(102,'Jane','Smith',2,40000)
,(103,'Alice','Brown',2,40000)


-- SELECT * FROM Orders


-- whre
update Departments set established_year=2005 where department_id=3;
select * from Departments where UPPER(department_name)= 'IT';



-- Join
select d.department_id, d.department_name, e.employee_id, e.first_name,e.department_id
from Employees e
INNER JOIN Departments d
on d.department_id=e.department_id



-- SuBquery

SELECT COUNT(*) AS TotalGroups
FROM (
    SELECT Course, SUM(DurationMonths) as TotalDuration
    FROM Students
    GROUP BY Course
) AS Gro



-- Window Functions

CREATE TABLE EMPLOYEE
(EMPNO varchar(10),EMP_NAME varchar(20),
DEPT varchar(20),SALARY  varchar(20),DOJ date,BRANCH varchar(20));
insert INTO EMPLOYEE
VALUES(101,'AMIT','PRODUCTION',45000,'2000-03-12','BANGLORE');
insert INTO EMPLOYEE
VALUES(102,'AMIT','HR',70000,'2002-07-03','BANGLORE');
insert INTO EMPLOYEE
VALUES(103,'SUNITA','MANAGER',120000,'2001-01-11','MYSORE');
insert INTO EMPLOYEE
VALUES(105,'SUNITA','IT',67000,'2001-08-01','MYSORE');
insert INTO EMPLOYEE
VALUES(106,'MAHESH','CIVIL',145000,'2003-09-20','MUMBAI');
insert INTO EMPLOYEE
VALUES(106,'GaneSH','CIVIL',9005000,'2003-09-20','MUMBAI');
insert INTO EMPLOYEE
VALUES(106,'Tamy','CIVIL',785000,'2003-09-20','MUMBAI');

SELECT AVG('SALARY') as cartxst FROM EMPLOYEE -- mssql sucks


Select ROW_NUMBER() OVER (PARTITION BY DEPT ORDER BY SALARY DESC) AS row_num FROM EMPLOYEE

SELECT employee_id, salary, RANK() OVER (ORDER BY salary DESC) AS rank_position FROM employees;

SELECT employee_id, salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS rank_position FROM employees;     // avoids skipping of rank









-- TABLES

-- 1. Create the Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Course VARCHAR(50),
    DurationMonths INT,
    Fees INT CHECK (Fees > 0)
);

-- 2. Insert Sample Data
-- Designed with duplicate Courses to allow grouping
INSERT INTO Students (StudentID, StudentName, Course, DurationMonths, Fees) VALUES
(1, 'Alice', 'Data Science', 6, 50000),
(2, 'Bob', 'Data Science', 6, 55000),
(3, 'Charlie', 'Web Development', 4, 30000),
(4, 'David', 'Web Development', 4, 32000),
(5, 'Eve', 'Data Science', 12, 90000),
(6, 'Frank', 'Cyber Security', 8, 60000);

-- 3. Example GROUP BY Operations you can now run:

-- A. Count students per course
SELECT Course, COUNT(*) as StudentCount
FROM Students
GROUP BY Course;

-- B. Calculate average fees per course
SELECT Course, AVG(Fees) as AverageFee
FROM Students
GROUP BY Course;

-- C. Sum of duration per course (only for courses with more than 1 student)
SELECT Course, SUM(DurationMonths) as TotalDuration
FROM Students
GROUP BY Course
HAVING COUNT(*) > 1;   











------------------------

-- create
CREATE TABLE employees (
    emp_id      SERIAL PRIMARY KEY,
    emp_name    VARCHAR(100) NOT NULL,
    department  VARCHAR(50) NOT NULL,
    job_title   VARCHAR(80) NOT NULL,
    salary      NUMERIC(10,2),
    hire_date   DATE NOT NULL
);

INSERT INTO employees (emp_name, department, job_title, salary, hire_date) VALUES
-- RECENT hires (within last ~30 days from now)
('Aarav Mehta',      'Engineering', 'ML Engineer',         95000.00, '2026-07-14'),
('Sara Kim',         'Data Science','Data Scientist',      105000.00,'2026-07-10'),
('Liam Chen',        'Engineering', 'Backend Developer',   88000.00, '2026-07-01'),
('Priya Sharma',     'Marketing',   'Marketing Analyst',   62000.00, '2026-06-28'),
('Noah Williams',    'Data Science','Data Analyst',        72000.00, '2026-06-22'),
('Emma Davis',       'Engineering', 'DevOps Engineer',     91000.00, '2026-06-18'),

-- MODERATE hires (1-6 months ago)
('James Brown',      'Engineering', 'Frontend Developer',  82000.00, '2025-05-10'),
('Aisha Khan',       'HR',          'HR Manager',          78000.00, '2025-04-15'),
('Carlos Rivera',    'Marketing',   'SEO Specialist',      58000.00, '2025-03-20'),
('Yuki Tanaka',      'Data Science','NLP Engineer',        115000.00,'2025-02-01'),
('Olivia Johnson',   'Engineering', 'Cloud Architect',     130000.00,'2025-01-12'),
('Ravi Patel',       'Finance',     'Financial Analyst',   74000.00, '2024-11-08'),

-- OLDER hires (6+ months to years ago)
('Sophie Martin',    'HR',          'Recruiter',           55000.00, '2024-08-20'),
('David Lee',        'Engineering', 'Senior Developer',    110000.00,'2024-05-15'),
('Fatima Ali',       'Data Science','AI Research Lead',    140000.00,'2024-02-01'),
('Michael Scott',    'Marketing',   'Marketing Director',  98000.00, '2023-11-10'),
('Chen Wei',         'Finance',     'Accountant',          65000.00, '2023-07-22'),
('Julia Roberts',    'HR',          'Training Coordinator',52000.00, '2023-03-05'),
('Raj Gupta',        'Engineering', 'Tech Lead',           125000.00,'2022-12-01'),
('Anna Petrov',      'Data Science','Statistical Analyst', 78000.00, '2022-09-18'),
('Tom Hardy',        'Finance',     'Finance Manager',     95000.00, '2022-04-10'),
('Nina Desai',       'Marketing',   'Content Strategist',  67000.00, '2021-11-25'),
('Omar Hassan',      'Engineering', 'QA Engineer',         72000.00, '2021-06-14'),
('Lisa Wong',        'HR',          'Payroll Specialist',  60000.00, '2020-08-30');


-- Exactly the same logic as: df['days_since_hire'] = currdate - df['hire_date']
-- Exactly the same logic as: df['days_since_hire'] = currdate - df['hire_date']
SELECT * 
FROM employees 
WHERE (CURRENT_DATE - hire_date) <= 30;


SELECT department, emp_name, hire_date
FROM employees
WHERE hire_date >= CURRENT_DATE - INTERVAL '30 days' -- it goes 30 days ago 
ORDER BY department, hire_date DESC;


-----------DATE eg 

SELECT EXTRACT(DOW FROM hire_date) , COUNT(*)
FROM employees
GROUP BY EXTRACT(DOW FROM hire_date);
-- OR
-- SELECT DATE_TRUNC('year', hire_date)  , COUNT(*)
-- FROM employees
-- GROUP BY DATE_TRUNC('year', hire_date);


-- ALTER, Update, example-----------
-- Alter table employees 
-- Add column RichGroup Varchar(68);

-- Update employees 
-- Set RichGroup = 
-- Case
--         WHEN salary < 67000 THEN 'Minor'
--         WHEN salary < 90000 THEN 'Adult'
--         ELSE 'Senior CEO'
--     END;

-- select * from employees;
------------------------

-- CONSTRAINT Example

-- connect to postgre - $ psql -U
-- con to db - $ \c database_name
-- info - $ \d employee           # d+ for more info
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns
WHERE table_name = 'Orders';

ALTER TABLE Orders
DROP CONSTRAINT CHK_Amounts_Positive;
insert into Orders (Amount,oamount) values (0,180);

SELECT * from Orders;