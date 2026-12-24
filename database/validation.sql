USE orderflow;

-- T01: Duplicate category
-- Expected: Rejected due to UNIQUE constraint on category_name
INSERT INTO categories (category_name) 
VALUES ('Beverages');

-- Actual result:
-- Error code:


-- T02: Negative product price
-- Expected: Rejected due to CHECK constraint (price >= 0)
INSERT INTO products (name, price, stock, category_id) 
VALUES (
    'Invalid Negative Price Soda',
    -50.00,
    10,
    (SELECT category_id FROM categories WHERE category_name = 'Beverages')
);

-- Actual result:
-- Error code:


-- T03: Negative product stock
-- Expected: Rejected due to CHECK constraint (stock >= 0)
INSERT INTO products (name, price, stock, category_id) 
VALUES (
    'Invalid Negative Stock Juice',
    25.00,
    -10,
    (SELECT category_id FROM categories WHERE category_name = 'Beverages')
);

-- Actual result:
-- Error code:


-- T04: Nonexistent category ID
-- Expected: Rejected due to FOREIGN KEY constraint on category_id
INSERT INTO products (name, price, stock, category_id) 
VALUES ('Orphan Product', 30.00, 15, 99999);

-- Actual result:
-- Error code:


-- T05: Duplicate customer email
-- Expected: Rejected due to UNIQUE constraint on email
INSERT INTO customers (name, email) 
VALUES ('Duplicate User', 'rahul@example.com');

-- Actual result:
-- Error code:


-- T06: Customer with NULL name
-- Expected: Rejected due to NOT NULL constraint on name
INSERT INTO customers (name, email) 
VALUES (NULL, 'noname@example.com');

-- Actual result:
-- Error code:


-- T07: Delete referenced parent category
-- Expected: Rejected due to ON DELETE RESTRICT foreign key rule
DELETE FROM categories 
WHERE category_name = 'Beverages';

-- Actual result:
-- Error code:


-- T08: Order for nonexistent customer
-- Expected: Rejected due to FOREIGN KEY constraint on customer_id
INSERT INTO orders (customer_id, status) 
VALUES (99999, 'PENDING');

-- Actual result:
-- Error code:


-- T09: Order with invalid status 'DELIVERED'
-- Expected: Rejected in strict SQL mode due to ENUM constraint
INSERT INTO orders (customer_id, status) 
VALUES (
    (SELECT customer_id FROM customers WHERE email = 'rahul@example.com'),
    'DELIVERED'
);

-- Actual result:
-- Error code:


-- T10: Valid product without specifying stock
-- Expected: Accepted, stock defaults to 0
INSERT INTO products (name, price, category_id) 
VALUES (
    'Default Stock Water',
    20.00,
    (SELECT category_id FROM categories WHERE category_name = 'Beverages')
);

SELECT product_id, name, stock
FROM products
WHERE name = 'Default Stock Water';

DELETE FROM products
WHERE name = 'Default Stock Water';

-- Actual result:
-- Error code:
