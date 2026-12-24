USE orderflow;

-- ==================== Categories ====================

INSERT INTO categories (category_name)
VALUES
    ('Beverages'),
    ('Snacks'),
    ('Dairy'),
    ('Personal Care'),
    ('Grocery');


-- ==================== Products ======================

INSERT INTO products (name, price, stock, category_id)
VALUES
    ('Pepsi', 40.00, 100,
        (SELECT category_id FROM categories WHERE category_name = 'Beverages')),
    ('Coca-Cola', 45.00, 80,
        (SELECT category_id FROM categories WHERE category_name = 'Beverages')),
    ('Water Bottle', 20.00, 150,
        (SELECT category_id FROM categories WHERE category_name = 'Beverages')),
    ('Lays', 20.00, 120,
        (SELECT category_id FROM categories WHERE category_name = 'Snacks')),
    ('Doritos', 50.00, 60,
        (SELECT category_id FROM categories WHERE category_name = 'Snacks')),
    ('Milk', 30.00, 40,
        (SELECT category_id FROM categories WHERE category_name = 'Dairy')),
    ('Butter', 60.00, 25,
        (SELECT category_id FROM categories WHERE category_name = 'Dairy')),
    ('Shampoo', 150.00, 30,
        (SELECT category_id FROM categories WHERE category_name = 'Personal Care')),
    ('Toothpaste', 80.00, 50,
        (SELECT category_id FROM categories WHERE category_name = 'Personal Care')),
    ('Rice 1kg', 70.00, 100,
        (SELECT category_id FROM categories WHERE category_name = 'Grocery'));


-- ==================== Customers =====================

INSERT INTO customers (name, email)
VALUES
    ('Rahul Sharma', 'rahul@example.com'),
    ('Priya Reddy', 'priya@example.com'),
    ('Arjun Kumar', 'arjun@example.com'),
    ('Sneha Patel', 'sneha@example.com'),
    ('Vikram Singh', 'vikram@example.com');
    
    
    
SELECT COUNT(*) FROM categories;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM customers;