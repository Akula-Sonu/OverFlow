public class OrderPrinter implements OrderDisplay {

    @Override
    public void displayOrder(Order order) {

        System.out.println("=== Order Details ===");

        System.out.println("Order ID: " + order.getOrderId());

        System.out.println("Customer: "
                + order.getCustomer().getName()
                + " (ID: "
                + order.getCustomer().getCustomerId()
                + ")");

        System.out.println("\n--- Items ---");

        if (order.isEmpty()) {
            System.out.println("No items in this order.");
        } else {
            for (OrderItem item : order.getItems()) {
                item.displayItem();
            }
        }

        System.out.println("---------------------");

        System.out.println("Total Amount: $"
                + order.calculateTotal());
    }
}