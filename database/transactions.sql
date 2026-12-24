
USE orderflow;

-- ==========================================
-- OrderFlow: Transactions and ACID
-- ==========================================


-- ==========================================
-- PART 1: ROLLBACK Demonstration
-- ==========================================

START TRANSACTION;

SELECT product_id, name, stock
FROM products
WHERE name = 'Pepsi';

UPDATE products
SET stock = stock + 10
WHERE name = 'Pepsi';

SELECT product_id, name, stock
FROM products
WHERE name = 'Pepsi';

-- Undo the stock modification
ROLLBACK;

-- Verify original stock is restored
SELECT product_id, name, stock
FROM products
WHERE name = 'Pepsi';


-- ==========================================
-- PART 2: SAVEPOINT Demonstration
-- ==========================================

START TRANSACTION;

UPDATE products
SET stock = stock + 10
WHERE name = 'Pepsi';

SAVEPOINT stock_checkpoint;

UPDATE products
SET stock = stock + 20
WHERE name = 'Lays';

-- Undo only the Lays modification
ROLLBACK TO SAVEPOINT stock_checkpoint;

SELECT product_id, name, stock
FROM products
WHERE name IN ('Pepsi', 'Lays');

-- Undo remaining changes to preserve seed data
ROLLBACK;


-- ==========================================
-- PART 3: Retail Purchase Transaction
-- ==========================================

-- Customer: Vikram Singh
-- Pepsi: 3 units
-- Lays: 2 units
-- Expected total at original prices: Rs. 160
-- Payment method: UPI (simulated)
--
-- IMPORTANT:
-- Execute this section statement by statement.
-- If any statement fails or a stock update
-- affects anything other than one row,
-- execute ROLLBACK and stop.
-- Do not blindly execute through COMMIT.

START TRANSACTION;

-- Step 1: Retrieve customer and product IDs

SET @vikram_id = (
    SELECT customer_id
    FROM customers
    WHERE email = 'vikram@example.com'
);

SET @pepsi_id = (
    SELECT product_id
    FROM products
    WHERE name = 'Pepsi'
);

SET @lays_id = (
    SELECT product_id
    FROM products
    WHERE name = 'Lays'
);


-- Step 2: Lock inventory records

SELECT product_id, name, price, stock
FROM products
WHERE product_id IN (@pepsi_id, @lays_id)
ORDER BY product_id
FOR UPDATE;

-- Verify that both products exist
-- and sufficient stock is available.


-- Step 3: Create pending order

INSERT INTO orders (customer_id, status)
VALUES (@vikram_id, 'PENDING');

SET @vikram_order_id = LAST_INSERT_ID();


-- Step 4: Insert order items
-- Preserve the current product prices

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
SELECT
    @vikram_order_id,
    product_id,
    3,
    price
FROM products
WHERE product_id = @pepsi_id;

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
SELECT
    @vikram_order_id,
    product_id,
    2,
    price
FROM products
WHERE product_id = @lays_id;


-- Step 5: Deduct Pepsi stock

UPDATE products
SET stock = stock - 3
WHERE product_id = @pepsi_id
    AND stock >= 3;

SELECT ROW_COUNT() AS pepsi_updated;

-- Expected: 1
-- Otherwise execute ROLLBACK and stop.


-- Step 6: Deduct Lays stock

UPDATE products
SET stock = stock - 2
WHERE product_id = @lays_id
    AND stock >= 2;

SELECT ROW_COUNT() AS lays_updated;

-- Expected: 1
-- Otherwise execute ROLLBACK and stop.


-- Step 7: Calculate payment amount

SELECT SUM(quantity * unit_price)
INTO @payment_amount
FROM order_items
WHERE order_id = @vikram_order_id;


-- Step 8: Record simulated successful payment

INSERT INTO payments (
    order_id,
    payment_method,
    amount,
    payment_status
)
VALUES (
    @vikram_order_id,
    'UPI',
    @payment_amount,
    'SUCCESS'
);


-- Step 9: Complete the order

UPDATE orders
SET status = 'COMPLETED'
WHERE order_id = @vikram_order_id;


-- Step 10: Commit the transaction
-- Only execute after all checks succeed.

COMMIT;


-- ==========================================
-- PART 4: Transaction Verification
-- ==========================================

SELECT *
FROM orders
WHERE order_id = @vikram_order_id;

SELECT *
FROM order_items
WHERE order_id = @vikram_order_id;

SELECT *
FROM payments
WHERE order_id = @vikram_order_id;

SELECT product_id, name, stock
FROM products
WHERE product_id IN (@pepsi_id, @lays_id);

SELECT SUM(amount) AS total_successful_revenue
FROM payments
WHERE payment_status = 'SUCCESS';
