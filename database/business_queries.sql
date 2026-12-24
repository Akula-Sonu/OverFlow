
USE orderflow;

-- ==========================================
-- OrderFlow: Business Analytics Queries
-- ==========================================


-- CHALLENGE 1: Category Inventory Report
-- Concepts: LEFT JOIN, GROUP BY, Aggregation

SELECT
    c.category_id,
    c.category_name,
    COUNT(p.product_id) AS product_count,
    COALESCE(SUM(p.stock), 0) AS total_stock,
    ROUND(AVG(p.price), 2) AS average_price,
    COALESCE(SUM(p.price * p.stock), 0) AS inventory_value
FROM categories c
LEFT JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY inventory_value DESC;


-- CHALLENGE 2: High-Value Categories
-- Concepts: GROUP BY, HAVING

SELECT
    c.category_id,
    c.category_name,
    COUNT(p.product_id) AS product_count,
    SUM(p.price * p.stock) AS inventory_value
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
HAVING inventory_value > 5000
    AND product_count >= 2
ORDER BY inventory_value DESC;


-- CHALLENGE 3: Products Above Category Average
-- Concepts: Correlated Subqueries

SELECT
    p.product_id,
    p.name,
    c.category_name,
    p.price,
    ROUND((
        SELECT AVG(p2.price)
        FROM products p2
        WHERE p2.category_id = p.category_id
    ), 2) AS category_avg_price,
    ROUND(p.price - (
        SELECT AVG(p2.price)
        FROM products p2
        WHERE p2.category_id = p.category_id
    ), 2) AS price_difference
FROM products p
JOIN categories c
    ON p.category_id = c.category_id
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category_id = p.category_id
)
ORDER BY price_difference DESC;


-- CHALLENGE 4: Inventory Stock Classification
-- Concepts: CASE Expressions

SELECT
    product_id,
    name,
    stock,
    CASE
        WHEN stock = 0 THEN 'OUT OF STOCK'
        WHEN stock <= 30 THEN 'CRITICAL'
        WHEN stock <= 60 THEN 'LOW STOCK'
        WHEN stock <= 100 THEN 'HEALTHY'
        ELSE 'OVERSTOCKED'
    END AS stock_status
FROM products
ORDER BY stock ASC;


-- CHALLENGE 5: Category Inventory Contribution
-- Concepts: Multiple CTEs, CROSS JOIN

WITH category_inventory AS (
    SELECT
        c.category_id,
        c.category_name,
        COALESCE(SUM(p.price * p.stock), 0)
            AS inventory_value
    FROM categories c
    LEFT JOIN products p
        ON c.category_id = p.category_id
    GROUP BY c.category_id, c.category_name
),
total_inventory AS (
    SELECT SUM(inventory_value) AS total_value
    FROM category_inventory
)
SELECT
    ci.category_id,
    ci.category_name,
    ci.inventory_value,
    ROUND(
        ci.inventory_value * 100.0 /
        NULLIF(ti.total_value, 0), 2
    ) AS contribution_percentage,
    CASE
        WHEN ti.total_value IS NULL
            OR ti.total_value = 0
            THEN 'NO INVENTORY'
        WHEN ci.inventory_value * 100.0 /
            ti.total_value >= 25 THEN 'HIGH'
        WHEN ci.inventory_value * 100.0 /
            ti.total_value >= 15 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS contribution_level
FROM category_inventory ci
CROSS JOIN total_inventory ti
ORDER BY contribution_percentage DESC;


-- CHALLENGE 6: Top Two Product Price Ranks
-- Concepts: CTE, DENSE_RANK, PARTITION BY

WITH ranked_products AS (
    SELECT
        p.product_id,
        p.name,
        c.category_name,
        p.price,
        DENSE_RANK() OVER (
            PARTITION BY p.category_id
            ORDER BY p.price DESC
        ) AS price_rank
    FROM products p
    JOIN categories c
        ON p.category_id = c.category_id
)
SELECT
    product_id,
    name,
    category_name,
    price,
    price_rank
FROM ranked_products
WHERE price_rank <= 2
ORDER BY category_name, price_rank, product_id;


-- CHALLENGE 7: Customer Purchase Analysis
-- Concepts: Multiple CTEs, Conditional Aggregation,
-- LEFT JOIN, COALESCE

WITH order_totals AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.status,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0)
            AS order_total
    FROM orders o
    LEFT JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY o.order_id, o.customer_id, o.status
),
successful_payments AS (
    SELECT
        o.customer_id,
        SUM(p.amount) AS total_spent
    FROM orders o
    JOIN payments p
        ON o.order_id = p.order_id
    WHERE p.payment_status = 'SUCCESS'
    GROUP BY o.customer_id
)
SELECT
    c.customer_id,
    c.name,
    COUNT(ot.order_id) AS total_orders,

    SUM(CASE
        WHEN ot.status = 'COMPLETED' THEN 1
        ELSE 0
    END) AS completed_orders,

    SUM(CASE
        WHEN ot.status = 'PENDING' THEN 1
        ELSE 0
    END) AS pending_orders,

    SUM(CASE
        WHEN ot.status = 'PROCESSING' THEN 1
        ELSE 0
    END) AS processing_orders,

    SUM(CASE
        WHEN ot.status = 'CANCELLED' THEN 1
        ELSE 0
    END) AS cancelled_orders,

    COALESCE(sp.total_spent, 0) AS total_spent,

    COALESCE(ROUND(AVG(
        CASE
            WHEN ot.status = 'COMPLETED'
            THEN ot.order_total
        END
    ), 2), 0) AS average_completed_order_value,

    CASE
        WHEN COALESCE(sp.total_spent, 0) >= 500
            THEN 'PREMIUM'
        WHEN COALESCE(sp.total_spent, 0) >= 250
            THEN 'REGULAR'
        WHEN COALESCE(sp.total_spent, 0) > 0
            THEN 'BASIC'
        ELSE 'INACTIVE'
    END AS customer_classification

FROM customers c
LEFT JOIN order_totals ot
    ON c.customer_id = ot.customer_id
LEFT JOIN successful_payments sp
    ON c.customer_id = sp.customer_id
GROUP BY c.customer_id, c.name, sp.total_spent
ORDER BY total_spent DESC;
