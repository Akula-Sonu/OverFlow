# OrderFlow - Business Requirements

## 1. Project Overview

OrderFlow is a Java-based retail order and inventory management application developed using object-oriented programming principles, Java collections, custom exceptions, and interfaces.

The current application manages products, categories, customers, inventory, orders, and payment operations using in-memory data structures.

The objective of this assignment is to design a relational database using MySQL and prepare REST API specifications for future backend integration.

## 2. Project Objectives

- Introduce persistent storage for business data.
- Maintain data integrity using database constraints.
- Establish relationships between business entities.
- Preserve customer order and payment history.
- Prepare REST API contracts for future Spring Boot integration.
- Retain the existing Java business logic wherever possible.

## 3. Functional Requirements

### BR-01: Product Management

- The system shall support creating, retrieving, updating, and removing eligible products.
- Every product shall have a unique product identifier.
- Every product shall belong to an existing category.
- Product prices shall not be negative.
- Product names shall be mandatory.

### BR-02: Category Management

- The system shall maintain product categories.
- Every category shall have a unique identifier.
- Duplicate category names shall not be permitted.
- A category referenced by existing products shall not be deleted without resolving those references.

### BR-03: Inventory Management

- The system shall maintain available stock for every product.
- Authorized inventory operations shall support updating stock quantities.
- Stock quantities shall not be negative.
- Orders shall not be fulfilled when sufficient stock is unavailable.

### BR-04: Customer Management

- The system shall maintain customer information.
- Every customer shall have a unique customer identifier.
- Customer names and email addresses shall be mandatory.
- Customer email addresses shall be unique.
- The system shall maintain customer order history.

### BR-05: Order Management

- Every order shall belong to an existing customer.
- Every submitted order shall contain at least one order item.
- Every order item shall reference an existing product.
- Ordered quantities shall be greater than zero.
- Product availability shall be validated before order fulfillment.
- Product prices at the time of purchase shall be preserved.
- Order totals shall be calculated using order item quantities and recorded unit prices.
- The system shall maintain order creation dates and processing statuses.

### BR-06: Payment Management

- Every payment record shall reference an existing order.
- The system shall support multiple payment methods.
- Payment amounts shall be recorded.
- Payment dates and statuses shall be maintained.
- Empty orders shall not be eligible for payment.
- Multiple payment attempts may be recorded for an order.
- A successfully paid order shall not be charged again.
- Sensitive payment credentials shall not be stored.

### BR-07: Data Integrity

- Primary keys shall uniquely identify database records.
- Foreign keys shall maintain valid relationships between entities.
- Constraints shall prevent invalid prices, quantities, stock values, and duplicate identifiers.
- Historical order and payment records shall be protected against accidental deletion.

### BR-08: Data Persistence

- Business records shall be stored in a MySQL relational database.
- Stored records shall remain available after application restarts.
- Future application integration shall replace appropriate in-memory storage operations with database operations.

## 4. Identified Entities

### 4.1 Category

Purpose: Maintain unique product categories.

Attributes:

- category_id
- category_name

Business Rules:

- Category ID must be unique.
- Category name must be unique and mandatory.
- One category may contain multiple products.

Source: CategoryManager.java

### 4.2 Product

Purpose: Maintain product information and available inventory.

Attributes:

- product_id
- name
- price
- stock
- category_id

Business Rules:

- Product ID must be unique.
- Product name must be mandatory.
- Price must not be negative.
- Stock must not be negative.
- Category ID must reference an existing category.

Source: Product.java and InventoryManager.java

### 4.3 Customer

Purpose: Maintain customer information and support customer order history.

Attributes:

- customer_id
- name
- email

Business Rules:

- Customer ID must be unique.
- Customer name must be mandatory.
- Email must be unique and mandatory.
- One customer may place multiple orders.

Source: Customer.java

### 4.4 Orders

Purpose: Maintain customer order information.

Attributes:

- order_id
- customer_id
- order_date
- status

Business Rules:

- Order ID must be unique.
- Every order must reference an existing customer.
- Every submitted order must contain at least one order item.
- Order status must represent a valid stage of the order lifecycle.
- Order totals shall be calculated from associated order items.

Source: Order.java and OrderProcessor.java

### 4.5 Order Items

Purpose: Maintain individual product records associated with orders.

Attributes:

- order_item_id
- order_id
- product_id
- quantity
- unit_price

Business Rules:

- Order item ID must be unique.
- Order ID must reference an existing order.
- Product ID must reference an existing product.
- Quantity must be greater than zero.
- Unit price must not be negative.
- Unit price must preserve the product price at the time of purchase.

Source: OrderItem.java

### 4.6 Payment

Purpose: Maintain payment transaction history.

Attributes:

- payment_id
- order_id
- payment_method
- amount
- payment_status
- payment_date

Business Rules:

- Payment ID must be unique.
- Order ID must reference an existing order.
- Payment amount must not be negative.
- Payment method and status must be valid.
- Multiple payment attempts may exist for an order.
- Only one successful full payment is permitted per order.
- Sensitive payment credentials must not be stored.

Source: PaymentService.java and proposed payment persistence requirements.

## 5. Relationships Between Entities

| Parent Entity | Child Entity | Relationship |
|---|---|---|
| Category | Product | One-to-Many |
| Customer | Orders | One-to-Many |
| Orders | Order Items | One-to-Many |
| Product | Order Items | One-to-Many |
| Orders | Payment | One-to-Many |

Orders and Products have a many-to-many relationship resolved through the Order Items entity.

## 6. Non-Functional Requirements

### Data Integrity

The database shall enforce appropriate primary keys, foreign keys, unique constraints, mandatory fields, and value constraints.

### Security

Sensitive payment information and database credentials shall not be stored in source code or exposed through future API responses.

### Maintainability

Database scripts, requirements, database design, and API contracts shall be maintained separately from Java source files.

### Reliability

Future order fulfillment operations shall maintain consistency between order records, payment records, and inventory quantities.

### Extensibility

The database design shall support future extensions such as multiple retail stores, inventory locations, and additional payment methods.

## 7. Assumptions and Design Decisions

- MySQL is the selected relational database.
- The current version supports a single inventory location.
- Stock is maintained directly within the Product entity.
- A separate Inventory entity is not required at this stage.
- Categories are maintained separately to avoid repeated category information.
- Monetary values shall use fixed-point decimal data types.
- Order totals shall be derived from order items rather than stored redundantly.
- Historical product prices shall be preserved within order items.
- Multiple payment attempts are supported, but partial payments and refunds are outside the current scope.
- Email uniqueness is an additional proposed business rule.
- Order dates, order statuses, historical unit prices, and payment records are proposed extensions to the existing Java implementation.
- Manager, processor, and service classes represent application behavior and do not require corresponding database tables.
- Cross-table business rules and order fulfillment consistency shall be enforced through future application logic and database transactions where appropriate.

## 8. Assignment Scope

### In Scope

- Requirement analysis
- Entity identification
- Relational database design
- MySQL schema implementation
- Database constraints and validation
- REST API endpoint design
- JSON request and response contracts
- HTTP status codes
- Postman practice
- Technical documentation

### Out of Scope

- Spring Boot implementation
- Java-to-MySQL integration
- Frontend development
- Live payment gateway integration
- Multiple store inventory management
- Cloud deployment
- Automated API testing
- Microservices implementation

These components will be addressed during later stages of the OrderFlow project.