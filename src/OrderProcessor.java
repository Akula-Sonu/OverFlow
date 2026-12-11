import java.util.Queue;
import java.util.ArrayDeque;

public class OrderProcessor {

    private final Queue<Order> pendingOrders;
    private final OrderDisplay orderDisplay;
    private final PaymentProcessor paymentProcessor;

    public OrderProcessor(OrderDisplay orderDisplay,
                          PaymentProcessor paymentProcessor) {

        this.pendingOrders = new ArrayDeque<>();
        this.orderDisplay = orderDisplay;
        this.paymentProcessor = paymentProcessor;
    }

    public void placeOrder(Order order) {

        if (order != null) {
            pendingOrders.offer(order);

            System.out.println("Order "
                    + order.getOrderId()
                    + " placed successfully.");
        }
    }

    public Order peekNextOrder() {
        return pendingOrders.peek();
    }

    public void processNextOrder(Payment payment) {

        Order nextOrder = pendingOrders.peek();

        if (nextOrder == null) {
            System.out.println("No pending orders.");
            return;
        }

        try {
            orderDisplay.displayOrder(nextOrder);

            paymentProcessor.processPayment(nextOrder, payment);

            pendingOrders.poll();

            System.out.println("Order "
                    + nextOrder.getOrderId()
                    + " processed and removed from queue.");

        } catch (EmptyOrderException e) {

            System.out.println("Payment failed: "
                    + e.getMessage()
                    + " Order remains in the queue.");
        }
    }

    public int getPendingOrderCount() {
        return pendingOrders.size();
    }

    public boolean hasPendingOrders() {
        return !pendingOrders.isEmpty();
    }

    public void displayPendingOrders() {

        System.out.println("===== Pending Orders =====");

        if (pendingOrders.isEmpty()) {
            System.out.println("No pending orders.");
        } else {
            for (Order order : pendingOrders) {

                System.out.println("Order ID: "
                        + order.getOrderId()
                        + " | Total Amount: $"
                        + order.calculateTotal());
            }
        }
    }
}