create database demo;      #database is created
show databases;             #used to show databases
use demo;                   #using a database named demo

-----#creating a table with table name customer1----

CREATE TABLE customer1(
         customer_id int,
         first_name varchar(20),
         last_name varchar(20),
         age int,
         email varchar(50));
desc customer1;

-----#Inserting the values into the table customer1----

INSERT INTO customer1(customer_id,first_name,last_name,age,email)
VALUES (1850,'Karthik','Thakkalapelly',21,'karthikthalkalapelly@gmail.com');
INSERT INTO customer1
VALUES (1821,'shivasai','Gouda',21,'shiva@gmail.com'),
       (1824,'mani','kamindla',21,'mani@gmail.com'),
       (1824,'ganesh','erugurala',22,'gattu@gmail.com'),
       (1826,'charan','koneti',16,'charan@gmail.com'),
       (1810,'yakub','bhukya',17,'yakub@gmail.com');
       
-----#Want to select all the rows in the table----  
   
SELECT * FROM customer1;

----#selecting the unique values from the table based on coulmns----

SELECT DISTINCT customer_id,first_name,last_name,age,email
FROM customer1;

----#Using where condition to filter the data in the table----

SELECT * FROM customer1 WHERE age>=18;

-----#LOGICAL OPERATORS------
----#AND==all conditions must be true-----
----#OR== any  1 condition must be true----
----#NOT== opposite to the condition----

SELECT *FROM customer1 WHERE age>18 and age<22;
SELECT * FROM customer1 WHERE age>21 or age=16;
SELECT * FROM customer1 WHERE not age=22;


----#UPDATE command is used to modify the existing records----
SET SQL_SAFE_UPDATES=0;      ---#To enable the use of  update -----

UPDATE customer1
SET age=35
WHERE first_name='shivasai' and last_name='Gouda';

SET SQL_SAFE_UPDATES=1;      ----#To disable the use of update-----

-----#Delete command is used to remove one or more records from the existing table----

SET SQL_SAFE_UPDATES=0;

DELETE FROM customer1
WHERE customer_id=1826;

SET SQL_SAFE_UPDATES=1;


----#ALTER command is used to modify the existing structure of a table in a database----
     
     ---#ADD a column----
ALTER TABLE customer1
ADD phone_number varchar(15);

     ----#RENAMING the existing column-----
ALTER TABLE customer1
RENAME column phone_number TO mobile_number;

       -----#DROP command is used to delete the column we dont need----
ALTER TABLE customer1
DROP COLUMN mobile_number;

         -----#ADDING CONSTRAINTS ----
ALTER TABLE customer1
ADD CONSTRAINT unique_email UNIQUE(email);


      






