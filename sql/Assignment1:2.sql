SHOW TABLES FROM sakila;
#SQL PRACTICE QUESTIONS
#1. Get all customers whose first name starts with 'J' and who are active.
SELECT * FROM sakila.customer WHERE first_name LIKE 'J%' AND active = TRUE;

#2. Find all films where the title contains the word 'ACTION' or the description contains 'WAR'.
SELECT * FROM sakila.film WHERE title LIKE '%ACTION%' OR description LIKE '%WAR%';

#3. List all customers whose last name is not 'SMITH' and whose first name ends with 'a'.
SELECT * FROM sakila.customer WHERE first_name LIKE '%a' AND NOT last_name = 'SMITH';

#4. Get all films where the rental rate is greater than 3.0 and the replacement cost is not null.
SELECT * FROM sakila.film WHERE rental_rate > 3.0 AND replacement_cost IS NOT NULL;

#5. Count how many customers exist in each store who have active status = 1.
SELECT COUNT(store_id) as customer_count, store_id FROM sakila.customer
WHERE active = TRUE
GROUP BY store_id
;

#6. Show distinct film ratings available in the film table.
SELECT DISTINCT(rating) FROM sakila.film;

#7. Find the number of films for each rental duration where the average length is more than 100 minutes.
SELECT COUNT(rental_duration) as film_count, rental_duration, AVG(length) as avg_length from sakila.film
GROUP BY rental_duration
HAVING avg_length > 100;

#8. List payment dates and total amount paid per date, but only include days where more than 100 payments were made.
SELECT DATE(payment_date) as payment_date, COUNT(payment_id) as total_payments, SUM(amount) as total_amount from sakila.payment 
GROUP BY DATE(payment_date)
HAVING total_payments > 100;

#9. Find customers whose email address is null or ends with '.org'.
SELECT * FROM sakila.customer WHERE email IS NULL or email LIKE '%.org';

#10. List all films with rating 'PG' or 'G', and order them by rental rate in descending order.
SELECT * FROM sakila.film WHERE rating IN ('PG', 'G')
ORDER BY rental_rate DESC;

#11. Count how many films exist for each length where the film title starts with 'T' and the count is more than 5.
SELECT COUNT(length) as length_count, length from sakila.film
WHERE title LIKE "T%"
GROUP BY length
HAVING length_count > 5;

#12. List all actors who have appeared in more than 10 films.
SELECT fa.actor_id, CONCAT(a.first_name, ' ', a.last_name) as actor_name, COUNT(fa.film_id) as film_count FROM sakila.film_actor fa
INNER JOIN sakila.actor a 
ON fa.actor_id = a.actor_id
GROUP BY fa.actor_id
HAVING film_count > 10;

#13. Find the top 5 films with the highest rental rates and longest lengths combined, ordering by rental rate first and length second.
SELECT * FROM sakila.film 
ORDER BY rental_rate, length DESC
LIMIT 5;

#14. Show all customers along with the total number of rentals they have made, ordered from most to least rentals.
SELECT r.customer_id, CONCAT(c.first_name, ' ', c.last_name) as customer_name,COUNT(r.rental_id) as rental_count FROM sakila.rental r 
INNER JOIN sakila.customer c 
ON r.customer_id = c.customer_id
GROUP BY r.customer_id
ORDER BY rental_count DESC;

#15. List the film titles that have never been rented.
SELECT title FROM sakila.film
WHERE film_id NOT IN (
    SELECT i.film_id FROM sakila.inventory i
    INNER JOIN sakila.rental r
    ON i.inventory_id = r.inventory_id
);

#assignment2_builtin_function
#1. Identify if there are duplicates in Customer table. Don't use customer id to check the duplicates
SELECT COUNT(*) AS total_customers, 
       COUNT(DISTINCT first_name, last_name, email) AS unique_customers,
       COUNT(*) - COUNT(DISTINCT first_name, last_name, email) AS duplicates
FROM sakila.customer;

#2. Number of times letter 'a' is repeated in film descriptions
SELECT description,CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'a', '')) AS repetition_count_a FROM sakila.film;

#3. Number of times each vowel is repeated in film descriptions 
SELECT description,
CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'a', '')) AS repetition_count_a, 
CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'e', '')) AS repetition_count_e, 
CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'i', '')) AS repetition_count_i,
CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'o', '')) AS repetition_count_o,
CHAR_LENGTH(description) - CHAR_LENGTH(REPLACE(LOWER(description), 'u', '')) AS repetition_count_u  
FROM sakila.film;

-- #4. Display the payments made by each customer
--         1. Month wise
--         2. Year wise
--         3. Week wise


SELECT * from sakila.customer;
SELECT * from sakila.payment;
#Month WISE
SELECT 
c.customer_id,
CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
MONTH(p.payment_date) AS payment_month,
SUM(p.amount) AS total_payment
FROM sakila.customer c
INNER JOIN sakila.payment p
ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name,
MONTH(p.payment_date)
ORDER BY c.customer_id, payment_month;

#Week wise
SELECT 
c.customer_id,
CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
WEEK(p.payment_date, 3) AS payment_week,
SUM(p.amount) AS total_payment
FROM sakila.customer c
INNER JOIN sakila.payment p
ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name,
WEEK(p.payment_date, 3)
ORDER BY c.customer_id, payment_week;

#Year wise
SELECT 
c.customer_id,
CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
YEAR(p.payment_date) AS payment_year,
SUM(p.amount) AS total_payment
FROM sakila.customer c
INNER JOIN sakila.payment p
ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name,
YEAR(p.payment_date)
ORDER BY c.customer_id, payment_year;


-- 5. Check if any given year is a leap year or not. You need not consider any table from sakila database. Write within the select query with hardcoded date
SELECT DISTINCT
    YEAR(rental_date) AS rental_year,
    IF(
        YEAR(rental_date) % 400 = 0
        OR (YEAR(rental_date) % 4 = 0
        AND YEAR(rental_date) % 100 <> 0),
        'Leap Year',
        'Not a Leap Year'
    ) AS year_status
FROM sakila.rental;

-- 6. Display number of days remaining in the current year from today.
SELECT DATEDIFF(
    CONCAT(YEAR(CURDATE()), '-12-31'),
    CURDATE()
) AS days_remaining; 

-- 7. Display quarter number(Q1,Q2,Q3,Q4) for the payment dates from payment table.
SELECT payment_date, CONCAT('Q', QUARTER(payment_date)) AS quarter_number FROM sakila.payment;


