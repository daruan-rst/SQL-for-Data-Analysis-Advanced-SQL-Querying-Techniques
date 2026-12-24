-- From Mandy Smore(Analyst, Maven Candies): 
 -- "
 -- Our Inventory management team would like to review products produced by each factory.

 -- Can you give me a list of our factories, along with names of the products they produce and the number of products they produce?

 -- Thanks!
 -- Mandy
 -- "

-- RESULTS PREVIES: factory | product_name | num_products 

-- 0) Connect to database (MySQL)
USE advanced-sql-db;

-- 1) Viewing the product table

SELECT * FROM products p;

-- 2) Subquery to find the number of products that each query produces

select factory, COUNT(product_name) from products group by factory;

-- 3) Final Answer

select p1.factory, p2.product_name, p1.num_products
from 
(select p.factory, COUNT(p.product_name) as num_products from products p group by p.factory) as p1 -- query from previous answer
inner join (SELECT * FROM products) as p2
on p1.factory  = p2.factory;

-- SOLUTION FROM THE INSTRUCTOR
-- All products and their total number of products
select factory, COUNT(product_id) as num_products 
from products 
group by factory;

-- Final Query by subqueries
select fp.factory, fp.product_name, fn.num_products FROM

(select factory, product_name 
from products) fp	

left join

(select factory, COUNT(product_id) as num_products 
from products 
group by factory) fn

on fp.factory = fn.factory
order by fp.factory, fp.product_name;