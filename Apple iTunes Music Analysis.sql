CREATE TABLE customers (
customer_id INTEGER PRIMARY KEY,
first_name TEXT,
last_name TEXT,
company TEXT,
address TEXT,
city TEXT,
state TEXT,
country TEXT,
postal_code TEXT,
phone TEXT,
fax TEXT,
email TEXT,
support_rep_id INTEGER
);



CREATE TABLE employees (
employee_id INTEGER PRIMARY KEY,
last_name TEXT,
first_name TEXT,
title TEXT,
reports_to INTEGER,
levels TEXT,
birthdate TEXT,
hire_date TEXT,
address TEXT,
city TEXT,
state TEXT,
country TEXT,
postal_code TEXT,
phone TEXT,
fax TEXT,
email TEXT
);



CREATE TABLE artist (
artist_id INTEGER PRIMARY KEY,
name TEXT
);


CREATE TABLE albums (
album_id INTEGER PRIMARY KEY,
title TEXT,
artist_id INTEGER
);


CREATE TABLE genres (
genre_id INTEGER PRIMARY KEY,
name TEXT
);


CREATE TABLE media_types (
media_type_id INTEGER PRIMARY KEY,
name TEXT
);


CREATE TABLE tracks (
track_id INTEGER PRIMARY KEY,
name TEXT,
album_id INTEGER,
media_type_id INTEGER,
genre_id INTEGER,
composer TEXT,
milliseconds INTEGER,
bytes INTEGER,
unit_price NUMERIC
);


CREATE TABLE invoices (
invoice_id INTEGER PRIMARY KEY,
customer_id INTEGER,
invoice_date DATE,
billing_address TEXT,
billing_city TEXT,
billing_state TEXT,
billing_country TEXT,
billing_postal_code TEXT,
total NUMERIC
);


CREATE TABLE invoice_line (
invoice_line_id INTEGER PRIMARY KEY,
invoice_id INTEGER,
track_id INTEGER,
unit_price NUMERIC,
quantity INTEGER
);


CREATE TABLE playlists (
playlist_id INTEGER PRIMARY KEY,
name TEXT
);


CREATE TABLE playlist_track (
playlist_id INTEGER,
track_id INTEGER
);


--Tables check--
SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema = 'public';



--Data preview--
SELECT * FROM customers LIMIT 10;
SELECT * FROM invoices LIMIT 10;
SELECT * FROM tracks LIMIT 10;



--Analysis queries--

--Total Customers--
SELECT COUNT(*) AS total_customers
FROM customers;


--Total Sales (Revenue)--
SELECT SUM(total) AS total_revenue
FROM invoices;


--Revenue by Country--
SELECT billing_country, SUM(total) AS revenue
FROM invoices
GROUP BY billing_country
ORDER BY revenue DESC;


--Top Customers--
SELECT c.first_name, c.last_name, SUM(i.total) AS spending
FROM customers c
JOIN invoices i
ON c.customer_id = i.customer_id
GROUP BY c.first_name, c.last_name
ORDER BY spending DESC;


--Country wise Customers--
SELECT country, COUNT(*)
FROM customers
GROUP BY country;


--Most Sold Songs--
SELECT track_id, COUNT(*) AS sales
FROM invoice_line
GROUP BY track_id
ORDER BY sales DESC;


--Most Popular Genre--
SELECT g.name, COUNT(*) AS total_tracks
FROM tracks t
JOIN genres g ON t.genre_id = g.genre_id
GROUP BY g.name
ORDER BY total_tracks DESC;


--Top Artists--
SELECT a.name, COUNT(*) AS sales
FROM invoice_line il
JOIN tracks t ON il.track_id = t.track_id
JOIN albums al ON t.album_id = al.album_id
JOIN artist a ON al.artist_id = a.artist_id
GROUP BY a.name
ORDER BY sales DESC
LIMIT 5;


--Top 10 Most Expensive Tracks--
SELECT name, unit_price
FROM tracks
ORDER BY unit_price DESC
LIMIT 10;


--Customers With Their Country--
SELECT first_name, last_name, country
FROM customers
ORDER BY country;


--Most Sold Songs--
SELECT track_id, COUNT(*) AS sales
FROM invoice_line
GROUP BY track_id
ORDER BY sales DESC;


--Tracks With Artist Name (JOIN Example)--
SELECT t.name AS track_name, a.name AS artist
FROM tracks t
JOIN albums al ON t.album_id = al.album_id
JOIN artist a ON al.artist_id = a.artist_id
LIMIT 10;


--Advanced Analytics--
--Rank Customers by Spending(Window Function)---
SELECT 
c.first_name,
c.last_name,
SUM(i.total) AS total_spent,
ROW_NUMBER() OVER(ORDER BY SUM(i.total) DESC) AS customer_rank
FROM customers c
JOIN invoices i 
ON c.customer_id = i.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC;


--Rank Tracks by Popularity--
SELECT 
t.name AS track_name,
COUNT(il.track_id) AS sales,
RANK() OVER(ORDER BY COUNT(il.track_id) DESC) AS popularity_rank
FROM invoice_line il
JOIN tracks t 
ON il.track_id = t.track_id
GROUP BY t.name
ORDER BY sales DESC
LIMIT 10;


--Top Customer in Each Country (Advanced Window Function)--
SELECT *
FROM (
SELECT 
c.country,
c.first_name,
c.last_name,
SUM(i.total) AS spending,
RANK() OVER(PARTITION BY c.country ORDER BY SUM(i.total) DESC) AS rank
FROM customers c
JOIN invoices i
ON c.customer_id = i.customer_id
GROUP BY c.country, c.customer_id
) ranked
WHERE rank = 1;


--Customer Segmentation (High / Medium / Low)--
SELECT 
c.first_name,
c.last_name,
SUM(i.total) AS spending,
CASE
WHEN SUM(i.total) > 40 THEN 'High Value'
WHEN SUM(i.total) BETWEEN 20 AND 40 THEN 'Medium Value'
ELSE 'Low Value'
END AS customer_segment
FROM customers c
JOIN invoices i
ON c.customer_id = i.customer_id
GROUP BY c.customer_id
ORDER BY spending DESC;


--Top Genre by Revenue (CTE Example)--
WITH genre_sales AS (
SELECT 
g.name AS genre,
SUM(il.unit_price * il.quantity) AS revenue
FROM invoice_line il
JOIN tracks t ON il.track_id = t.track_id
JOIN genres g ON t.genre_id = g.genre_id
GROUP BY g.name
)

SELECT *
FROM genre_sales
ORDER BY revenue DESC;


