-- 1. What is the name of the table that holds the items Northwind sells?
-- products
-- 2. Write a query to list the product id, product name, and unit price of every
-- product.
SELECT
	productid,
    productname,
    unitprice
FROM
	products;
-- 3. Write a query to list the product id, product name, and unit price of every
-- product. Except this time, order then in ascending order by price.
SELECT
	productid,
    productname,
    unitprice
FROM 
	products
ORDER BY
	unitprice ASC;
-- 4. What are the products that we carry where the unit price is $7.50 or less?
SELECT 
	productname,
	unitprice
FROM
	products
ORDER BY
	unitprice BETWEEN 0 AND 7.5 DESC; 
    
-- Konbu	6.0000
-- Guaran Fantstica	4.5000
-- Geitost	2.5000
-- Filo Mix	7.0000
-- Tourtire	7.4500

-- 5. What are the products that we carry where we have at least 100 units on hand?
-- Order them in descending order by price.
SELECT
	productname,
    UnitPrice,
	UnitsInStock
FROM
	products
ORDER BY
	UnitsInStock >= 100 AND unitprice DESC;

-- Grandma's Boysenberry Spread	25.0000	120
-- Inlagd Sill	19.0000	112
-- Geitost	2.5000	112
-- Sasquatch Ale	14.0000	111
-- Gustaf's Knckebrd	21.0000	104
-- Boston Crab Meat	18.4000	123
-- Pt chinois	24.0000	115
-- Sirop d'rable	28.5000	113
-- Rd Kaviar	15.0000	101
-- Rhnbru Klosterbier	7.7500	125

-- 6. What are the products that we carry where we have at least 100 units on hand?
-- Order them in descending order by price. If two or more have the same price, list
-- those in ascending order by product name.


-- 7. What are the products that we carry where we have no units on hand, but 1 or
-- more units of them on backorder? Order them by product name.
SELECT
	productname,
	unitsinstock,
	unitsonorder
FROM
	products
ORDER BY
	unitsinstock = 0 AND unitsonorder >=1 AND productname ASC;
    
    -- Gorgonzola Telino	0	70

-- 8. What is the name of the table that holds the types (categories) of the items
-- Northwind sells?
-- categories
-- 9. Write a query that lists all of the columns and all the rows of the categories table?
-- What is the category id of seafood?
SELECT
	*
FROM
categories;

-- the category id for seafood is categoryid 8

-- 10. Examine the Products table. How does it identify the type (category) of each item
-- sold? Write a query to list all of the seafood items we carry.
SELECT
	categoryid,
    productname
FROM
	products
ORDER BY
	categoryid DESC;

-- Seafood Items (12)
-- 8	Ikura
-- 8	Konbu
-- 8	Gravad lax
-- 8	Boston Crab Meat
-- 8	Nord-Ost Matjeshering
-- 8	Escargots de Bourgogne
-- 8	Carnarvon Tigers
-- 8	Spegesild
-- 8	Rd Kaviar
-- 8	Jack's New England Clam Chowder
-- 8	Rogede sild
-- 8	Inlagd Sill

-- 11. What are the first and last names of all of the Northwind employees?
SELECT
	firstname,
    lastname
FROM
	employees;

-- Nancy	Davolio
-- Andrew	Fuller
-- Janet	Leverling
-- Margaret	Peacock
-- Steven	Buchanan
-- Michael	Suyama
-- Robert	King
-- Laura	Callahan
-- Anne	Dodsworth

-- 12. What employees have "manager" in their titles?
SELECT
	firstname,
    lastname,
    title
FROM
	employees
WHERE
	title = 'manager';

-- 13. List the distinct job titles in employees.
-- 14. What employees have a salary that is between $200 0 and $2500?
-- 15. List all the information about all of Northwind's suppliers.
-- 16. Examine the Products table. How do you know what supplier supplies each
-- product? Write a query to list all the items that "Tokyo Traders" supplies to
-- Northwind