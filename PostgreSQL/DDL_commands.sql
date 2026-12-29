-- DDL(Data Defination Language) Commands for Databases

-- 1. CREATE -> Create database objects

-- Syntax : Create Database database_name;

Create Database SandipDB;


-- 2. DROP -> Delete database objects permanently 

--Syntax : Drop Database database_name;

Drop Database SandipDB; 





-- DDL(Data Defination Language) Commands for Tables


-- 1. CREATE -> Create tables

/* Syntax : 
   Create table table_name(
	   column_name1 datatype constraint,
	   column_name2 datatype constraint,
	   column_name3 datatype constraint
);
*/

Create table Student(
  stu_name varchar(100),
  roll_no int primary key,
  phone_number varchar(20),
  address varchar(100)
);


-- 2. TRUNCATE -> Deletes all records but keeps the table structure

-- Syntax : Truncate table table_name;

Truncate table Student;


--3. DROP -> Deletes an table object permanently

--Syntax: Drop table table_name;

Drop table Student;
