-- 1. Wipe the old database and start over
DROP DATABASE IF EXISTS Employee;
CREATE DATABASE Employee;
USE Employee;

-- 2. Create DEPT Table
CREATE TABLE DEPT (
    Dept_no INT PRIMARY KEY,
    Dname VARCHAR(50),
    Dlocation VARCHAR(50)
);

INSERT INTO DEPT VALUES
(10,'Accounting','Mumbai'),
(20,'Research','Bengaluru'),
(30,'Sales','Delhi'),
(40,'Operations','Chennai');

-- 3. Create EMP Table
CREATE TABLE EMP (
    empno INT PRIMARY KEY,
    ename VARCHAR(30),
    mgr_no INT,
    hiredate DATE,
    salary DECIMAL(10,2),
    Dept_no INT,
    FOREIGN KEY (Dept_no) REFERENCES DEPT(Dept_no) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO EMP VALUES
(7369,'Adarsh',7902,'2012-12-17',80000.00,20),
(7499,'Shruthi',7698,'2013-02-20',16000.00,30),
(7521,'Anvita',7698,'2015-02-22',12500.00,30),
(7566,'Tanvir',7839,'2008-04-02',29750.00,20),
(7654,'Ramesh',7698,'2014-09-28',12500.00,30),
(7698,'Kumar',7839,'2015-05-01',28500.00,30),
(7782,'Clark',7839,'2017-06-09',24500.00,10),
(7788,'Scott',7566,'2010-12-09',30000.00,20),
(7839,'King',NULL,'2009-11-17',50000.00,10),
(7844,'Turner',7698,'2010-09-08',15000.00,30),
(7876,'Adams',7788,'2013-01-12',11000.00,20),
(7900,'James',7698,'2017-12-03',9500.00,30),
(7902,'Ford',7566,'2010-12-03',30000.00,20);

USE Employee;

-- View the Departments
SELECT * FROM DEPT;

-- View the Employees
SELECT * FROM EMP;
-- 4. Create Incentives Table
CREATE TABLE incentives (
    empno INT,
    incentive_date DATE,
    incentive_amt DECIMAL(10,2),
    PRIMARY KEY(empno, incentive_date),
    FOREIGN KEY(empno) REFERENCES EMP(empno) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO incentives VALUES
(7499,'2019-02-01',5000.00),
(7521,'2019-03-01',2500.00),
(7566,'2022-02-01',5070.00),
(7654,'2020-02-01',2000.00),
(7654,'2022-04-01',879.00),
(7521,'2019-02-01',8000.00),
(7698,'2019-03-01',500.00),
(7698,'2020-03-01',9000.00),
(7698,'2022-04-01',4500.00);
SELECT	*FROM incentives;
-- 5. Create Project and Assignment Tables
CREATE TABLE project (
    pno INT PRIMARY KEY,
    pname VARCHAR(30),
    ploc VARCHAR(30)
);

INSERT INTO project VALUES
(101,'AI project','Bengaluru'),
(102,'IOT','Hyderabad'),
(103,'Block Chain','Bengaluru'),
(104,'Data science','Mysuru'),
(105,'Autonomus Systems','Pune'); 
SELECT	*FROM project;

CREATE TABLE assigned_to (
    empno INT,
    pno INT,
    job_role VARCHAR(30),
    PRIMARY KEY(empno, pno),
    FOREIGN KEY(empno) REFERENCES EMP(empno) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY(pno) REFERENCES project(pno) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO assigned_to VALUES
(7499,101,'Software Engineer'),
(7521,101,'Software Architect'),
(7566,101,'Project Manager'),
(7654,102,'Sales'),
(7521,102,'Software Engineer'),
(7499,102,'Software Engineer'),
(7654,103,'Cyber Security'),
(7698,104,'Software Engineer'),
(7900,105,'Software Engineer'),
(7839,104,'General Manager'); 
SELECT * FROM assigned_to;
