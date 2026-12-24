# OrderFlow - Database Design

## 1. Database Information

- Database Engine: MySQL 8.0.16 or later
- Database Name: orderflow
- Storage Engine: InnoDB
- Character Set: utf8mb4
- Database Model: Relational
- Number of Tables: 6
- Normalization Level: Third Normal Form (3NF)

## 2. Table Design

### 2.1 Categories

Purpose: Store and maintain unique product categories.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| category_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique category identifier |
| category_name | VARCHAR(100) | NOT NULL, UNIQUE | Category name |

### 2.2 Products

Purpose: Store product information and available inventory.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| product_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique product identifier |
| name | VARCHAR(150) | NOT NULL | Product name |
| price | DECIMAL(10,2) | NOT NULL, CHECK (price >= 0) | Current product price |
| stock | INT | NOT NULL, DEFAULT 0, CHECK (stock >= 0) | Available stock |
| category_id | INT | NOT NULL, FOREIGN KEY | Associated category |

### 2.3 Customers

Purpose: Store customer information.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| customer_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique customer identifier |
| name | VARCHAR(100) | NOT NULL | Customer name |
| email | VARCHAR(255) | NOT NULL, UNIQUE | Customer email address |

### 2.4 Orders

Purpose: Maintain customer order records and their processing status.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| order_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique order identifier |
| customer_id | INT | NOT NULL, FOREIGN KEY | Customer placing the order |
| order_date | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Order creation time |
| status | ENUM('PENDING','PROCESSING','COMPLETED','CANCELLED') | NOT NULL, DEFAULT 'PENDING' | Current order status |

### 2.5 Order Items

Purpose: Store individual products associated with an order and preserve historical pricing.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| order_item_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique order item identifier |
| order_id | INT | NOT NULL, FOREIGN KEY | Associated order |
| product_id | INT | NOT NULL, FOREIGN KEY | Purchased product |
| quantity | INT | NOT NULL, CHECK (quantity > 0) | Ordered quantity |
| unit_price | DECIMAL(10,2) | NOT NULL, CHECK (unit_price >= 0) | Product price at purchase time |

Multiple order item records may reference the same product within an order, consistent with the existing Java implementation.

### 2.6 Payments

Purpose: Maintain payment transaction and payment attempt history.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| payment_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique payment identifier |
| order_id | INT | NOT NULL, FOREIGN KEY | Associated order |
| payment_method | ENUM('CASH','UPI','CREDIT_CARD','PAYPAL','REWARD_POINTS') | NOT NULL | Selected payment method |
| amount | DECIMAL(10,2) | NOT NULL, CHECK (amount >= 0) | Payment amount |
| payment_status | ENUM('PENDING','SUCCESS','FAILED') | NOT NULL, DEFAULT 'PENDING' | Payment result |
| payment_date | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Payment attempt creation time |

## 3. Entity Relationships

| Parent Table | Child Table | Relationship |
|---|---|---|
| categories | products | One-to-Many |
| customers | orders | One-to-Many |
| orders | order_items | One-to-Many |
| products | order_items | One-to-Many |
| orders | payments | One-to-Many |

Orders and products have a many-to-many relationship resolved through the order_items table.

## 4. Foreign Key References

| Child Table | Foreign Key | Referenced Table | Referenced Column |
|---|---|---|---|
| products | category_id | categories | category_id |
| orders | customer_id | customers | customer_id |
| order_items | order_id | orders | order_id |
| order_items | product_id | products | product_id |
| payments | order_id | orders | order_id |

## 5. Referential Integrity and Deletion Rules

| Relationship | ON DELETE | ON UPDATE |
|---|---|---|
| Categories to Products | RESTRICT | RESTRICT |
| Customers to Orders | RESTRICT | RESTRICT |
| Orders to Order Items | RESTRICT | RESTRICT |
| Products to Order Items | RESTRICT | RESTRICT |
| Orders to Payments | RESTRICT | RESTRICT |

Primary key identifiers are treated as immutable.

Deletion restrictions protect historical business records and prevent accidental removal of referenced data.

Orders should be cancelled through status updates rather than permanently deleted.

Products referenced by historical orders shall not be permanently deleted. Product deactivation may be introduced in a future version.

## 6. Normalization

### First Normal Form (1NF)

- Every column contains atomic values.
- Repeating groups are removed.
- Multiple products within an order are stored as separate order item records.

### Second Normal Form (2NF)

- All tables satisfy 1NF.
- Every non-key attribute depends on the complete primary key.
- Product and customer information are maintained in their respective tables.

### Third Normal Form (3NF)

- All tables satisfy 2NF.
- Transitive dependencies are avoided.
- Category information is stored separately from products.
- Customer information is stored separately from orders.
- Order totals are derived from order items rather than stored redundantly.
- Historical unit prices represent purchase-time values rather than duplicated current product prices.

## 7. Calculated Values

### Order Item Subtotal

Subtotal = Quantity × Unit Price

### Order Total

Order Total = Sum of all associated Order Item Subtotals

Calculated values shall be derived using SQL queries or application logic.

## 8. Database Validation Requirements

The database shall reject:

- Duplicate category names.
- Duplicate customer email addresses.
- Duplicate primary key values.
- Negative product prices.
- Negative stock quantities.
- Zero or negative order item quantities.
- Negative order item unit prices.
- Negative payment amounts.
- Invalid foreign key references.
- Missing mandatory values.
- Invalid order and payment statuses when strict SQL mode is enabled.
- Deletion of parent records referenced by child records.

## 9. Application-Level Business Rules

The following rules require application-level validation and appropriate database transactions:

- Every submitted order must contain at least one order item.
- Ordered quantities must not exceed available inventory.
- Inventory must be deducted consistently during order fulfillment.
- Payment amounts must match the order total.
- Only one successful full payment is permitted per order.
- Invalid order status transitions must be prevented.
- Historical unit prices must not be changed after order completion.
- Empty orders must not be eligible for payment.

These rules are not fully enforced by the initial table-level constraints alone.

## 10. Indexing Strategy

- Primary keys shall provide unique record identification.
- Unique constraints shall be applied to category names and customer email addresses.
- Foreign key columns shall have supporting indexes.
- InnoDB shall create required foreign key indexes where suitable indexes do not already exist.
- Additional indexes shall be introduced after analyzing query performance in future assignments.

## 11. Security Requirements

- Database credentials shall not be committed to GitHub.
- Sensitive payment credentials shall not be stored.
- Future database integration shall use parameterized queries or an ORM.
- Database access shall follow the principle of least privilege.

## 12. Design Decisions and Assumptions

- The application currently supports a single inventory location.
- Inventory stock is maintained in the products table.
- Separate store and inventory tables may be introduced in future versions.
- Monetary values use DECIMAL instead of floating-point data types.
- Order items preserve historical purchase prices.
- Multiple payment attempts are supported.
- Partial payments and refunds are outside the current scope.
- Order totals are calculated dynamically.
- Manager, processor, and service classes do not require separate database tables.
- Strict SQL mode shall be enabled.
- Database transactions and concurrency control shall be addressed during backend integration.

## 13. Future Enhancements

- Multiple retail store management.
- Store-specific inventory tracking.
- Inventory transaction history.
- Product deactivation.
- Payment refunds.
- Audit logging.
- Transaction management.
- Query performance optimization.
- Spring Boot and Spring Data JPA integration.

## 10. Inventory Audit System

OrderFlow implements an automated inventory audit mechanism to maintain a history of product stock modifications.

### 10.1 Inventory Audit Table

**Table name:** `inventory_audit`

| Column | Data Type | Constraints |
|---|---|---|
| audit_id | INT | Primary Key, Auto Increment |
| product_id | INT | Foreign Key, NOT NULL |
| old_stock | INT | NOT NULL |
| new_stock | INT | NOT NULL |
| stock_change | INT | NOT NULL |
| change_type | ENUM('SALE', 'RESTOCK') | NOT NULL |
| changed_at | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP |

### 10.2 Relationship

- One product can have multiple inventory audit records.
- Each inventory audit record belongs to exactly one product.
- Referential integrity is maintained using ON DELETE RESTRICT and ON UPDATE RESTRICT.

### 10.3 Automated Trigger

**Trigger name:** `trg_inventory_audit`

**Trigger event:** AFTER UPDATE ON products

The trigger automatically creates an audit record whenever the stock quantity changes.

Business rules:

- A decrease in stock is classified as SALE.
- An increase in stock is classified as RESTOCK.
- Updates that do not modify stock do not generate audit records.
- Stock change is calculated as new_stock minus old_stock.
- Audit records participate in the same database transaction as the inventory update.

The current classification is a simplified educational implementation. Future versions may support returns, damaged products, inventory corrections and other adjustment reasons.

## 11. Transaction Management

OrderFlow demonstrates ACID-compliant database operations using MySQL InnoDB transactions.

### 11.1 ACID Properties

| Property | Application in OrderFlow |
|---|---|
| Atomicity | Order creation, inventory deduction and simulated payment recording succeed or fail together when transaction checks are followed. |
| Consistency | Database constraints and business validation maintain valid data. |
| Isolation | SELECT FOR UPDATE locks relevant inventory records during purchase processing. |
| Durability | Successfully committed changes persist in the database. |

### 11.2 Purchase Transaction Workflow

1. Begin a database transaction.
2. Retrieve customer and product identifiers.
3. Lock the relevant inventory records.
4. Verify product availability.
5. Create a pending order.
6. Insert order items with historical unit prices.
7. Deduct inventory quantities.
8. Verify affected row counts.
9. Calculate the total payment amount.
10. Record a simulated successful payment.
11. Mark the order as completed.
12. Commit the transaction.

If any operation fails, the transaction must be rolled back.

The current SQL demonstration requires manual verification before committing. Automated transaction management will be implemented during future backend integration.

## 12. Business Analytics

OrderFlow includes seven business-oriented SQL queries.

| Query | SQL Concepts | Purpose |
|---|---|---|
| Category Inventory Report | Aggregation, GROUP BY, LEFT JOIN | Calculate category inventory value |
| High-Value Categories | HAVING | Identify valuable inventory categories |
| Above-Average Products | Correlated Subqueries | Compare product prices |
| Stock Classification | CASE | Identify inventory availability levels |
| Category Contribution | CTE, CROSS JOIN | Calculate inventory contribution percentages |
| Top Products | DENSE_RANK, Window Functions | Identify top-priced products within categories |
| Customer Purchase Analysis | Multiple CTEs, Conditional Aggregation | Analyze spending and customer classifications |

These queries provide a foundation for future retail reporting and analytics services.

## 13. Database Script Organization

| File | Purpose |
|---|---|
| schema.sql | Database and seven table definitions |
| seed.sql | Initial categories, products and customers |
| validation.sql | Database constraint validation |
| transaction_seed.sql | Sample orders, order items and payments |
| business_queries.sql | Retail business analytics |
| transactions.sql | Transaction management and ACID demonstrations |
| triggers.sql | Automated inventory audit trigger |
| trigger_tests.sql | Trigger behavior and rollback verification |

## 14. Database Setup and Execution

### Prerequisites

- MySQL 8.0.16 or later
- MySQL Workbench or a compatible MySQL client
- InnoDB storage engine
- Strict SQL mode
- Permission to create tables and triggers

### Recommended Execution Order

For a fresh development database:

1. Execute schema.sql.
2. Execute seed.sql.
3. Execute transaction_seed.sql.
4. Execute triggers.sql.
5. Execute business_queries.sql.
6. Execute validation.sql tests individually.
7. Execute trigger_tests.sql.
8. Execute transactions.sql with manual verification.

### Execution Precautions

- Seed scripts should not be repeatedly executed against an already populated database.
- Constraint validation scripts contain intentionally invalid operations.
- Transaction demonstrations must be executed with appropriate verification before committing.
- Historical transaction seed data does not deduct inventory quantities.
- The purchase transaction uses simulated payments rather than an external payment gateway.
- Testing should be performed in an isolated development database.

## 15. Current Implementation Scope

### Implemented

- Relational database schema containing seven tables.
- Primary keys, foreign keys and database constraints.
- Sample retail inventory and transaction data.
- Advanced SQL business analytics.
- Transaction management demonstrations.
- Automated inventory audit trigger.
- Database validation and trigger testing scripts.
- REST API design and JSON contracts.
- REST API practice using Postman and DummyJSON.

### Planned for Future Development

- Spring Boot REST controllers.
- Service and repository layers.
- Java and MySQL integration.
- Automated transaction management.
- Payment gateway integration.
- Authentication and authorization.
- Persistent API idempotency.
- Multi-store inventory management.
- Automated integration testing.

The current assignment establishes the database and API design foundation for OrderFlow. The REST endpoints described in the API documentation have not yet been implemented as a working OrderFlow backend.