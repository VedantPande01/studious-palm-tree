QUES: For the given table, find the total payment according to each payment method.


CREATE DATABASE payment_method;

USE payment_method;

CREATE TABLE payment(
customer_id INT PRIMARY KEY,
customer_name VARCHAR(10) NOT NULL,
mode VARCHAR(13) NOT NULL, 
city VARCHAR(10) NOT NULL
);


SHOW TABLES;


+--------------------------+
| Tables_in_payment_method |
+--------------------------+
| payment                  |
+--------------------------+

INSERT INTO payment VALUES  (101, 'Oliva', "Net-Banking", "Portland");

INSERT INTO payment VALUES 
(107, 'Ava', "Credit Card", "Boston"),
(108, 'Laucas', "Credit Card", "Nashiville"),
(109, 'Isabella', "Debit Card", "Boston"),
(110, 'Jakson', "Net-Banking", "Minneapoli");


SELECT * FROM payment;

+-------------+---------------+-------------+------------+
| customer_id | customer_name | mode        | city       |
+-------------+---------------+-------------+------------+
|         101 | Oliva         | Net-Banking | Portland   |
|         102 | Ethan         | Credit Card | Miami      |
|         103 | Maya          | Net-Banking | Seattle    |
|         104 | Liam          | Net-Banking | Denver     |
|         105 | Sophia        | Debit Card  | Miami      |
|         106 | Caleb         | Debit Card  | Pheonix    |
|         107 | Ava           | Credit Card | Boston     |
|         108 | Laucas        | Credit Card | Nashiville |
|         109 | Isabella      | Debit Card  | Boston     |
|         110 | Jakson        | Net-Banking | Minneapoli |
+-------------+---------------+-------------+------------+

SELECT mode, COUNT(customer_name) FROM payment GROUP BY mode;

+-------------+----------------------+
| mode        | COUNT(customer_name) |
+-------------+----------------------+
| Net-Banking |                    4 |
| Credit Card |                    3 |
| Debit Card  |                    3 |
+-------------+----------------------+