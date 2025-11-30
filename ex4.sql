--q1
SELECT customer.id, customer.fname, customer.lname
FROM customer
WHERE fname LIKE '%t' AND fname NOT LIKE '%b%';

--q2
SELECT id, fname, lname
FROM customer
WHERE id > (SELECT MAX(id) FROM customer WHERE state = 'CA');


--q3
SELECT c.id, c.fname, c.lname
FROM customer c
WHERE c.id IN (
    SELECT s.cust_id
    FROM sales_order s
    GROUP BY s.cust_id
    HAVING MIN(strftime('%Y', s.order_date)) = '1993'
       AND MAX(strftime('%Y', s.order_date)) = '1993'
);

--q4
SELECT c.id,c.fname,c.lname
FROM customer c
WHERE c.id NOT IN (SELECT cust_id FROM sales_order);


--q5
SELECT p.*
FROM product p JOIN sales_order_items so ON p.id=so.prod_id JOIN sales_order s ON so.id=s.id
WHERE ship_date<order_date;


--q6
SELECT DISTINCT p.name, p.description
FROM product p
         JOIN sales_order_items soi ON p.id = soi.prod_id
         JOIN sales_order so ON soi.id = so.id
         JOIN customer c ON so.cust_id = c.id
WHERE c.lname LIKE 'T%'
ORDER BY p.name;


--q7
SELECT DISTINCT c.id, c.fname, c.lname
FROM customer c
JOIN sales_order so ON c.id = so.cust_id
WHERE c.id NOT IN (
    SELECT so2.cust_id
    FROM sales_order so2
    JOIN sales_order_items soi2 ON so2.id = soi2.id
    JOIN product p2 ON soi2.prod_id = p2.id
    WHERE p2.name LIKE '%shirt%')
AND c.id IN (SELECT cust_id FROM sales_order);


--q8
--cancelled


--q9
SELECT d.dept_id,
       d.dept_name,
       COUNT(e.emp_id),
       AVG(e.salary)
FROM department d
LEFT JOIN employee e
  ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;


--q10
SELECT e.emp_id,
       e.emp_fname,
       e.emp_lname,
       COUNT(s.id) AS orders
FROM employee e
LEFT JOIN sales_order s
  ON e.emp_id = s.sales_rep
GROUP BY e.emp_id, e.emp_fname, e.emp_lname;


--q11
--cancelled


--q12
SELECT state, customer_count_per_state
FROM (
    SELECT c.state,
           COUNT(c.id) AS customer_count_per_state
    FROM customer c
    GROUP BY c.state
)
WHERE customer_count_per_state = (
    SELECT MIN(customer_count_per_state)
    FROM (
        SELECT c.state,
               COUNT(c.id) AS customer_count_per_state
        FROM customer c
        GROUP BY c.state
    )
);
--LIMIT 1??????????????


--q13
SELECT  c.id,
        c.fname,
        c.lname,
        COUNT(so.id) AS order_count
FROM customer c
JOIN sales_order so
  ON c.id = so.cust_id
WHERE EXISTS (
    SELECT so2.id
    FROM sales_order so2
    WHERE so2.cust_id = c.id
      AND so2.sales_rep = 129
)
GROUP BY c.id, c.fname, c.lname;


--q14
CREATE VIEW v_totalPrice_order AS
SELECT  so.id AS order_id, SUM(p.unit_price * soi.quantity) AS total_price
FROM sales_order so
JOIN sales_order_items soi ON so.id = soi.id
JOIN product p ON soi.prod_id = p.id
GROUP BY so.id;

SELECT  so.id AS order_id, t.total_price
FROM sales_order so
JOIN v_totalPrice_order t ON so.id = t.order_id
WHERE so.cust_id = 103;


--q15
DROP VIEW IF EXISTS v_emp_ages;
CREATE VIEW v_emp_ages AS
SELECT  e.emp_id, e.dept_id,CAST(strftime('%Y', 'now') AS INTEGER)
        - CAST(strftime('%Y', e.birth_date) AS INTEGER) AS age
FROM employee e;

SELECT  d.dept_id,d.dept_name,AVG(v.age) AS avg_age
FROM department d JOIN v_emp_ages v ON d.dept_id = v.dept_id
GROUP BY d.dept_id, d.dept_name;



--q16
CREATE TABLE supplier (
    supplier_id   INTEGER PRIMARY KEY,
    name          VARCHAR(40) NOT NULL,
    address       VARCHAR(60) NOT NULL,
    city          VARCHAR(30) NOT NULL,
    state         VARCHAR(2)  NOT NULL,
    phone         VARCHAR(15) NOT NULL
);


--q17
INSERT INTO supplier (supplier_id, name, address, city, state, phone)
VALUES
    (101, 'Acme Supplies',   '123 Main Street',     'Anytown',  'CA', '555-1212'),
    (102, 'Widgets R Us',    '6 Colonel George',    'Boston',   'MA', '555-1219'),
    (103, 'Global Station',  '45 Market Avenue',    'Denver',   'CO', '555-9988');

SELECT * FROM supplier;


--q18
SELECT
  'Adi'      AS first_name,
  'Tapiero'  AS last_name,
  212614671  AS id;