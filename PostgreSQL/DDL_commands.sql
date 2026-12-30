-- DDL(Data Defination Language) Commands for Databases
-- DDL is used for specifying the database schema.

-- 1. CREATE -> Create database objects

-- Syntax : CREATE DATABASE database_name;

CREATE DATABASE SandipDB;


-- 2. DROP -> Delete database objects permanently 

-- Syntax : DROP DATABASE database_name;

DROP DATABASE SandipDB; 









-- DDL(Data Defination Language) Commands for Tables


-- 1. CREATE -> Create tables

/* Syntax : 
   CREATE TABLE table_name(
	   column_name1 datatype constraint,
	   column_name2 datatype constraint,
	   column_name3 datatype constraint
);
*/

CREATE TABLE Student(
  stu_name varchar(100),
  roll_no int PRIMARY KEY,
  phone_number varchar(20),
  address varchar(100)
);








-- 2. TRUNCATE -> Deletes all records but keeps the table structure

-- Syntax : TRUNCATE TABLE table_name;

TRUNCATE TABLE Student;









-- 3. DROP -> Deletes an table object permanently

-- Syntax : DROP TABLE table_name;

DROP TABLE Student;












-- 4. ALTER -> Adds, modifies or drop/delete columns



-- 4.1. Add columns

-- Syntax : 
/*      ALTER TABLE table_name
        ADD COLUMN column_name datatype CONSTRAINT;
*/

ALTER TABLE Student
ADD COLUMN email varchar(100) UNIQUE;




-- 4.2. Drop/Delete Columns

-- Syntax :
/*     ALTER TABLE table_name
       DROP COLUMN column_name;
*/

ALTER TABLE Student
DROP COLUMN email;





-- 4.3. Modify Columns

-- Syntax : 
/*     ALTER TABLE table_name
       ALTER COLUMN  column_name TYPE datatype;
*/
-- Note : Use 'Modify' instead of 'Alter' in MySQL

ALTER TABLE Student
ALTER COLUMN email TYPE varchar(150);



-- 4.4. Add Constraint

-- Syntax :
/*     ALTER TABLE table_name
       ADD CONSTRAINT constraint_name CONSTRIANT(column_name);
*/

ALTER TABLE Student
ADD CONSTRAINT unique_email UNIQUE(email);




-- 4.5. Delete/Drop Constraint

-- Syntax :
/*     ALTER TABLE table_name 
       DROP CONSTRAINT constraint_name;
*/

ALTER TABLE Student
DROP CONSTRAINT unique_email;



-- 4.6. Rename Column

-- Syntax : 
/*       ALTER TABLE table_name
         RENAME COLUMN old_column_name TO new_column_name;
*/

ALTER TABLE Student
RENAME COLUMN email TO email_id;



-- 4.7. Rename Table

-- Syntax :
/*        ALTER TABLE old_table_name
          RENAME TO new_table_name;
*/

ALTER TABLE Student
RENAME TO Students;


