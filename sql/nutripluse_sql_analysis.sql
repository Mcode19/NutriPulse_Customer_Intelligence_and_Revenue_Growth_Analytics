CREATE database nutripulse;
USE nutripulse;
SELECT database();

  
CREATE TABLE marketing_campaigns (

    /* Unique campaign identifier */
    campaign_id VARCHAR(20) PRIMARY KEY,

    /* Campaign name */
    campaign_name VARCHAR(100) NOT NULL,

    /* Campaign category */
    campaign_type VARCHAR(50) NOT NULL,

    /* Marketing channel */
    channel VARCHAR(50) NOT NULL,

    /* Campaign start date */
    start_date DATE NOT NULL,

    /* Campaign end date */
    end_date DATE NOT NULL,

    /* Marketing spend */
    budget DECIMAL(12,2) NOT NULL,

    /* Number of impressions */
    impressions INT NOT NULL,

    /* Number of clicks */
    clicks INT NOT NULL,

    /* Number of conversions */
    conversions INT NOT NULL,

    /* Conversion percentage */
    conversion_rate DECIMAL(8,2) NOT NULL,

    /* Revenue generated from campaign */
    revenue_attributed DECIMAL(12,2) NOT NULL,

    /* ROI percentage */
    roi_percentage DECIMAL(10,2) NOT NULL,

    /* Campaign result status */
    status VARCHAR(50) NOT NULL

);
SHOW TABLES;

 
CREATE TABLE products (

    /* Unique product identifier */
    product_id VARCHAR(20) PRIMARY KEY,

    /* Full product name */
    product_name VARCHAR(150) NOT NULL,

    /* Main category */
    category VARCHAR(50) NOT NULL,

    /* Detailed category */
    sub_category VARCHAR(50) NOT NULL,

    /* Product flavour */
    flavour_variant VARCHAR(50) NOT NULL,

    /* Package size */
    package_size VARCHAR(30) NOT NULL,

    /* Manufacturing / acquisition cost */
    cost_price DECIMAL(10,2) NOT NULL,

    /* Selling price */
    selling_price DECIMAL(10,2) NOT NULL,

    /* Product profit margin percentage */
    profit_margin_pct DECIMAL(8,2) NOT NULL,

    /* Product launch date */
    launch_date DATE NOT NULL,

    /* Product active status */
    is_active BOOLEAN NOT NULL

);
SHOW TABLES;


CREATE TABLE customers (

    /* Unique customer identifier */
    customer_id VARCHAR(20) PRIMARY KEY,

    /* Customer first name */
    first_name VARCHAR(50) NOT NULL,

    /* Customer last name */
    last_name VARCHAR(50) NOT NULL,

    /* Customer email address */
    email VARCHAR(100) NOT NULL,

    /* Customer phone number */
    phone VARCHAR(20) NOT NULL,

    /* Gender */
    gender VARCHAR(20) NOT NULL,

    /* Customer age */
    age INT NOT NULL,

    /* Customer city */
    city VARCHAR(50) NOT NULL,

    /* Customer state */
    state VARCHAR(50) NOT NULL,

    /* Tier1, Tier2, Tier3 */
    city_tier VARCHAR(20) NOT NULL,

    /* Acquisition source */
    acquisition_channel VARCHAR(50) NOT NULL,

    /* Campaign responsible for acquisition */
    acquisition_campaign_id VARCHAR(20),

    /* Customer registration date */
    registration_date DATE NOT NULL,

    /* First purchase date */
    first_order_date DATE,

    /* YYYY-MM cohort */
    acquisition_cohort VARCHAR(10) NOT NULL,

    /* Most recent purchase date */
    last_order_date DATE,

    /* Customer classification */
    customer_segment VARCHAR(50) NOT NULL,

    /* Active / Inactive */
    is_active BOOLEAN NOT NULL,

    CONSTRAINT fk_customer_campaign
    FOREIGN KEY (acquisition_campaign_id)
    REFERENCES marketing_campaigns(campaign_id)

);
SHOW TABLES;
 

CREATE TABLE orders (

    /* Unique order identifier */
    order_id VARCHAR(20) PRIMARY KEY,

    /* Customer placing order */
    customer_id VARCHAR(20) NOT NULL,

    /* Date of order */
    order_date DATE NOT NULL,

    /* Completed / Cancelled etc */
    order_status VARCHAR(50) NOT NULL,

    /* Amount before discount */
    gross_amount DECIMAL(12,2) NOT NULL,

    /* Discount value */
    discount_amount DECIMAL(12,2) NOT NULL,

    /* Coupon code used */
    discount_code VARCHAR(50),

    /* Discount percentage */
    discount_pct DECIMAL(8,2) NOT NULL,

    /* Amount after discount */
    net_amount DECIMAL(12,2) NOT NULL,

    /* Shipping charge */
    shipping_fee DECIMAL(10,2) NOT NULL,

    /* Final amount paid */
    total_amount DECIMAL(12,2) NOT NULL,

    /* UPI, Card, Wallet, COD */
    payment_method VARCHAR(50) NOT NULL,

    /* Marketing campaign attribution */
    campaign_id VARCHAR(20),

    /* First order flag */
    is_first_order BOOLEAN NOT NULL,

    /* Customer order sequence */
    order_number INT NOT NULL,

    /* Days between current and previous order */
    days_since_prev_order INT,

    /* Repeat purchase flag */
    is_repeat_order BOOLEAN NOT NULL,

    /* Campaign / Organic */
    attribution_source VARCHAR(50) NOT NULL,

    /* Derived date fields */
    order_year INT NOT NULL,
    order_month INT NOT NULL,
    order_quarter INT NOT NULL,
    order_yearmonth VARCHAR(10) NOT NULL,

    CONSTRAINT fk_order_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    CONSTRAINT fk_order_campaign
    FOREIGN KEY (campaign_id)
    REFERENCES marketing_campaigns(campaign_id)

);
SHOW TABLES;

 
CREATE TABLE order_details (

    /* Unique line-item identifier */
    order_detail_id VARCHAR(20) PRIMARY KEY,

    /* Order reference */
    order_id VARCHAR(20) NOT NULL,

    /* Product reference */
    product_id VARCHAR(20) NOT NULL,

    /* Quantity purchased */
    quantity INT NOT NULL,

    /* Product selling price at time of purchase */
    unit_price_at_sale DECIMAL(12,2) NOT NULL,

    /* Product-level discount */
    line_discount DECIMAL(12,2) NOT NULL,

    /* Final line amount */
    line_total DECIMAL(12,2) NOT NULL,

    CONSTRAINT fk_orderdetails_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    CONSTRAINT fk_orderdetails_product
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)

);
SHOW TABLES;




SELECT COUNT(*) AS  total_rows
FROM marketing_campaigns ;

DESCRIBE marketing_campaigns ;

SELECT  *
FROM marketing_campaigns  
LIMIT 10;

SHOW CREATE TABLE marketing_campaigns ;

SELECT 
min(campaign_id) AS first_campaign ,
max(campaign_id) AS last_campaign
FROM marketing_campaigns ;




SHOW CREATE TABLE  products ;

SELECT COUNT(*) AS  total_rows
FROM products;

DESCRIBE products ;

SELECT  *
FROM  products 
LIMIT 10;

SELECT 
min(product_id )   ,
max(product_id )  
FROM  products  ;




SHOW CREATE TABLE   customers;

DESCRIBE customers  ;

SELECT  *
FROM   customers
LIMIT 10;

SELECT COUNT(*) AS  total_customers
FROM customers;      

SET SQL_SAFE_UPDATES = 0;
DELETE  from customers;

SELECT COUNT(*) AS  total_customers
FROM customers;  
  
SELECT COUNT(*) AS  total_customers
FROM customers
WHERE acquisition_campaign_id IS NULL;  
  
SELECT COUNT(*) AS  total_marketing_campaigns
FROM marketing_campaigns ;





DESCRIBE orders  ;

SELECT COUNT(*)  AS total_orders  
FROM  orders ;

SET SQL_SAFE_UPDATES = 0;
DELETE  from orders;

SELECT  *
FROM  orders
LIMIT 10;

SELECT 
min(order_id) AS first_order ,
max(order_id) AS last_order
FROM  orders ;




SHOW CREATE TABLE  order_details;

DESCRIBE orders  ;

SELECT COUNT(*)  AS total_orders  
FROM   order_details ;

SELECT  *
FROM   order_details
LIMIT 10;

SELECT 
min(order_id) AS first_order ,
max(order_id) AS last_order
FROM   order_details ;




SELECT COUNT(*) AS marketing_campaigns_rows
FROM marketing_campaigns;

SELECT COUNT(*) AS products_rows
FROM products;

SELECT COUNT(*) AS customers_rows
FROM customers;

SELECT COUNT(*) AS orders_rows
FROM orders;

SELECT COUNT(*) AS order_details_rows
FROM order_details;




SELECT campaign_id, COUNT(*)
FROM marketing_campaigns
GROUP BY campaign_id
HAVING COUNT(*) > 1;

SELECT product_id, COUNT(*)
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT order_detail_id, COUNT(*)
FROM order_details
GROUP BY order_detail_id
HAVING COUNT(*) > 1;




SELECT COUNT(*) AS null_customers
FROM customers
WHERE customer_id IS NULL;

SELECT COUNT(*) AS null_products
FROM products
WHERE product_id IS NULL;

SELECT COUNT(*) AS null_orders
FROM orders
WHERE order_id IS NULL;

SELECT COUNT(*) AS null_order_details
FROM order_details
WHERE order_detail_id IS NULL;




SELECT *
FROM customers c
LEFT JOIN marketing_campaigns mc
ON c.acquisition_campaign_id = mc.campaign_id
WHERE c.acquisition_campaign_id IS NOT NULL
AND mc.campaign_id IS NULL;

SELECT *
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT *
FROM orders o
LEFT JOIN marketing_campaigns mc
ON o.campaign_id = mc.campaign_id
WHERE o.campaign_id IS NOT NULL
AND mc.campaign_id IS NULL;

SELECT *
FROM order_details od
LEFT JOIN orders o
ON od.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT *
FROM order_details od
LEFT JOIN products p
ON od.product_id = p.product_id
WHERE p.product_id IS NULL;

 


SELECT
MIN(age) AS min_age,
MAX(age) AS max_age
FROM customers;

SELECT
MIN(selling_price) AS min_selling_price ,
MAX(selling_price) AS max_selling_price 
FROM products;

SELECT
MIN(total_amount),
MAX(total_amount)
FROM orders;




SELECT  * FROM marketing_campaigns LIMIT 10;

SELECT * FROM products LIMIT 10;

SELECT  * FROM customers LIMIT 10;

SELECT * FROM orders LIMIT 10;

SELECT * FROM order_details LIMIT 10;




SELECT SUM(total_amount) AS total_revenue
FROM orders;

SELECT COUNT(order_id) AS total_orders
FROM orders;

SELECT
    order_year,
    order_month,
    SUM(total_amount) AS monthly_revenue
FROM orders
GROUP BY
    order_year,
    order_month
ORDER BY
    order_year,
    order_month;
    
    SELECT
    order_year,
    order_quarter,
    SUM(total_amount) AS quarterly_revenue
FROM orders
GROUP BY
    order_year,
    order_quarter
ORDER BY
    order_year,
    order_quarter;
    
    SELECT
    order_year,
    order_month,
    SUM(total_amount) AS monthly_revenue,
    LAG(SUM(total_amount)) OVER (
        ORDER BY order_year, order_month
    ) AS previous_month_revenue,
    ROUND(
        (
            (SUM(total_amount) -
            LAG(SUM(total_amount)) OVER (ORDER BY order_year, order_month))
            /
            LAG(SUM(total_amount)) OVER (ORDER BY order_year, order_month)
        ) * 100,
        2
    ) AS revenue_growth_percentage
FROM orders
GROUP BY
    order_year,
    order_month
ORDER BY
    order_year,
    order_month;

SELECT
    ROUND(AVG(total_amount), 2) AS average_order_value
FROM orders;

SELECT
    order_year,
    order_month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY
    order_year,
    order_month
ORDER BY
    order_year,
    order_month;




 SELECT
    YEAR(first_order_date) AS order_year,
    MONTH(first_order_date) AS order_month,
    COUNT(customer_id) AS new_customers
FROM customers
GROUP BY
    YEAR(first_order_date),
    MONTH(first_order_date)
ORDER BY
    order_year,
    order_month;
    
    SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1
ORDER BY total_orders DESC;

SELECT
    COUNT(customer_id) AS active_customers
FROM customers
WHERE is_active = TRUE;

SELECT
    COUNT(customer_id) AS inactive_customers
FROM customers
WHERE is_active = FALSE;

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    ROUND(SUM(o.total_amount), 2) AS customer_lifetime_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    customer_name
ORDER BY customer_lifetime_value DESC;




SELECT
    p.product_id,
    p.product_name,
    ROUND(SUM(od.line_total),2) AS total_revenue
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_revenue DESC;

SELECT
    p.product_id,
    p.product_name,
    ROUND(SUM(od.line_total),2) AS total_revenue
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_revenue ASC;

SELECT
    p.product_id,
    p.product_name,
    ROUND(SUM(od.line_total),2) AS product_revenue
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY product_revenue DESC;

SELECT
    p.category,
    ROUND(SUM(od.line_total),2) AS category_revenue
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY
    p.category
ORDER BY category_revenue DESC;

SELECT
    p.product_id,
    p.product_name,
    SUM(od.quantity) AS total_quantity_sold
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_quantity_sold DESC;




SELECT
    mc.campaign_name,
    ROUND(SUM(o.total_amount),2) AS campaign_revenue
FROM marketing_campaigns mc
JOIN customers c
ON mc.campaign_id = c.acquisition_campaign_id
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    mc.campaign_name
ORDER BY campaign_revenue DESC;

SELECT
    c.acquisition_channel,
    ROUND(SUM(o.total_amount),2) AS channel_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.acquisition_channel
ORDER BY channel_revenue DESC;

SELECT
    mc.campaign_name,
    ROUND(SUM(o.total_amount),2) AS revenue,
    mc.budget,
    ROUND(((SUM(o.total_amount)-mc.budget)/mc.budget)*100,2) AS roi_percentage
FROM marketing_campaigns mc
JOIN customers c
ON mc.campaign_id = c.acquisition_campaign_id
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    mc.campaign_name,
    mc.budget
ORDER BY roi_percentage DESC;

SELECT
    mc.campaign_name,
    ROUND(SUM(o.total_amount),2) AS campaign_revenue
FROM marketing_campaigns mc
JOIN customers c
ON mc.campaign_id = c.acquisition_campaign_id
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    mc.campaign_name
ORDER BY campaign_revenue DESC;

SELECT
    mc.campaign_name,
    ROUND(SUM(o.total_amount),2) AS campaign_revenue
FROM marketing_campaigns mc
JOIN customers c
ON mc.campaign_id = c.acquisition_campaign_id
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    mc.campaign_name
ORDER BY campaign_revenue ASC;