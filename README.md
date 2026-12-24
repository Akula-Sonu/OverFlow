# OrderFlow — Retail Order & Inventory Management System

OrderFlow is an incremental retail order and inventory management project designed to explore enterprise software engineering concepts through practical implementation.

The project evolves through multiple development phases, starting with core Java and object-oriented programming, progressing through relational database design, REST API architecture, backend development, cloud technologies and software engineering practices.

## Project Objectives

- Strengthen core Java and object-oriented programming skills.
- Understand real-world retail business operations.
- Design normalized relational databases.
- Implement advanced SQL queries for business analytics.
- Understand REST API architecture and HTTP communication.
- Develop a scalable backend through incremental improvements.
- Apply industry-standard software engineering practices.

## Technology Stack

| Technology | Purpose | Status |
|---|---|---|
| Java | Core business logic | Implemented |
| MySQL | Relational database | Implemented |
| SQL | Business analytics and transactions | Implemented |
| Postman | REST API practice | Completed |
| DummyJSON | External API practice | Completed |
| Git and GitHub | Version control | In use |
| Spring Boot | REST API development | Planned |
| Maven | Dependency management | Planned |
| Cloud Services | Deployment and scalability | Planned |

## Development Roadmap

### Assignment 1 — Core Java and OOP

**Status: Completed**

Implemented a Java-based order management system using object-oriented programming principles.

#### Features

- Product management
- Product category management
- Customer management
- Inventory management
- Order creation
- Order item management
- Order processing queue
- Payment processing
- Custom exception handling

#### Java Concepts Applied

- Classes and objects
- Encapsulation
- Abstraction
- Interfaces
- Polymorphism
- Composition
- Java Collections Framework
- HashMap
- HashSet
- ArrayList
- Queue
- Exception handling
- Separation of responsibilities

#### Supported Payment Methods

- Cash
- UPI
- Credit Card
- PayPal
- Reward Points

These payment implementations demonstrate Java interfaces and polymorphism. They do not process real financial transactions.

#### Custom Exceptions

- ProductNotFoundException
- InvalidQuantityException
- InsufficientStockException
- EmptyOrderException

---

### Assignment 2 — REST API and Database Design

**Status: Implementation and design completed; final assessment pending**

Extended the project with a relational database, advanced SQL operations, REST API specifications and practical HTTP request testing.

#### Relational Database Design

The MySQL database consists of seven tables:

| Table | Responsibility |
|---|---|
| categories | Product category information |
| products | Product details, pricing and inventory |
| customers | Customer information |
| orders | Order information and lifecycle |
| order_items | Products and quantities within orders |
| payments | Payment records and payment attempts |
| inventory_audit | History of inventory modifications |

#### Database Relationships

- Categories → Products: One-to-Many
- Customers → Orders: One-to-Many
- Orders → Order Items: One-to-Many
- Products → Order Items: One-to-Many
- Orders → Payments: One-to-Many
- Products → Inventory Audit: One-to-Many

#### Database Concepts Applied

- Primary and foreign keys
- Referential integrity
- NOT NULL and UNIQUE constraints
- CHECK and DEFAULT constraints
- ENUM data types
- Third Normal Form (3NF) design
- Historical price preservation
- Referential restrictions
- Financial precision using DECIMAL

#### Business Analytics

Implemented seven SQL-based business analytics scenarios:

1. Category-wise inventory valuation
2. High-value inventory category identification
3. Products priced above their category average
4. Inventory stock classification
5. Category inventory contribution analysis
6. Top-priced products within each category
7. Customer purchase and spending analysis

SQL concepts include aggregation, HAVING, correlated subqueries, CASE expressions, Common Table Expressions, window functions and conditional aggregation.

#### Transaction Management

Implemented educational SQL demonstrations covering:

- ACID properties
- START TRANSACTION
- COMMIT and ROLLBACK
- SAVEPOINT
- Row-level locking using SELECT FOR UPDATE
- Inventory deduction
- Dynamic order total calculation
- Simulated payment recording
- Order completion

The purchase transaction demonstrates how multiple database operations can be performed atomically when validation and rollback checks are followed.

#### Automated Inventory Auditing

A MySQL AFTER UPDATE trigger automatically records product stock modifications.

Each audit record contains:

- Product identifier
- Previous stock quantity
- Updated stock quantity
- Stock difference
- Change classification
- Modification timestamp

The current implementation classifies stock decreases as sales and increases as restocks.

Trigger tests cover stock deductions, restocking, unrelated product updates, unchanged stock values and transaction rollback.

#### REST API Architecture

Designed a resource-oriented REST API using versioned endpoints.

**Base path:** `/api/v1`

| Resource | Planned Base Endpoint |
|---|---|
| Categories | /api/v1/categories |
| Products | /api/v1/products |
| Customers | /api/v1/customers |
| Orders | /api/v1/orders |
| Payments | /api/v1/payments |
| Inventory | /api/v1/inventory |

Payment creation is designed as a nested resource under orders.

The API documentation covers:

- HTTP methods
- Resource-oriented endpoint naming
- Path and query parameters
- Request and response contracts
- JSON data structures
- HTTP status codes
- Input validation
- Pagination and sorting
- Error response formats
- Payment idempotency
- Order lifecycle management

These endpoints are currently design specifications and have not yet been implemented using Spring Boot.

#### Postman REST API Practice

Practiced REST API communication using the public DummyJSON API.

The exported Postman collection covers:

- GET requests
- POST requests
- PUT requests
- PATCH requests
- DELETE requests
- Query parameters
- Pagination
- Sorting
- Searching
- Category filtering
- Field selection
- Error handling
- Environment variables
- JSON request and response analysis

DummyJSON simulates write operations without permanently modifying its dataset. This collection demonstrates REST API fundamentals rather than testing an implemented OrderFlow backend.

---

## Project Structure

    OrderFlow/
    ├── src/
    │   └── Java source files
    │
    ├── database/
    │   ├── schema.sql
    │   ├── seed.sql
    │   ├── validation.sql
    │   ├── transaction_seed.sql
    │   ├── business_queries.sql
    │   ├── transactions.sql
    │   ├── triggers.sql
    │   └── trigger_tests.sql
    │
    ├── docs/
    │   ├── requirements.md
    │   ├── database-design.md
    │   ├── api-design.md
    │   └── api-contract.md
    │
    ├── postman/
    │   ├── OrderFlow.postman_collection.json
    │   └── OrderFlow.postman_environment.json
    │
    ├── .gitignore
    └── README.md

## Getting Started

### Prerequisites

- Java Development Kit
- IntelliJ IDEA or another Java-compatible IDE
- MySQL 8.0.16 or later
- MySQL Workbench or a compatible database client
- Postman
- Git

### Running the Java Application

1. Clone or download the repository.
2. Open the project in IntelliJ IDEA.
3. Configure the Java Development Kit.
4. Locate and run Main.java.

The existing Java application operates independently of the MySQL database. Database integration is planned for a future development phase.

### Database Setup

Execute the following scripts against a fresh development database:

1. database/schema.sql
2. database/seed.sql
3. database/transaction_seed.sql
4. database/triggers.sql
5. database/business_queries.sql

Additional testing scripts:

- database/validation.sql
- database/trigger_tests.sql
- database/transactions.sql

Constraint validation tests should be executed individually because some intentionally produce database errors.

Transaction demonstrations require manual verification before committing. Seed and purchase scripts should not be repeatedly executed without understanding their effects.

### Postman Setup

1. Open Postman.
2. Import OrderFlow.postman_collection.json.
3. Import OrderFlow.postman_environment.json.
4. Select the OrderFlow Development environment.
5. Verify that baseUrl is set to https://dummyjson.com.
6. Execute the saved requests.

## Technical Documentation

- [Business Requirements](docs/requirements.md)
- [Database Design](docs/database-design.md)
- [REST API Design](docs/api-design.md)
- [API Contracts](docs/api-contract.md)

## Current Architecture

The project currently contains three independent components:

- Java-based business logic and order management.
- MySQL database schema, analytics and transaction demonstrations.
- REST API design documentation and external API practice.

Future development will integrate these components into a unified backend application.

## Future Development

- [ ] Spring Boot project initialization
- [ ] Maven dependency management
- [ ] REST controllers
- [ ] Service layer implementation
- [ ] Repository layer implementation
- [ ] Java and MySQL integration
- [ ] Data Transfer Objects
- [ ] Request validation
- [ ] Global exception handling
- [ ] Automated transaction management
- [ ] Authentication and authorization
- [ ] Automated API integration testing
- [ ] Logging and monitoring
- [ ] Containerization
- [ ] Cloud deployment
- [ ] Microservices exploration

## Development Philosophy

OrderFlow follows an incremental learning approach. Instead of creating disconnected projects for every technology, new concepts are progressively incorporated into the same retail management system.

Each development phase focuses on understanding the underlying concepts, implementing practical business scenarios, validating functionality and documenting technical decisions.

## Author

**Akula Sonu**

B.Tech — Computer Science and Engineering (Cloud Computing)

SRM Institute of Science and Technology

Interests: Java, Python, SQL, Backend Engineering, Cloud Computing and Software Engineering.

## Project Status

Active development — learning-oriented retail management system.

Core Java implementation, relational database design, SQL analytics, transaction demonstrations, REST API specifications and Postman practice are available in the current development phase.

Backend integration is planned for subsequent assignments.