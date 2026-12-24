
USE orderflow;

-- OrderFlow: Transaction Seed Data
-- Requires schema.sql and seed.sql
-- Run on a clean development database with no existing orders.

START TRANSACTION;

-- Retrieve customer IDs
SET @rahul = (SELECT customer_id FROM customers WHERE email = 'rahul@example.com');
SET @priya = (SELECT customer_id FROM customers WHERE email = 'priya@example.com');
SET @arjun = (SELECT customer_id FROM customers WHERE email = 'arjun@example.com');
SET @sneha = (SELECT customer_id FROM customers WHERE email = 'sneha@example.com');

-- Retrieve product IDs
SET @pepsi = (SELECT product_id FROM products WHERE name = 'Pepsi');
SET @coke = (SELECT product_id FROM products WHERE name = 'Coca-Cola');
SET @water = (SELECT product_id FROM products WHERE name = 'Water Bottle');
SET @lays = (SELECT product_id FROM products WHERE name = 'Lays');
SET @doritos = (SELECT product_id FROM products WHERE name = 'Doritos');
SET @milk = (SELECT product_id FROM products WHERE name = 'Milk');
SET @butter = (SELECT product_id FROM products WHERE name = 'Butter');
SET @shampoo = (SELECT product_id FROM products WHERE name = 'Shampoo');
SET @toothpaste = (SELECT product_id FROM products WHERE name = 'Toothpaste');
SET @rice = (SELECT product_id FROM products WHERE name = 'Rice 1kg');

-- Order 1: Rahul - Completed
INSERT INTO orders (customer_id, status)
VALUES (@rahul, 'COMPLETED');

SET @o1 = LAST_INSERT_ID();

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(@o1, @pepsi, 2, 40),
(@o1, @lays, 3, 20);

-- Order 2: Priya - Completed
INSERT INTO orders (customer_id, status)
VALUES (@priya, 'COMPLETED');

SET @o2 = LAST_INSERT_ID();

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(@o2, @shampoo, 1, 150),
(@o2, @toothpaste, 2, 80);

-- Order 3: Rahul - Completed
INSERT INTO orders (customer_id, status)
VALUES (@rahul, 'COMPLETED');

SET @o3 = LAST_INSERT_ID();

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(@o3, @milk, 2, 30),
(@o3, @butter, 1, 60);

-- Order 4: Arjun - Completed
INSERT INTO orders (customer_id, status)
VALUES (@arjun, 'COMPLETED');

SET @o4 = LAST_INSERT_ID();

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(@o4, @doritos, 4, 50),
(@o4, @coke, 2, 45);

-- Order 5: Sneha - Pending
INSERT INTO orders (customer_id, status)
VALUES (@sneha, 'PENDING');

SET @o5 = LAST_INSERT_ID();

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(@o5, @rice, 2, 70),
(@o5, @water, 3, 20);

-- Order 6: Priya - Completed
INSERT INTO orders (customer_id, status)
VALUES (@priya, 'COMPLETED');

SET @o6 = LAST_INSERT_ID();

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(@o6, @pepsi, 5, 40),
(@o6, @doritos, 2, 50);

-- Order 7: Arjun - Cancelled
INSERT INTO orders (customer_id, status)
VALUES (@arjun, 'CANCELLED');

SET @o7 = LAST_INSERT_ID();

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(@o7, @shampoo, 2, 150);

-- Order 8: Rahul - Completed
INSERT INTO orders (customer_id, status)
VALUES (@rahul, 'COMPLETED');

SET @o8 = LAST_INSERT_ID();

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(@o8, @rice, 3, 70),
(@o8, @milk, 2, 30);

-- Payment records
INSERT INTO payments
(order_id, payment_method, amount, payment_status)
VALUES
(@o1, 'UPI', 140, 'SUCCESS'),
(@o2, 'CREDIT_CARD', 310, 'SUCCESS'),
(@o3, 'CASH', 120, 'SUCCESS'),
(@o4, 'UPI', 290, 'FAILED'),
(@o4, 'CREDIT_CARD', 290, 'SUCCESS'),
(@o5, 'UPI', 200, 'PENDING'),
(@o6, 'PAYPAL', 300, 'SUCCESS'),
(@o8, 'UPI', 270, 'SUCCESS');

COMMIT;

-- Verify seeded records
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_order_items FROM order_items;
SELECT COUNT(*) AS total_payments FROM payments;

-- Verify successful payment revenue
SELECT SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'SUCCESS';
