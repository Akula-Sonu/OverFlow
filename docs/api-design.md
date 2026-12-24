# OrderFlow — REST API Design

**Assignment ID:** OF-002  
**API Version:** v1  
**Status:** Design completed — Implementation pending

## 1. Overview

OrderFlow exposes RESTful APIs for managing products, categories, customers, orders, payments and inventory operations in a retail environment.

The API provides a communication layer between client applications, business services and the MySQL database.

## 2. Base URL

`http://localhost:8080/api/v1`

## 3. Design Principles

- Resource-oriented endpoint naming.
- Standard HTTP methods and status codes.
- JSON-based request and response bodies.
- Stateless client-server communication.
- Server-side business validation.
- API versioning.
- Consistent error responses.
- Transactional data integrity.
- Idempotency protection for payment requests.
- Preservation of historical transaction records.

## 4. Architecture

Client → REST Controller → Service Layer → Repository Layer → MySQL Database

The controller handles HTTP communication, the service layer implements business rules, and the repository layer manages database operations.

## 5. API Endpoints

### 5.1 Categories

| Method | Endpoint | Success Status |
|---|---|---|
| GET | /categories | 200 |
| GET | /categories/{id} | 200 |
| POST | /categories | 201 |
| PATCH | /categories/{id} | 200 |
| GET | /categories/{id}/products | 200 |

### 5.2 Products

| Method | Endpoint | Success Status |
|---|---|---|
| GET | /products | 200 |
| GET | /products/{id} | 200 |
| POST | /products | 201 |
| PUT | /products/{id} | 200 |
| PATCH | /products/{id} | 200 |

Supported product query parameters:

- categoryId
- minPrice
- maxPrice
- page
- size
- sort

Stock adjustments must use the inventory API rather than general product update operations.

### 5.3 Customers

| Method | Endpoint | Success Status |
|---|---|---|
| GET | /customers | 200 |
| GET | /customers/{id} | 200 |
| POST | /customers | 201 |
| PATCH | /customers/{id} | 200 |
| GET | /customers/{id}/orders | 200 |
| GET | /customers/{id}/summary | 200 |

Customer summaries include order counts, total spending, average completed order value and customer classification.

### 5.4 Orders

| Method | Endpoint | Success Status |
|---|---|---|
| GET | /orders | 200 |
| GET | /orders/{id} | 200 |
| POST | /orders | 201 |
| GET | /orders/{id}/items | 200 |
| POST | /orders/{id}/cancellation | 200 |

Supported order statuses:

- PENDING
- PROCESSING
- COMPLETED
- CANCELLED

Completed orders cannot be permanently deleted or directly cancelled.

### 5.5 Payments

| Method | Endpoint | Success Status |
|---|---|---|
| POST | /orders/{id}/payments | 201 |
| GET | /orders/{id}/payments | 200 |
| GET | /payments/{id} | 200 |

Supported payment methods:

- CASH
- UPI
- CREDIT_CARD
- PAYPAL
- REWARD_POINTS

Supported payment statuses:

- PENDING
- SUCCESS
- FAILED

Multiple payment attempts are permitted, but only one successful full payment is allowed per order.

Payment status must be determined by the server. Payment initiation requests should support an Idempotency-Key header to prevent duplicate processing.

### 5.6 Inventory

| Method | Endpoint | Success Status |
|---|---|---|
| GET | /inventory | 200 |
| GET | /inventory/{productId} | 200 |
| POST | /inventory/{productId}/adjustments | 200 |
| GET | /inventory/{productId}/history | 200 |

The inventory collection supports the lowStock query parameter.

Inventory changes are automatically recorded using the trg_inventory_audit MySQL trigger.

## 6. HTTP Status Codes

| Code | Description |
|---|---|
| 200 | Successful operation |
| 201 | Resource created |
| 204 | Successful operation without response content |
| 400 | Invalid request |
| 401 | Missing or invalid authentication |
| 403 | Insufficient permissions |
| 404 | Resource not found |
| 409 | Resource or business-state conflict |
| 422 | Semantically invalid request |
| 500 | Internal server error |
| 503 | Service unavailable |

Authentication and authorization codes are reserved for future security implementation.

## 7. Order Processing Workflow

1. Receive customer ID and requested products.
2. Validate customer and product existence.
3. Validate requested quantities and stock availability.
4. Retrieve product prices from the database.
5. Calculate the total order amount.
6. Store the order and historical unit prices.
7. Initiate a simulated payment attempt.
8. Verify payment outcome.
9. Revalidate and deduct inventory during successful order completion.
10. Automatically generate inventory audit records.
11. Update payment and order statuses.
12. Commit the successful completion transaction.

Database changes associated with successful completion must be atomic. Failed completion transactions must be rolled back.

## 8. Business Rules

- Product prices cannot be negative.
- Product stock cannot become negative.
- Order quantities must be positive.
- Customer email addresses must be unique.
- Category names must be unique.
- Submitted orders must contain at least one item.
- Order totals must be calculated on the server.
- Historical order item prices must be preserved.
- Duplicate successful payments must be prevented.
- Completed transaction records must be preserved.
- Inventory adjustments must generate audit records when stock changes.

## 9. Database Integration

The API interacts with the following MySQL tables:

- categories
- products
- customers
- orders
- order_items
- payments
- inventory_audit

Database constraints, transactions and application-level validation work together to maintain data integrity.

## 10. Current Scope and Limitations

This document defines the proposed API design. The endpoints have not yet been implemented.

The initial implementation will use simulated payment processing. Real payment gateway integration, persistent idempotency-key storage, authentication, authorization, inventory reservations, refunds and multi-store inventory management require additional implementation.

## 11. Future Enhancements

- Spring Boot REST implementation.
- Spring Data JPA integration.
- JWT authentication.
- Role-based access control.
- OpenAPI and Swagger documentation.
- Automated integration testing.
- Real payment gateway integration.
- API monitoring and logging.
- Multi-store inventory management.
- Product deactivation and return management.
