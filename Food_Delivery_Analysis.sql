CREATE DATABASE food_delivery_analysis;

USE food_delivery_analysis;

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    restaurant_id VARCHAR(20),
    order_datetime DATETIME,
    order_amount DECIMAL(10,2),
    order_status VARCHAR(30),
    payment_method VARCHAR(30),
    discount_amount DECIMAL(10,2),
    Order_Year INT,
    Order_Month INT,
    Order_Month_Name VARCHAR(20),
    Order_Day INT,
    Order_Hour INT,
    Order_Weekday VARCHAR(20),
    Discount_Percentage DECIMAL(10,2),
    Net_Order_Amount DECIMAL(10,2),
    Order_Value_Category VARCHAR(30)
);

CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    city VARCHAR(100),
    signup_date DATE
);


CREATE TABLE restaurants (
    restaurant_id VARCHAR(20) PRIMARY KEY,
    restaurant_name VARCHAR(150),
    city VARCHAR(100),
    cuisine VARCHAR(100),
    rating DECIMAL(3,2)
);

CREATE TABLE deliveries (
    delivery_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    delivery_partner_id VARCHAR(20),
    pickup_datetime DATETIME,
    delivered_datetime DATETIME,
    delivery_minutes INT,
    delivery_rating DECIMAL(3,2),
    timestamp_valid BOOLEAN,
    Delivery_Performance VARCHAR(20),
    Delivery_Year INT,
    Delivery_Month INT,
    Delivery_Hour INT,
    Delivery_Weekday VARCHAR(20)
);

CREATE TABLE order_items (
    order_item_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    item_name VARCHAR(150),
    quantity INT,
    item_price DECIMAL(10,2)
);

CREATE TABLE cancellation_reasons (
    order_id VARCHAR(20),
    cancellation_reason VARCHAR(150)
);

SHOW TABLES;


SELECT COUNT(*) AS Total_Orders
FROM orders;

SELECT ROUND(SUM(order_amount), 2) AS Total_Sales
FROM orders
WHERE order_status = 'Delivered';

SELECT ROUND(AVG(order_amount), 2) AS Average_Order_Value
FROM orders
WHERE order_status = 'Delivered';

SELECT COUNT(*) AS Delivered_Orders
FROM orders
WHERE order_status = 'Delivered';

SELECT COUNT(*) AS Cancelled_Orders
FROM orders
WHERE order_status = 'Cancelled';

SELECT COUNT(*) AS Returned_Orders
FROM orders
WHERE order_status = 'Returned';

SELECT
    order_status,
    COUNT(*) AS Total_Orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 2
    ) AS Order_Percentage
FROM orders
GROUP BY order_status
ORDER BY Total_Orders DESC;


SELECT
    payment_method,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(order_amount), 2) AS Total_Order_Amount
FROM orders
GROUP BY payment_method
ORDER BY Total_Order_Amount DESC;

SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM orders
GROUP BY order_status;


SELECT
    Order_Year,
    Order_Month_Name,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(order_amount), 2) AS Total_Order_Amount,
    ROUND(AVG(order_amount), 2) AS Average_Order_Value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY Order_Year, Order_Month, Order_Month_Name
ORDER BY Order_Year, Order_Month;


SELECT
    r.restaurant_id,
    r.restaurant_name,
    r.city,
    r.cuisine,
    COUNT(o.order_id) AS Total_Orders,
    ROUND(SUM(o.order_amount), 2) AS Total_Sales,
    ROUND(AVG(o.order_amount), 2) AS Average_Order_Value
FROM orders o
JOIN restaurants_cleaned r
    ON o.restaurant_id = r.restaurant_id
WHERE o.order_status = 'Delivered'
GROUP BY
    r.restaurant_id,
    r.restaurant_name,
    r.city,
    r.cuisine
ORDER BY Total_Sales DESC
LIMIT 10;


SELECT
    item_name,
    SUM(quantity) AS Total_Quantity_Sold,
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(quantity * item_price), 2) AS Total_Item_Revenue
FROM order_items
GROUP BY item_name
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;


SELECT
    r.cuisine,
    COUNT(o.order_id) AS Total_Orders,
    ROUND(SUM(o.order_amount), 2) AS Total_Sales,
    ROUND(AVG(o.order_amount), 2) AS Average_Order_Value
FROM orders o
JOIN restaurants_cleaned r
    ON o.restaurant_id = r.restaurant_id
WHERE o.order_status = 'Delivered'
GROUP BY r.cuisine
ORDER BY Total_Sales DESC;


SELECT
    c.city,
    COUNT(o.order_id) AS Total_Orders,
    ROUND(SUM(o.order_amount), 2) AS Total_Sales,
    ROUND(AVG(o.order_amount), 2) AS Average_Order_Value
FROM orders o
JOIN customers_cleaned c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY Total_Sales DESC;


SELECT
    Delivery_Performance,
    COUNT(*) AS Total_Deliveries,
    ROUND(AVG(delivery_minutes), 2) AS Average_Delivery_Time,
    ROUND(AVG(delivery_rating), 2) AS Average_Rating
FROM deliveries
GROUP BY Delivery_Performance
ORDER BY Total_Deliveries DESC;


SELECT
    r.city,
    COUNT(d.delivery_id) AS Total_Deliveries,
    ROUND(AVG(d.delivery_minutes), 2) AS Average_Delivery_Time,
    ROUND(AVG(d.delivery_rating), 2) AS Average_Rating
FROM deliveries d
JOIN orders o
    ON d.order_id = o.order_id
JOIN restaurants_cleaned r
    ON o.restaurant_id = r.restaurant_id
GROUP BY r.city
ORDER BY Average_Delivery_Time ASC;


SELECT
    cancellation_reason,
    COUNT(*) AS Total_Cancellations,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM cancellation_reasons), 2
    ) AS Cancellation_Percentage
FROM cancellation_reasons
GROUP BY cancellation_reason
ORDER BY Total_Cancellations DESC;


SELECT
    c.city,
    COUNT(o.order_id) AS Cancelled_Orders
FROM orders o
JOIN customers_cleaned c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'Cancelled'
GROUP BY c.city
ORDER BY Cancelled_Orders DESC;


SELECT
    payment_method,
    COUNT(*) AS Cancelled_Orders
FROM orders
WHERE order_status = 'Cancelled'
GROUP BY payment_method
ORDER BY Cancelled_Orders DESC;


SELECT
    payment_method,
    COUNT(*) AS Total_Orders,
    SUM(
        CASE
            WHEN order_status = 'Cancelled' THEN 1
            ELSE 0
        END
    ) AS Cancelled_Orders,
    ROUND(
        SUM(
            CASE
                WHEN order_status = 'Cancelled' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS Cancellation_Rate
FROM orders
GROUP BY payment_method
ORDER BY Cancellation_Rate DESC;


SELECT
    c.customer_id,
    c.city,
    COUNT(o.order_id) AS Total_Orders,
    ROUND(SUM(o.order_amount), 2) AS Total_Spending
FROM customers_cleaned c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.city
ORDER BY Total_Spending DESC
LIMIT 5;


WITH Restaurant_Sales AS
(
    SELECT
        r.restaurant_id,
        r.restaurant_name,
        r.city,
        COUNT(o.order_id) AS Total_Orders,
        SUM(o.order_amount) AS Total_Sales
    FROM orders o
    JOIN restaurants_cleaned r
        ON o.restaurant_id = r.restaurant_id
    WHERE o.order_status = 'Delivered'
    GROUP BY
        r.restaurant_id,
        r.restaurant_name,
        r.city
)
SELECT
    restaurant_id,
    restaurant_name,
    city,
    Total_Orders,
    ROUND(Total_Sales, 2) AS Total_Sales
FROM Restaurant_Sales
ORDER BY Total_Sales DESC
LIMIT 10;


WITH Restaurant_Sales AS
(
    SELECT
        r.restaurant_id,
        r.restaurant_name,
        r.city,
        SUM(o.order_amount) AS Total_Sales
    FROM orders o
    JOIN restaurants_cleaned r
        ON o.restaurant_id = r.restaurant_id
    WHERE o.order_status = 'Delivered'
    GROUP BY
        r.restaurant_id,
        r.restaurant_name,
        r.city
)
SELECT
    restaurant_id,
    restaurant_name,
    city,
    ROUND(Total_Sales, 2) AS Total_Sales,
    RANK() OVER (
        ORDER BY Total_Sales DESC
    ) AS Sales_Rank
FROM Restaurant_Sales
ORDER BY Sales_Rank
LIMIT 10;


WITH Restaurant_Sales AS
(
    SELECT
        r.restaurant_id,
        r.restaurant_name,
        r.city,
        SUM(o.order_amount) AS Total_Sales
    FROM orders o
    JOIN restaurants_cleaned r
        ON o.restaurant_id = r.restaurant_id
    WHERE o.order_status = 'Delivered'
    GROUP BY
        r.restaurant_id,
        r.restaurant_name,
        r.city
)
SELECT
    restaurant_id,
    restaurant_name,
    city,
    ROUND(Total_Sales, 2) AS Total_Sales,

    RANK() OVER (
        ORDER BY Total_Sales DESC
    ) AS Sales_Rank,

    DENSE_RANK() OVER (
        ORDER BY Total_Sales DESC
    ) AS Dense_Sales_Rank

FROM Restaurant_Sales
ORDER BY Total_Sales DESC
LIMIT 10;


WITH Monthly_Sales AS
(
    SELECT
        Order_Year,
        Order_Month,
        Order_Month_Name,
        SUM(order_amount) AS Total_Sales
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY
        Order_Year,
        Order_Month,
        Order_Month_Name
)
SELECT
    Order_Year,
    Order_Month_Name,
    ROUND(Total_Sales, 2) AS Monthly_Sales,

    ROUND(
        SUM(Total_Sales) OVER (
            PARTITION BY Order_Year
            ORDER BY Order_Month
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS Running_Total

FROM Monthly_Sales
ORDER BY Order_Year, Order_Month;