
USE orderflow;

-- ==========================================
-- OrderFlow: Inventory Audit Trigger Tests
-- ==========================================

-- Prerequisites:
-- schema.sql
-- seed.sql
-- triggers.sql
--
-- Execute in a development database.
-- Requires Pepsi stock to be at least 5.

START TRANSACTION;

-- Retrieve product ID
SET @pepsi_id = (
    SELECT product_id
    FROM products
    WHERE name = 'Pepsi'
);

-- Record initial product state
SELECT stock, price
INTO @original_stock, @original_price
FROM products
WHERE product_id = @pepsi_id
FOR UPDATE;

-- Record the latest existing audit ID
SET @initial_audit_id = (
    SELECT COALESCE(MAX(audit_id), 0)
    FROM inventory_audit
);

-- ==========================================
-- TEST 1: Stock Decrease
-- Expected: SALE, stock_change = -5
-- ==========================================

UPDATE products
SET stock = stock - 5
WHERE product_id = @pepsi_id
    AND stock >= 5;

SELECT *
FROM inventory_audit
WHERE product_id = @pepsi_id
    AND audit_id > @initial_audit_id;


-- ==========================================
-- TEST 2: Stock Increase
-- Expected: RESTOCK, stock_change = 20
-- ==========================================

UPDATE products
SET stock = stock + 20
WHERE product_id = @pepsi_id;

SELECT *
FROM inventory_audit
WHERE product_id = @pepsi_id
    AND audit_id > @initial_audit_id;


-- ==========================================
-- TEST 3: Price Modification
-- Expected: No additional audit record
-- ==========================================

UPDATE products
SET price = price + 5
WHERE product_id = @pepsi_id;

SELECT COUNT(*) AS new_audit_records
FROM inventory_audit
WHERE product_id = @pepsi_id
    AND audit_id > @initial_audit_id;

-- Expected count: 2


-- ==========================================
-- TEST 4: Unchanged Stock
-- Expected: No additional audit record
-- ==========================================

UPDATE products
SET stock = stock
WHERE product_id = @pepsi_id;

SELECT COUNT(*) AS new_audit_records
FROM inventory_audit
WHERE product_id = @pepsi_id
    AND audit_id > @initial_audit_id;

-- Expected count: 2


-- ==========================================
-- Inspect All New Audit Records
-- ==========================================

SELECT
    audit_id,
    product_id,
    old_stock,
    new_stock,
    stock_change,
    change_type,
    changed_at
FROM inventory_audit
WHERE product_id = @pepsi_id
    AND audit_id > @initial_audit_id
ORDER BY audit_id;


-- ==========================================
-- TEST 5: Transaction Rollback
-- ==========================================

ROLLBACK;


-- Verify product state restoration

SELECT
    product_id,
    name,
    stock,
    price,
    CASE
        WHEN stock = @original_stock
            AND price = @original_price
        THEN 'PASS'
        ELSE 'FAIL'
    END AS rollback_test
FROM products
WHERE product_id = @pepsi_id;


-- Verify audit record rollback

SELECT
    COUNT(*) AS remaining_test_records,
    CASE
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END AS audit_rollback_test
FROM inventory_audit
WHERE product_id = @pepsi_id
    AND audit_id > @initial_audit_id;
