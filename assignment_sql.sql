# SQL ASSIGNMENT

/* 1. Create a table called employees with the following structure?
: emp_id (integer, should not be NULL and should be a primary key)Q
: emp_name (text, should not be NULL)Q
: age (integer, should have a check constraint to ensure the age is at least 18)Q
: email (text, should be unique for each employee)Q
: salary (decimal, with a default value of 30,000).

Write the SQL query to create the above table with all constraints.*/

create table employees(
emp_id INT PRIMARY KEY NOT NULL,
emp_name VARCHAR(50) NOT NULL,
age INT CHECK (age >= 18),
email VARCHAR(50) UNIQUE,
salary DECIMAL DEFAULT 30000
);

/* 2. Explain the purpose of constraints and how they help maintain data integrity in a database. Provide
examples of common types of constraints. */

/* Constraints are rules enforced on data in database tables. They help ensure accuracy, 
consistency, and reliability of the data by restricting what kind of data can be entered or
 modified.
 Example:- */
create table employees(
emp_id INT PRIMARY KEY NOT NULL,
emp_name VARCHAR(50) NOT NULL,
age INT CHECK (age >= 18),
email VARCHAR(50) UNIQUE,
salary DECIMAL DEFAULT 30000
);

/* 3.Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values? Justify
your answer. */

/* The NOT NULL constraint is applied to a column to ensure that a value is always provided — in 
other words, the column cannot be left blank (NULL) during data insertion or updates.
No, a primary key cannot contain NULL values.
A primary key is used to uniquely identify each row in a table.

If it allowed NULLs:
The NULL value would mean "unknown" or "not applicable".

Multiple rows could have NULL in the primary key column, violating uniqueness.

Also, relational integrity relies on having a non-null, unique identifier. */

/* 4. Explain the steps and SQL commands used to add or remove constraints on an existing table. Provide an
example for both adding and removing a constraint.*/

/* In SQL, you can modify constraints on existing tables using the ALTER TABLE command. 
This includes adding new constraints or dropping existing ones.
Example :- */
# Add a UNIQUE constraint on the email column
ALTER TABLE employees
ADD CONSTRAINT unique_email UNIQUE (email);

# Drop the unique_email constraint.
ALTER TABLE employees
DROP CONSTRAINT unique_email;

/* 5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints.
Provide an example of an error message that might occur when violating a constraint. */

/* When you insert, update, or delete data in a way that violates a database constraint, the DBMS prevents the operation from completing successfully. Constraints are rules that ensure data integrity and consistency (e.g., PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK).

Consequences of violating constraints

Insert Violation

Trying to insert a row with a duplicate primary key value, a NULL value in a NOT NULL column, or a foreign key that doesn’t exist in the referenced table.

Consequence: The insert statement fails, and no new record is added.

Update Violation

Trying to update a value that breaks constraints, such as changing a foreign key to a non-existent reference or updating a primary key to a duplicate value.

Consequence: The update is rejected, and the original data remains unchanged.

Delete Violation

Trying to delete a row that is referenced by a foreign key in another table (unless cascading is allowed).

Consequence: The delete fails, protecting referential integrity. */

/* 6. You created a products table without constraints as follows:

CREATE TABLE products (

    product_id INT,

    product_name VARCHAR(50),

    price DECIMAL(10, 2));
Now, you realise that?
: The product_id should be a primary keyQ
: The price should have a default value of 50.00 */

# Make product_id a Primary Key
ALTER TABLE products
ADD CONSTRAINT pk_product PRIMARY KEY (product_id);

# Set a default value for price
ALTER TABLE products
ALTER COLUMN price SET DEFAULT 50.00;

/* 7. You have two tables:
Write a query to fetch the student_name and class_name for each student using an INNER JOIN. */
select s.student_name, c.class_name 
from students s
inner join classes c
on s.class_id = c.class_id;

/* 8. Consider the following three tables:
Write a query that shows all order_id, customer_name, and product_name, ensuring that all products are
listed even if they are not associated with an order 

Hint: (use INNER JOIN and LEFT JOIN)5 */

SELECT o.order_id, c.customer_name, p.product_name
FROM products p
LEFT JOIN order_details od 
    ON p.product_id = od.product_id
LEFT JOIN orders o 
    ON od.order_id = o.order_id
LEFT JOIN customers c 
    ON o.customer_id = c.customer_id;

/* 25 Given the following tables:
Write a query to find the total sales amount for each product using an INNER JOIN and 
the SUM() function. */

select p.product_name, sum(s.amount) as total_amount
from Products p
inner join sales s
on p.product_id = s.product_id
group by p.product_name;

/* 10. You are given three tables:
Write a query to display the order_id, customer_name, and the quantity of products ordered by each
customer using an INNER JOIN between all three tables. */

select o.order_id, c.customer_name, od.quantity
from orders o
inner join customers c
on c.customer_id = o.customer_id
inner join order_details od
on o.order_id = od.order_id;

# SQL COMMANDS
# 1-Identify the primary keys and foreign keys in maven movies db. Discuss the differences

use mavenmovies;
# Listing All primary key
SELECT
     TABLE_NAME,
     COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE CONSTRAINT_SCHEMA = "mavenmovies"
 AND CONSTRAINT_NAME = "PRIMARY"
 ORDER BY TABLE_NAME;
 
 # Listing All foreign key
 
 SELECT
     TABLE_NAME,
     COLUMN_NAME,
     CONSTRAINT_NAME,
     REFERENCED_TABLE_NAME,
     REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE CONSTRAINT_SCHEMA = "mavenmovies"
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;

# 2- List all details of actors

SELECT * FROM ACTOR;

# 3 -List all customer information from DB.

SELECT * FROM CUSTOMER;

# 4 -List different countries.

SELECT DISTINCT(COUNTRY) 
FROM COUNTRY
ORDER BY COUNTRY;

# 5 -Display all active customers.

SELECT * FROM CUSTOMER
WHERE active = 1;

# 6 -List of all rental IDs for customer with ID 1.

SELECT rental_id
FROM rental
WHERE customer_id = 1;

# 7 - Display all the films whose rental duration is greater than 5 .

SELECT * FROM film
WHERE rental_duration > 5
ORDER BY rental_duration;

# 8 - List the total number of films whose replacement cost is greater than $15 and less than $20.

SELECT count(*) As Total_Number_of_Films FROM film
WHERE replacement_cost > 15
And replacement_cost < 20;

# 9 - Display the count of unique first names of actors.

SELECT COUNT(DISTINCT(first_name)) 
FROM actor;

# 10- Display the first 10 records from the customer table .

SELECT * FROM customer
limit 10;

# 11 - Display the first 3 records from the customer table whose first name starts with ‘b’.

SELECT * FROM customer
WHERE first_name LIKE "B%"
LIMIT 3;

# 12 -Display the names of the first 5 movies which are rated as ‘G

SELECT title, rating FROM film
WHERE rating = "G"
limit 5;

# 13-Find all customers whose first name starts with "a".
SELECT first_name FROM customer
WHERE first_name Like "a%";

# 14- Find all customers whose first name ends with "a".

SELECT first_name FROM customer
WHERE first_name Like "%a";

# 15- Display the list of first 4 cities which start and end with ‘a’ .

SELECT city FROM city
WHERE city LIKE "a%a"
limit 4;

# 16- Find all customers whose first name have "NI" in any position.

SELECT first_name FROM customer
WHERE first_name LIKE "%NI%";

# 17- Find all customers whose first name have "r" in the second position .

SELECT first_name FROM customer
WHERE first_name LIKE "_r%";

# 18 - Find all customers whose first name starts with "a" and are at least 5 characters in length.

SELECT first_name FROM customer
WHERE first_name LIKE "a____%";

# 19- Find all customers whose first name starts with "a" and ends with "o".

SELECT first_name FROM customer
WHERE first_name LIKE "a%o";

# 20 - Get the films with pg and pg-13 rating using IN operator.

SELECT title, rating FROM film
WHERE rating IN ("pg","pg-13");

# 21 - Get the films with length between 50 to 100 using between operator.

SELECT title, length FROM film
WHERE length BETWEEN 50 AND 100
ORDER BY length;

# 22 - Get the top 50 actors using limit operator.

SELECT * FROM actor
limit 50;

# 23 - Get the distinct film ids from inventory table.

SELECT DISTINCT(film_id) FROM inventory;

# FUNCTION

/* Question 1:
Retrieve the total number of rentals made in the Sakila database.
Hint: Use the COUNT() function. */
 
 USE sakila;
 
 SELECT COUNT(*) AS total_rental
 FROM rental;

/* Question 2:
Find the average rental duration (in days) of movies rented from the Sakila database.
Hint: Utilize the AVG() function. */

SELECT AVG(DATEDIFF(return_date,rental_date)) AS rental_duration 
FROM rental
WHERE return_date IS NOT NULL;

/*
Question 3:
Display the first name and last name of customers in uppercase.
Hint: Use the UPPER () function. */

SELECT UPPER(first_name) AS F_name_cap, UPPER(last_name) AS L_name_cap
 FROM customer;
 
 /* Question 4:
Extract the month from the rental date and display it alongside the rental ID.
Hint: Employ the MONTH() function. */

SELECT rental_id, MONTH(rental_date) AS Rented_month
FROM rental;

/* Question 5:
Retrieve the count of rentals for each customer (display customer ID and the count of rentals).
Hint: Use COUNT () in conjunction with GROUP BY. */

SELECT 
    customer_id,
    COUNT(*) AS total_rentals
FROM rental
GROUP BY customer_id
ORDER BY total_rentals DESC;

/* Question 6:
Find the total revenue generated by each store.
Hint: Combine SUM() and GROUP BY. */


SELECT c.store_id, SUM(amount) AS Total_revenue
FROM payment p
JOIN customer c on p.customer_id = c.customer_id
GROUP BY c.store_id;

/* Question 7:
Determine the total number of rentals for each category of movies.
Hint: JOIN film_category, film, and rental tables, then use cOUNT () and GROUP BY. */

use mavenmovies;

SELECT c.name AS category_name,
	COUNT(r.rental_id) AS total_rental
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name
ORDER BY total_rental DESC;

/* Question 8:
Find the average rental rate of movies in each language.
Hint: JOIN film and language tables, then use AVG () and GROUP BY. */

SELECT l.name AS language_name,
		AVG(f.rental_rate) AS avg_rental_rate
FROM film f 
JOIN language l ON f.language_id = l.language_id
GROUP BY l.name
ORDER BY avg_rental_rate;

/* Questions 9 -
Display the title of the movie, customer s first name, and last name who rented it.
Hint: Use JOIN between the film, inventory, rental, and customer tables. */


SELECT f.title AS movie_name,
		c.first_name,
        c.last_name
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN customer c ON r.customer_id = c.customer_id
ORDER BY f.title, c.last_name;

/* Question 10:
Retrieve the names of all actors who have appeared in the film "Gone with the Wind."
Hint: Use JOIN between the film actor, film, and actor tables. */
        
SELECT a.first_name,
		a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'GONE WITH THE WIND';

/* Question 11:
Retrieve the customer names along with the total amount they've spent on rentals.
Hint: JOIN customer, payment, and rental tables, then use SUM() and GROUP BY. */

SELECT c.first_name,
		c.last_name,
        SUM(p.amount) AS total_rental_spent_amount
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
JOIN rental r ON p.rental_id = r.rental_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rental_spent_amount DESC;

/* Question 12:
List the titles of movies rented by each customer in a particular city (e.g., 'London').
Hint: JOIN customer, address, city, rental, inventory, and film tables, then use GROUP BY. */


SELECT c.first_name,
        c.last_name,
        ct.city,
        GROUP_CONCAT(DISTINCT f.title ORDER BY f.title SEPARATOR ', ') AS rented_movies
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN customer c ON r.customer_id = c.customer_id
JOIN address a ON c.address_id = a.address_id
JOIN city ct ON a.city_id = ct.city_id
WHERE ct.city = "London"
GROUP BY c.customer_id, c.first_name, c.last_name, ct.city
ORDER BY c.last_name, c.first_name;

/* Question 13:
Display the top 5 rented movies along with the number of times they've been rented.
Hint: JOIN film, inventory, and rental tables, then use COUNT () and GROUP BY, and limit the results. */


SELECT f.title AS movies_name,
		COUNT(r.rental_id) AS total_rented
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY total_rented DESC
limit 5;

/* Question 14:
Determine the customers who have rented movies from both stores (store ID 1 and store ID 2).
Hint: Use JOINS with rental, inventory, and customer tables and consider COUNT() and GROUP BY. */

SELECT 
    r.customer_id,
    c.first_name,
    c.last_name
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN customer c ON r.customer_id = c.customer_id
GROUP BY r.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT i.store_id) = 2;

# WINDOWS FUNCTION

# 1. Rank the customers based on the total amount they've spent on rentals.

select  c.customer_id,
		c.first_name,
		c.last_name,
        SUM(p.amount) AS total_spent,
        RANK() OVER (ORDER BY SUM(p.amount) DESC) AS rank_position
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;

# 2. Calculate the cumulative revenue generated by each film over time.
SELECT f.film_id,
		f.title,
        p.payment_date,
        SUM(p.amount) OVER (
        PARTITION BY f.film_id 
        ORDER BY p.payment_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_revenue
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN payment p ON r.rental_id = p.rental_id
ORDER BY f.title, p.payment_date;

# 3. Determine the average rental duration for each film, considering films with similar lengths.

SELECT 
    f.title,
    f.length,
    AVG(DATEDIFF(r.return_date, r.rental_date)) 
        OVER (PARTITION BY f.film_id) AS avg_rental_duration_per_film,
    AVG(DATEDIFF(r.return_date, r.rental_date)) 
        OVER (PARTITION BY f.length) AS avg_rental_duration_per_length
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.return_date IS NOT NULL
ORDER BY f.length, f.title;

# 4. Identify the top 3 films in each category based on their rental counts.

SELECT *
FROM (
    SELECT 
        c.name AS category_name,
        f.title,
        COUNT(r.rental_id) AS rental_count,
        ROW_NUMBER () OVER (
            PARTITION BY c.category_id
            ORDER BY COUNT(r.rental_id) DESC
        ) AS rank_in_category
    FROM category c
    JOIN film_category fc ON c.category_id = fc.category_id
    JOIN film f ON fc.film_id = f.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.category_id, c.name, f.film_id, f.title
) AS film_rental_counts
WHERE rank_in_category <= 3
ORDER BY category_name, rank_in_category, title;

# 5. Calculate the difference in rental counts between each customer's total rentals and the average rentals across all customers.

SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(r.rental_id) AS total_rentals,
    ROUND(AVG(COUNT(r.rental_id)) OVER (), 2) AS avg_rentals,
    COUNT(r.rental_id) - AVG(COUNT(r.rental_id)) OVER () AS diff_from_avg
FROM customer c
JOIN rental r 
    ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY diff_from_avg DESC;

# 6. Find the monthly revenue trend for the entire rental store over time.

SELECT 
    DATE_FORMAT(payment_date, '%Y-%M') AS month,
    SUM(amount) AS monthly_revenue
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%M')
ORDER BY month;

# 7. Identify the customers whose total spending on rentals falls within the top 20% of all customers
select *
FROM(SELECT c.customer_id,
		c.first_name,
        c.last_name,
        SUM(p.amount) AS total_spending,
        PERCENT_RANK() OVER (ORDER BY SUM(p.amount) DESC) AS pct_rank
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name) AS per_count
WHERE pct_rank <= 0.20
ORDER BY total_spending DESC;

# 8. Calculate the running total of rentals per category, ordered by rental count.

SELECT 
    c.name AS category_name,
    COUNT(r.rental_id) AS rental_count,
    SUM(COUNT(r.rental_id)) OVER (
        ORDER BY COUNT(r.rental_id)
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name
ORDER BY rental_count;

# 9. Find the films that have been rented less than the average rental count for their respective categories.

WITH film_rentals AS (
    SELECT 
        f.film_id,
        f.title AS film_title,
        c.category_id,
        c.name AS category_name,
        COUNT(r.rental_id) AS film_rental_count
    FROM film f
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN category c ON fc.category_id = c.category_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY f.film_id, f.title, c.category_id, c.name
),
film_vs_avg AS (
    SELECT 
        film_title,
        category_name,
        film_rental_count,
        AVG(film_rental_count) OVER (PARTITION BY category_id) AS avg_category_rental
    FROM film_rentals
)
SELECT *
FROM film_vs_avg
WHERE film_rental_count < avg_category_rental
ORDER BY category_name, film_rental_count;

# 10. Identify the top 5 months with the highest revenue and display the revenue generated in each month.

SELECT 
    DATE_FORMAT(p.payment_date, '%Y-%m') AS month,
    SUM(p.amount) AS total_revenue
FROM payment p
GROUP BY DATE_FORMAT(p.payment_date, '%Y-%m')
ORDER BY total_revenue DESC
LIMIT 5;

# Normalisation & CTE

/* 1. First Normal Form (1NF):
 a. Identify a table in the Sakila database that violates 1NF. Explain how you
 would norm */
 
 /* The film table in Sakila can be considered to violate 1NF because of the special_features column.
special_features is stored as a SET (e.g., "Trailers,Deleted Scenes,Behind the Scenes")
This means a single field can contain multiple values → not atomic, hence violates 1NF.
We should eliminate multi-valued attributes and create a separate table:
Keep film table with atomic attributes only.
Create a new relation for film features: */

CREATE TABLE film_feature (
    film_id SMALLINT UNSIGNED,
    feature VARCHAR(50),
    PRIMARY KEY (film_id, feature),
    FOREIGN KEY (film_id) REFERENCES film(film_id)
);
# Now, instead of one row like:
#film_id = 1, special_features = "Trailers,Deleted Scenes";

# We would store:
#film_id = 1, feature = "Trailers";
#film_id = 1, feature = "Deleted Scenes";

/* 2. Second Normal Form (2NF):
 a. Choose a table in Sakila and describe how you would determine whether it is in 2NF. 
 If it violates 2NF, explain the step */
 
 /* A relation is in 2NF if:
It is already in 1NF (all values atomic).
Every non-key attribute is fully functionally dependent on the whole primary key (not just part of it).
Consider the film_actor table:

 film_actor (
    actor_id   SMALLINT UNSIGNED,
    film_id    SMALLINT UNSIGNED,
    last_update TIMESTAMP,
    PRIMARY KEY (actor_id, film_id)
)
The composite key is (actor_id, film_id).

The column last_update depends on the entire pair (actor_id, film_id) (since it marks when the relationship was last updated).

✅ Therefore, film_actor does not violate 2NF. */

/* 3. Third Normal Form (3NF):
 a. Identify a table in Sakila that violates 3NF. Describe the transitive dependencies 
 present and outline the steps to normalize the table to 3NF. 

A relation is in 3NF if:
It is already in 2NF.
It has no transitive dependencies → i.e., non-key attributes must depend only on the key, not on another
 non-key attribute.
 
 The staff table is a good candidate
 
 staff (
    staff_id      TINYINT UNSIGNED PK,
    first_name    VARCHAR(45),
    last_name     VARCHAR(45),
    address_id    SMALLINT UNSIGNED,
    email         VARCHAR(50),
    store_id      TINYINT UNSIGNED,
    active        TINYINT(1),
    username      VARCHAR(16),
    password      VARCHAR(40),
    last_update   TIMESTAMP
)
Potential Issue
address_id → links to the address table.
But inside address, we also store city_id, and inside city we store country_id.
This creates a transitive dependency:
 To fix this:
Keep staff with only attributes directly related to staff.
Move details like city_id, country_id to their own proper tables (address, city, country) — which Sakila already has.
Ensure staff only keeps the foreign key address_id.
So, in Sakila’s design:
staff → keeps address_id.
address → has city_id.
city → has country_id.
That way, transitive dependencies are resolved.	 */

/*  CTE Basics:
 a. Write a query using a CTE to retrieve the distinct list of actor names and the number of films they 
 have acted in from the act */
 select * from film_actor;
 WITH actor_films AS (
	SELECT
		a.actor_id,
        CONCAT(first_name,' ',last_name) AS actor_name,
        COUNT(fa.film_id) AS film_count
	FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id,a.first_name,a.last_name
    )
    SELECT actor_name, fiLm_count
    FROM actor_films
    ORDER BY film_count DESC;
    
/* 6. CTE with Joins:
 a. Create a CTE that combines information from the film and language tables to display the film title, 
 language name, and rental rate. */

WITH film_info AS (
    SELECT 
        f.film_id,
        f.title AS film_title,
        l.name AS language_name,
        f.rental_rate
    FROM film f
    JOIN language l ON f.language_id = l.language_id
)
SELECT film_title, language_name, rental_rate
FROM film_info
ORDER BY language_name, film_title;

/* CTE for Aggregation:
 a. Write a query using a CTE to find the total revenue generated by each customer (sum of payments) 
 from the customer and payment tables. */
 
select * from customer;
select * from payment;

WITH total_revenue AS (
	SELECT c.customer_id,
			CONCAT(c.first_name,' ',c.last_name) AS customer_name,
            SUM(p.amount) AS revenue
	FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name,c.last_name
    )
    SELECT customer_name,
			revenue
	FROM total_revenue
    ORDER BY revenue DESC;
    
    /*  CTE with Window Functions:
 a. Utilize a CTE with a window function to rank films based on their rental duration from the film table. */
 
 WITH film_rank AS (
    SELECT 
        f.film_id,
        f.title AS film_title,
        f.rental_duration,
        RANK() OVER (ORDER BY f.rental_duration DESC) AS duration_rank
    FROM film f
)
SELECT film_title, rental_duration, duration_rank
FROM film_rank
ORDER BY duration_rank, film_title;

/* \ CTE and Filtering:
 a. Create a CTE to list customers who have made more than two rentals, and then join this CTE with the 
 customer  table to retrieve additional customer details */
 
 WITH frequent_customers AS (
    SELECT 
        r.customer_id,
        COUNT(r.rental_id) AS rental_count
    FROM rental r
    GROUP BY r.customer_id
    HAVING COUNT(r.rental_id) > 2
)
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    c.store_id,
    f.rental_count
FROM frequent_customers f
JOIN customer c ON f.customer_id = c.customer_id
ORDER BY f.rental_count DESC, customer_name;

/*  CTE for Date Calculations:
 a. Write a query using a CTE to find the total number of rentals made each month, considering the 
 rental_date from  the rental table */
 
 WITH monthly_rentals AS (
    SELECT 
        DATE_FORMAT(rental_date, '%Y-%m') AS rental_month,
        COUNT(rental_id) AS total_rentals
    FROM rental
    GROUP BY DATE_FORMAT(rental_date, '%Y-%m')
)
SELECT rental_month, total_rentals
FROM monthly_rentals
ORDER BY rental_month;

/* CTE for Recursive Search:
 a. Implement a recursive CTE to find all employees in the staff table who report to a specific manager, 
 considering the  reports_to column */
 
WITH RECURSIVE location_hierarchy AS (
    SELECT 
        c.city_id,
        c.city,
        c.country_id
    FROM city c
    WHERE c.city_id = 1   -- anchor (pick one city)

    UNION ALL

    SELECT 
        c.city_id,
        c.city,
        c.country_id
    FROM city c
    INNER JOIN location_hierarchy lh ON c.country_id = lh.country_id
)
SELECT * FROM location_hierarchy;

 

 
            

        
        







