-- DML(Data Manipulation Language) Commands For SQL

-- 1. INSERT -> insert data into table



-- 1.1. Insert single row

-- Syntax : 
/*     INSERT INTO table_name(column_1,column_2,....,column_n) VALUES
       (value_1,value_2,....,value_n);
*/
INSERT INTO Students(stu_name, roll_no, phone_number,address, email_id) VALUES 
('Ram', 1 , '9841405060','ktm','ram@gmail.com');



-- 1.2. Insert multiple rows
-- Syntax :
/*     INSERT INTO table_name(column_1,column_2,....,column_n) VALUES 
       (value_11,value_12,....,value_1n),
	   (value_21,value_22,....,value_2n),
	    ......,
	   (value_n1,value_n2,....,value_nn);   
*/

INSERT INTO Students VALUES 
('Hari',2, '9876543423', 'pkr', 'hari@gmail.com'),
('Shyam',3, '9876789543', 'bkt', 'shyam@gmail.com');











-- 2. SELECT/RETRIVE -> display data

-- 2.1. Retrive all data 
-- Syntax : SELECT * FROM table_name;
-- Note : '*' means all

SELECT * FROM Students;


-- 2.2. Retrive/filter column

-- Syntax : SELECT column_name FROM table_name;

SELECT roll_no, stu_name FROM Students;










-- 3. UPDATE -> change existing values based on condition

-- 3.1. Update Single Column
-- Syntax :
/*     UPDATE table_name
       SET column_name = new_value
	   WHERE condition;
*/


SELECT * FROM smartphones 
WHERE processor_brand = 'mediatek'

UPDATE smartphones
SET processor_brand = 'dimensity'
WHERE processor_brand = 'mediatek'



-- 3.2. Update Multiple Column
--Syntax :
/*    UPDATE table_name 
      SET column_name1 = value1, column_name2 = value2,....
	  WHERE condtion;
*/

-- Note : Missing WHERE clause can update all the data in the table.

UPDATE Students 
SET address = 'laltipur', email_id = 'ram10@gmail.com'
WHERE stu_name = 'Ram';

SELECT * FROM Students;







-- 4. DELETE -> deletes rows based on the condition

-- Syntax :
/*     DELETE FROM table_name 
       WHERE condition;
*/

DELETE FROM Students
WHERE stu_name = 'Hari';

SELECT * FROM Students;










/* NOTE : Order of Query Execution

F - FROM
J - JOIN
W - WHERE
G - GROUP BY
H - HAVING
S - SELECT
D - DISTINCT
O - ORDER BY
L - LIMIT

*/














-- Table creation for importing data from the .csv file
CREATE TABLE smartphones(
brand_name varchar(200),
model varchar(200) PRIMARY KEY,
price int,
rating decimal,
has_5g bool,
has_nfc bool,
has_ir_blaster bool,
processor_brand varchar(200),
num_cores decimal,
processor_speed decimal,
battery_capacity decimal,
fast_charging_available bool,
fast_charging decimal,
ram_capacity decimal,
internal_memory decimal,
screen_size decimal,
refresh_rate decimal,
num_rear_cameras decimal,
num_front_cameras decimal,
os varchar(100),
primary_camera_rear decimal,
primary_camera_front decimal,
extended_memory_available bool,
extended_upto decimal,
resolution_width decimal,
resolution_height decimal
);



-- 1. Retrive all columns

SELECT * FROM smartphones;

-- 2. Filter columns

SELECT brand_name,model,price 
FROM smartphones;

-- 3. Alias / Renaming Cols

SELECT os AS "Operating System", battery_capacity AS "mAH" 
FROM smartphones;

-- 4. Create Mathematical Expression Using Cols

SELECT model, SQRT(resolution_width * resolution_width + resolution_height * resolution_height) / screen_size AS "ppi"
FROM smartphones;

SELECT model, rating / 10 AS "rating(out of 10)"
FROM smartphones;

-- 5. Constants 

SELECT model, 'smartphone' AS "Type" FROM smartphones; 

--Note: Here, 'smartphone' is a constant


-- 6. Distinct/Unique Values from a Columns

SELECT DISTINCT(brand_name) AS "All Smartphones Brands" FROM smartphones;

SELECT DISTINCT(processor_brand) AS "All Processors Brand" FROM smartphones;

-- 7. Distict/Unique Combination of Columns

SELECT DISTINCT brand_name,processor_brand FROM smartphones;

-- 8. Filter Rows Using WHERE clause

-- 8.1. Find all samsung phones

SELECT * FROM smartphones 
WHERE brand_name = 'samsung';

-- 8.2. Find all phones with price greater than(>) 50000

SELECT * FROM smartphones
WHERE price > 50000;


-- 9. BETWEEN and AND operator

-- 9.1. Find all phones in the price range of 10000 and 20000

-- Without BETWEEN operator
SELECT * FROM smartphones
WHERE price > 10000 AND price < 20000;

-- With BETWEEN operator
SELECT * FROM smartphones
WHERE price BETWEEN 10000 AND 20000;

-- 9.2. Find phones with rating > 80 and price < 25000

SELECT * FROM smartphones
WHERE rating > 80 AND price < 25000;


-- 9.3. Find all samsung phones with ram > 8GB

SELECT * FROM smartphones
WHERE brand_name = 'samsung' AND ram_capacity > 8;

-- 9.4. Find all samsung phones with snapdragon processor

SELECT * FROM smartphones 
WHERE brand_name = 'samsung' AND processor_brand = 'snapdragon';


-- 10. Find brands who sell phones with price > 50000

SELECT DISTINCT(brand_name) FROM smartphones
WHERE price > 50000;


-- 11. IN and NOT IN

-- 11.1. Find all phones whose processor_brand is either snapdragon or exynos or bionic

-- Using OR
SELECT * FROM smartphones 
WHERE processor_brand  = 'snapdragon' OR
processor_brand = 'exynos' OR
processor_brand = 'bionic';


-- Using IN
SELECT * FROM smartphones
WHERE processor_brand IN ('snapdragon','exynos','bionic');

-- 11.2. Find all phones whose processor_brand is neither snapdragon nor exynos nor bionic

SELECT * FROM smartphones
WHERE processor_brand NOT IN ('snapdragon','exynos','bionic');




