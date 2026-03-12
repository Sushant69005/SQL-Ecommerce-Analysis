-- CHECKING TOTAL REVENUE

SELECT SUM(amount) AS total_revenue FROM payments;

-- CHECKING TOTAL REVENUE BY PRODUCT

SELECT products.product_name,SUM(order_items.quantity * products.price) AS revenue FROM order_items 
JOIN products  ON order_items.product_id = products.product_id
JOIN orders  ON order_items.order_id = orders.order_id
WHERE orders.order_status = 'Delivered'
GROUP BY products.product_name
ORDER BY revenue DESC;

-- CHECKING BEST SELLING PRODUCTS

SELECT products.product_name,SUM(order_items.quantity) AS total_sold FROM order_items 
JOIN products  ON order_items.product_id = products.product_id
GROUP BY products.product_name
ORDER BY total_sold DESC;

-- CHECKING THE COUNT OF CANCELLED ORDERS

SELECT COUNT(*) AS cancelled_orders
FROM orders
WHERE order_status = 'Cancelled';

-- CHECKING TOP CUSTOMERS BY SPEND

SELECT customers.name,SUM(payments.amount) AS total_spent FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
JOIN payments ON orders.order_id = payments.order_id
GROUP BY customers.name
ORDER BY total_spent DESC;