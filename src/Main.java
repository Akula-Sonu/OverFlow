public class Main {

    public static void main(String[] args) {

        // Initialize customer
        Customer customer = new Customer(
                201, "Sonu", "sonu@example.com");

        // Initialize products
        Product milk = new Product(
                101, "Milk", 60, 50, "Dairy");

        Product bread = new Product(
                102, "Bread", 40, 30, "Bakery");

        Product eggs = new Product(
                103, "Eggs", 8, 100, "Grocery");

        Product cheese = new Product(
                104, "Cheese", 120, 20, "Dairy");

        Product cake = new Product(
                105, "Cake", 250, 15, "Bakery");

        // Initialize inventory
        InventoryManager inventory = new InventoryManager();

        inventory.addProduct(milk);
        inventory.addProduct(bread);
        inventory.addProduct(eggs);
        inventory.addProduct(cheese);
        inventory.addProduct(cake);

        // Initialize category manager
        CategoryManager categoryManager = new CategoryManager();

        categoryManager.addCategory(milk.getCategory());
        categoryManager.addCategory(bread.getCategory());
        categoryManager.addCategory(eggs.getCategory());
        categoryManager.addCategory(cheese.getCategory());
        categoryManager.addCategory(cake.getCategory());

        // Dependency Injection (DIP)
        OrderDisplay printer = new OrderPrinter();

        PaymentProcessor paymentService = new PaymentService();

        OrderProcessor processor =
                new OrderProcessor(printer, paymentService);

        // Execute all tests
        testCategories(categoryManager);

        testInventory(inventory);

        testOrder(customer, inventory, printer);

        testPaymentMethods(customer, inventory, paymentService);

        testOrderQueue(customer, inventory, processor);

        testExceptions(customer, inventory, paymentService);

        testInterfaceSegregation();

        System.out.println("\n================================");
        System.out.println("ALL TEST SECTIONS COMPLETED");
        System.out.println("================================");
    }


    // ==========================================
    // 1. SET AND HASHSET
    // ==========================================

    public static void testCategories(CategoryManager manager) {

        printHeading("CATEGORY MANAGEMENT");

        manager.displayCategories();

        System.out.println("Total Categories: "
                + manager.getCategoryCount());

        // Duplicate category
        manager.addCategory("Dairy");

        System.out.println("Count after duplicate addition: "
                + manager.getCategoryCount());

        System.out.println("Contains Dairy: "
                + manager.hasCategory("Dairy"));

        System.out.println("Contains Electronics: "
                + manager.hasCategory("Electronics"));

        manager.addCategory("Beverages");
        manager.removeCategory("Beverages");
    }


    // ==========================================
    // 2. MAP AND HASHMAP
    // ==========================================

    public static void testInventory(InventoryManager inventory) {

        printHeading("INVENTORY MANAGEMENT");

        inventory.displayInventory();

        System.out.println("Total Products: "
                + inventory.getProductCount());

        // Search product
        Product product = inventory.getProduct(101);
        product.displayProduct();

        // Check duplicate product
        Product duplicate = new Product(
                101, "Chocolate Milk", 80, 20, "Dairy");

        inventory.addProduct(duplicate);

        System.out.println("Count after duplicate addition: "
                + inventory.getProductCount());

        // Update stock
        inventory.updateStock(101, 60);

        System.out.println("Updated Milk Stock: "
                + inventory.getProduct(101).getStock());

        // Restore original stock
        inventory.updateStock(101, 50);

        // Check product availability
        System.out.println("Product 101 exists: "
                + inventory.hasProduct(101));

        // Test product removal
        Product temporary = new Product(
                106, "Juice", 50, 20, "Beverages");

        inventory.addProduct(temporary);
        inventory.removeProduct(106);

        System.out.println("Product 106 exists: "
                + inventory.hasProduct(106));
    }


    // ==========================================
    // 3. ARRAYLIST AND SRP
    // ==========================================

    public static void testOrder(
            Customer customer,
            InventoryManager inventory,
            OrderDisplay printer) {

        printHeading("ORDER MANAGEMENT");

        Order order = new Order(1001, customer);

        try {

            order.addItem(inventory.getProduct(101), 3);
            order.addItem(inventory.getProduct(102), 2);
            order.addItem(inventory.getProduct(103), 6);

            printer.displayOrder(order);

            System.out.println("Expected Total: $308.0");

            // Remove bread
            order.removeItem(102);

            System.out.println("\nAfter removing Bread:");

            printer.displayOrder(order);

            System.out.println("Expected Total: $228.0");

        } catch (InsufficientStockException e) {

            System.out.println(e.getMessage());
        }
    }


    // ==========================================
    // 4. INTERFACES, POLYMORPHISM, OCP AND LSP
    // ==========================================

    public static void testPaymentMethods(
            Customer customer,
            InventoryManager inventory,
            PaymentProcessor paymentService) {

        printHeading("PAYMENT METHODS");

        Order order = new Order(1002, customer);

        try {

            order.addItem(inventory.getProduct(101), 3);

            Payment[] payments = {

                    new UPIPayment("sonu@upi"),

                    new CreditCardPayment("Sonu", "1234"),

                    new CashPayment(),

                    new PayPalPayment("sonu@example.com"),

                    new RewardPointsPayment(1000)
            };

            // Runtime polymorphism
            for (Payment payment : payments) {

                paymentService.processPayment(order, payment);

                System.out.println("------------------------");
            }

        } catch (InsufficientStockException e) {

            System.out.println(e.getMessage());
        }
    }


    // ==========================================
    // 5. QUEUE, ARRAYDEQUE AND DIP
    // ==========================================

    public static void testOrderQueue(
            Customer customer,
            InventoryManager inventory,
            OrderProcessor processor) {

        printHeading("ORDER QUEUE PROCESSING");

        Order order1 = new Order(1003, customer);
        Order order2 = new Order(1004, customer);
        Order order3 = new Order(1005, customer);

        try {

            order1.addItem(inventory.getProduct(101), 3);

            order2.addItem(inventory.getProduct(102), 2);

            order3.addItem(inventory.getProduct(104), 1);

            // Add orders to queue
            processor.placeOrder(order1);
            processor.placeOrder(order2);
            processor.placeOrder(order3);

            processor.displayPendingOrders();

            System.out.println("Pending Orders: "
                    + processor.getPendingOrderCount());

            // Peek first order
            Order nextOrder = processor.peekNextOrder();

            if (nextOrder != null) {

                System.out.println("Next Order ID: "
                        + nextOrder.getOrderId());
            }

            // FIFO processing
            processor.processNextOrder(
                    new UPIPayment("sonu@upi"));

            processor.processNextOrder(
                    new CashPayment());

            processor.processNextOrder(
                    new CreditCardPayment("Sonu", "1234"));

            System.out.println("Remaining Orders: "
                    + processor.getPendingOrderCount());

            System.out.println("Has Pending Orders: "
                    + processor.hasPendingOrders());

            // Process empty queue
            processor.processNextOrder(new CashPayment());

        } catch (InsufficientStockException e) {

            System.out.println(e.getMessage());
        }
    }


    // ==========================================
    // 6. EXCEPTION HANDLING
    // ==========================================

    public static void testExceptions(
            Customer customer,
            InventoryManager inventory,
            PaymentProcessor paymentService) {

        printHeading("EXCEPTION HANDLING");

        Order order = new Order(1006, customer);

        // Test 1: Zero quantity
        try {

            order.addItem(inventory.getProduct(101), 0);

        } catch (InvalidQuantityException |
                 InsufficientStockException e) {

            System.out.println("Test 1: " + e.getMessage());
        }


        // Test 2: Negative quantity
        try {

            order.addItem(inventory.getProduct(101), -5);

        } catch (InvalidQuantityException |
                 InsufficientStockException e) {

            System.out.println("Test 2: " + e.getMessage());
        }


        // Test 3: Insufficient stock
        try {

            order.addItem(inventory.getProduct(101), 1000);

        } catch (InsufficientStockException e) {

            System.out.println("Test 3: " + e.getMessage());
        }


        // Test 4: Product not found
        try {

            inventory.getProduct(999);

        } catch (ProductNotFoundException e) {

            System.out.println("Test 4: " + e.getMessage());
        }


        // Test 5: Null product
        try {

            order.addItem(null, 5);

        } catch (ProductNotFoundException |
                 InsufficientStockException e) {

            System.out.println("Test 5: " + e.getMessage());
        }


        // Test 6: Empty order payment
        try {

            Order emptyOrder = new Order(1007, customer);

            paymentService.processPayment(
                    emptyOrder, new CashPayment());

        } catch (EmptyOrderException e) {

            System.out.println("Test 6: " + e.getMessage());
        }


        // Test 7: Cumulative stock validation
        try {

            Order stockOrder = new Order(1008, customer);

            stockOrder.addItem(inventory.getProduct(101), 30);

            stockOrder.addItem(inventory.getProduct(101), 30);

        } catch (InsufficientStockException e) {

            System.out.println("Test 7: " + e.getMessage());

        } finally {

            System.out.println("Stock validation completed.");
        }


        // Test 8: Failed order remains in queue

        OrderProcessor testProcessor = new OrderProcessor(
                new OrderPrinter(), paymentService);

        Order emptyOrder = new Order(1009, customer);

        testProcessor.placeOrder(emptyOrder);

        testProcessor.processNextOrder(new CashPayment());

        System.out.println("Orders retained after failure: "
                + testProcessor.getPendingOrderCount());

        System.out.println("Expected retained orders: 1");


        // Test 9: Insufficient reward points
        try {

            RewardPointsPayment reward =
                    new RewardPointsPayment(100);

            reward.pay(500);

        } catch (IllegalStateException e) {

            System.out.println("Test 9: " + e.getMessage());
        }
    }


    // ==========================================
    // 7. INTERFACE SEGREGATION PRINCIPLE
    // ==========================================

    public static void testInterfaceSegregation() {

        printHeading("INTERFACE SEGREGATION");

        // Payment interface
        Payment cash = new CashPayment();

        cash.pay(180);

        System.out.println("------------------------");

        // Refundable interface
        CreditCardPayment card =
                new CreditCardPayment("Sonu", "1234");

        Payment cardPayment = card;
        Refundable refundable = card;

        cardPayment.pay(500);
        refundable.refund(100);

        System.out.println("------------------------");

        // BalanceCheckable interface
        RewardPointsPayment reward =
                new RewardPointsPayment(1000);

        Payment rewardPayment = reward;
        BalanceCheckable balance = reward;

        balance.checkBalance();

        rewardPayment.pay(180);

        balance.checkBalance();
    }


    // ==========================================
    // UTILITY METHOD
    // ==========================================

    private static void printHeading(String heading) {

        System.out.println("\n================================");
        System.out.println(heading);
        System.out.println("================================");
    }
}