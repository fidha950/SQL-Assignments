USE data_cleaning;

CREATE TABLE customer_data (
    customer_id INT,
    customer_name VARCHAR(100),
    age VARCHAR(10),
    gender VARCHAR(20),
    city VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20)
);
drop table customer_data;
INSERT INTO customer_data
(customer_id, customer_name, age, gender, city, email, phone)
VALUES
(101, ' Arun ', '25', 'Male', 'Kochi', 'arun@gmail.com', '9876543210'),
(102, 'Meera', '30', 'Female', 'kochi', 'meera@gmail.com', '9876543211'),
(103, '  Rahul', 'N/A', 'Male', 'Calicut', NULL, '9876543212'),
(104, 'Anu', '28', 'F', 'Kozhikode', 'anu@gmail.com', NULL),
(105, 'Arun', '25', 'Male', 'Kochi', 'arun@gmail.com', '9876543210');

SELECT *
FROM customer_data;

UPDATE customer_data
SET customer_name = TRIM(customer_name);

UPDATE customer_data
SET city = 'Kochi'
WHERE LOWER(city) = 'kochi';
select * from customer_data;

UPDATE customer_data
SET gender = 'Female'
WHERE gender = 'F';

UPDATE customer_data
SET phone = 'Not Available'
WHERE phone IS NULL;

UPDATE customer_data
SET email = 'Not Available'
WHERE email IS NULL;

SELECT *
FROM customer_data
WHERE age = 'N/A';

UPDATE customer_data
SET age = NULL
WHERE age = 'N/A';

SELECT customer_id, customer_name, age, gender, city, email, phone,
       COUNT(*) AS duplicate_count
FROM customer_data
GROUP BY customer_id, customer_name, age, gender, city, email, phone
HAVING COUNT(*) > 1;

SELECT customer_name, COUNT(*) AS duplicate_count
FROM customer_data
FROM customer_data
GROUP BY customer_name
HAVING COUNT(*) > 1;

DELETE FROM customer_data
WHERE customer_id = 105;

CREATE TABLE cleaned_customer_data AS
SELECT DISTINCT *
FROM customer_data;

SELECT *
FROM cleaned_customer_data;

