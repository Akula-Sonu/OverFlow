# 🚀 OrderFlow — 56 Days of Software Engineering

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)
![Status](https://img.shields.io/badge/Status-Under_Development-blue?style=for-the-badge)
![Journey](https://img.shields.io/badge/Journey-56_Days-success?style=for-the-badge)

## 📖 About the Project

OrderFlow is an evolving Java-based Order Management System developed as part of my **56-day software engineering preparation journey**.

The objective of this project is not simply to build an application, but to strengthen my software engineering fundamentals through practical implementation, continuous learning and incremental development.

Instead of building multiple disconnected projects, I will apply newly acquired technical knowledge to a single evolving application.

Starting with core Java, the project will gradually evolve as I learn databases, backend development, testing, DevOps and cloud technologies.

Every major improvement will be documented through Git commits, version updates and learning logs.

---

## 🎯 Project Objectives

- Strengthen programming fundamentals.
- Master object-oriented programming.
- Understand and apply SOLID principles.
- Write clean, reusable and maintainable code.
- Improve independent problem-solving skills.
- Learn professional software development practices.
- Understand application architecture and design decisions.
- Apply newly acquired technical skills to an existing project.
- Track my progress throughout the 56-day journey.

---

## 🧠 Development Philosophy

> Learn → Understand → Implement → Test → Refactor → Document

The project follows an incremental development approach:

1. Learn a concept from its fundamentals.
2. Understand its practical applications.
3. Implement it in OrderFlow wherever appropriate.
4. Test the implementation and handle edge cases.
5. Refactor the code when necessary.
6. Document the changes and commit them to GitHub.

The focus is on understanding how software is built rather than simply completing a feature-rich application.

New technologies will be introduced only after learning their fundamentals.

---

## 📌 Current Version — v1.0

**Core Java Console-Based Order Management System**

The initial version focuses on:

- Object-Oriented Programming
- Java Collections Framework
- Custom Exception Handling
- SOLID Principles
- Dependency Injection
- Modular Application Architecture

---

## ✨ Current Features

### Product Management

- Create and manage products.
- Search products using unique product IDs.
- Update product stock.
- Remove products.
- Prevent duplicate product IDs.
- Display available inventory.

### Category Management

- Add and remove categories.
- Prevent duplicate categories.
- Search available categories.
- Display unique product categories.

### Customer Management

- Represent customers using Java objects.
- Store customer IDs, names and email addresses.
- Associate customers with orders.

### Order Management

- Create customer orders.
- Add and remove order items.
- Calculate item subtotals.
- Calculate total order amounts.
- Validate product quantities.
- Validate cumulative quantities against available stock.

### Order Queue Management

- Place orders into a pending queue.
- View the next pending order.
- Process orders using FIFO.
- Remove successfully processed orders.
- Retain empty orders when payment validation fails.
- Monitor pending order counts.

### Payment Management

The application supports five simulated payment methods:

- UPI
- Credit Card
- Cash
- PayPal
- Reward Points

Additional functionality includes:

- Simulated credit card refunds.
- Reward points balance checking.
- Insufficient reward points validation.
- Runtime polymorphism through payment interfaces.

### Exception Handling

Custom exceptions handle invalid business operations:

- `InvalidQuantityException`
- `InsufficientStockException`
- `ProductNotFoundException`
- `EmptyOrderException`

---

## 🛠️ Technical Concepts Implemented

| Concept | Practical Implementation |
|---|---|
| Classes and Objects | Product, Customer and Order |
| Encapsulation | Private fields, getters and setters |
| Abstraction | Payment and service interfaces |
| Polymorphism | Multiple payment implementations |
| Composition | Orders containing order items |
| ArrayList | Managing order items |
| HashSet | Maintaining unique categories |
| HashMap | Managing product inventory |
| Queue | Managing pending orders |
| ArrayDeque | FIFO order processing |
| Exception Handling | Custom business exceptions |
| Dependency Injection | Constructor-based service injection |

---

## 🏗️ SOLID Principles

### S — Single Responsibility Principle

Each class has a specific responsibility.

- `Order` — Order-related business logic.
- `OrderPrinter` — Order presentation.
- `PaymentService` — Payment processing.
- `InventoryManager` — Inventory management.
- `OrderProcessor` — Pending order processing.

### O — Open/Closed Principle

New payment methods can be introduced by implementing the `Payment` interface without modifying the existing payment processing logic.

### L — Liskov Substitution Principle

Payment implementations are designed to be interchangeable through the common `Payment` interface while respecting its expected behaviour.

### I — Interface Segregation Principle

Payment functionality is divided into focused interfaces:

- `Payment`
- `Refundable`
- `BalanceCheckable`

Classes implement only the functionality they require.

### D — Dependency Inversion Principle

`OrderProcessor` depends on abstractions instead of directly creating concrete implementations.

- `OrderDisplay`
- `PaymentProcessor`

Constructor dependency injection is used to provide the required implementations.

---

## 📐 Application Architecture

```mermaid
classDiagram
    OrderProcessor --> OrderDisplay
    OrderProcessor --> PaymentProcessor
    OrderProcessor --> Order

    OrderDisplay <|.. OrderPrinter
    PaymentProcessor <|.. PaymentService

    PaymentService --> Payment

    Payment <|.. UPIPayment
    Payment <|.. CreditCardPayment
    Payment <|.. CashPayment
    Payment <|.. PayPalPayment
    Payment <|.. RewardPointsPayment

    Refundable <|.. CreditCardPayment
    BalanceCheckable <|.. RewardPointsPayment

    Order *-- OrderItem
    Order --> Customer
    OrderItem --> Product

    InventoryManager --> Product
```

The architecture focuses on separation of concerns, loose coupling, maintainability and extensibility.

---

## 📂 Project Components

The following represents the logical organization of the Java classes.

```text
OrderFlow/
│
├── Domain Models
│   ├── Product.java
│   ├── Customer.java
│   ├── Order.java
│   └── OrderItem.java
│
├── Interfaces
│   ├── Payment.java
│   ├── Refundable.java
│   ├── BalanceCheckable.java
│   ├── OrderDisplay.java
│   └── PaymentProcessor.java
│
├── Payment Implementations
│   ├── UPIPayment.java
│   ├── CreditCardPayment.java
│   ├── CashPayment.java
│   ├── PayPalPayment.java
│   └── RewardPointsPayment.java
│
├── Managers and Services
│   ├── InventoryManager.java
│   ├── CategoryManager.java
│   ├── OrderProcessor.java
│   ├── OrderPrinter.java
│   └── PaymentService.java
│
├── Custom Exceptions
│   ├── InvalidQuantityException.java
│   ├── InsufficientStockException.java
│   ├── ProductNotFoundException.java
│   └── EmptyOrderException.java
│
└── Main.java
```

---

## 🗺️ Development Roadmap

The project will evolve throughout my 56-day preparation journey.

| Milestone | Learning Component | Implementation | Status |
|---|---|---|---|
| 01 | Java OOP | Core domain models | ✅ Implemented |
| 02 | Java Collections | Inventory, categories and queues | ✅ Implemented |
| 03 | Exception Handling | Business validation | ✅ Implemented |
| 04 | SOLID Principles | Modular architecture | ✅ Implemented |
| 05 | Git and GitHub | Version control | 🟡 In Progress |
| 06 | SQL | Database design | ⬜ Planned |
| 07 | JDBC | Database connectivity | ⬜ Planned |
| 08 | Maven | Dependency management | ⬜ Planned |
| 09 | JUnit | Automated testing | ⬜ Planned |
| 10 | Logging | Application diagnostics | ⬜ Planned |
| 11 | Spring Boot | Backend development | ⬜ Planned |
| 12 | REST APIs | Application endpoints | ⬜ Planned |
| 13 | Docker | Containerization | ⬜ Planned |
| 14 | CI/CD | Automated pipelines | ⬜ Planned |
| 15 | Cloud Computing | Application deployment | ⬜ Planned |

> This roadmap is flexible. Technologies will be introduced according to my learning progress and their relevance to the project.

---

## 📊 Learning Progress Tracker

### Core Java

- [x] Classes and Objects
- [x] Encapsulation
- [x] Abstraction
- [x] Interfaces
- [x] Polymorphism
- [x] Composition
- [x] ArrayList
- [x] HashSet
- [x] HashMap
- [x] Queue
- [x] ArrayDeque
- [x] Custom Exception Handling

### Software Design

- [x] Single Responsibility Principle
- [x] Open/Closed Principle
- [x] Liskov Substitution Principle
- [x] Interface Segregation Principle
- [x] Dependency Inversion Principle
- [x] Constructor Dependency Injection
- [ ] Design Patterns
- [ ] Advanced Application Architecture

### Version Control

- [ ] Git Fundamentals
- [ ] Branching and Merging
- [ ] Pull Requests
- [ ] Merge Conflict Resolution
- [ ] Professional Git Workflow

### Database and Backend

- [ ] SQL
- [ ] Database Design
- [ ] JDBC
- [ ] Maven
- [ ] Spring Boot
- [ ] REST APIs
- [ ] Database Integration

### Testing and DevOps

- [ ] Complete Integration Testing
- [ ] JUnit
- [ ] Mockito
- [ ] Logging
- [ ] Docker
- [ ] CI/CD
- [ ] Cloud Deployment

---

## 📝 Development Log

| Entry | Learning Focus | Implementation | Status |
|---|---|---|---|
| 001 | Classes and Objects | Product, Customer and Order | ✅ |
| 002 | Interfaces | Payment abstraction | ✅ |
| 003 | ArrayList | Order item management | ✅ |
| 004 | HashSet | Unique category management | ✅ |
| 005 | HashMap | Product inventory | ✅ |
| 006 | Queue | FIFO order processing | ✅ |
| 007 | Exception Handling | Custom business exceptions | ✅ |
| 008 | SRP | Separation of responsibilities | ✅ |
| 009 | OCP | Extensible payment methods | ✅ |
| 010 | LSP | Payment substitutability | ✅ |
| 011 | ISP | Focused payment interfaces | ✅ |
| 012 | DIP | Constructor dependency injection | ✅ |

This section will be updated as new concepts are learned and implemented.

---

## 📦 Version History

| Version | Description | Status |
|---|---|---|
| v1.0 | Core Java, Collections, Exceptions and SOLID | Current |
| Future versions | Incremental improvements based on learning | Planned |

---

## 💻 Technology Stack

### Currently Used

- Java
- Java Collections Framework
- Object-Oriented Programming
- SOLID Principles

### Planned Technologies

- SQL
- JDBC
- Maven
- JUnit
- Spring Boot
- REST APIs
- Docker
- GitHub Actions
- Cloud Computing

Technologies listed under planned technologies are not currently integrated into the application.

---

## ⚙️ Installation and Execution

### Prerequisites

- Java Development Kit (JDK)
- Git
- IntelliJ IDEA or any Java-compatible IDE

### Clone the Repository

```bash
git clone https://github.com/Akula-Sonu/OrderFlow.git
cd OrderFlow
```

### Compile the Application

Navigate to the directory containing the Java source files.

If all files use the default package:

```bash
javac *.java
```

### Run the Application

```bash
java Main
```

Alternatively, open the project in IntelliJ IDEA and run `Main.java`.

---

## 🧪 Testing

The current `Main.java` contains demonstration scenarios for:

- Product management
- Duplicate product validation
- Category uniqueness
- Order creation
- Order total calculation
- Payment polymorphism
- FIFO order processing
- Invalid quantity handling
- Insufficient stock handling
- Product-not-found handling
- Empty order handling
- Interface segregation

Final integration testing is pending.

Automated unit testing will be introduced in a future development milestone.

---

## ⚠️ Current Limitations

- Console-based application.
- In-memory data storage.
- Data is lost after application termination.
- Payments and refunds are simulated.
- Inventory stock is validated but not deducted after payment.
- Stock is not reserved across pending orders.
- No database integration.
- No REST APIs.
- No frontend.
- No automated unit tests.

These limitations are intentional opportunities for future learning and improvement.

---

## 🔮 Future Vision

OrderFlow will gradually evolve from a simple Java console application into a more complete software system.

Future improvements may include:

- Persistent database storage.
- Improved inventory management.
- Automated testing.
- Backend APIs.
- Authentication and authorization.
- Application logging.
- Containerization.
- Continuous integration and deployment.
- Cloud deployment.

The primary objective will always remain understanding the engineering concepts behind each improvement.

---

## 👨‍💻 About the Developer

**Sonu Akula**

Computer Science and Engineering student specializing in Cloud Computing at SRM University.

This repository documents my journey of transitioning from academic programming to professional software engineering.

Through OrderFlow, I aim to strengthen my technical fundamentals, improve my problem-solving skills and gain practical experience in building maintainable software systems.

**GitHub:** [Akula-Sonu](https://github.com/Akula-Sonu)

---

## ⭐ Project Philosophy

> This repository is not just a software project.
> It is a record of my growth as a software engineer.

**Learning continuously. Building incrementally. Improving consistently.**
