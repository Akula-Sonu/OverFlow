public class PaymentService implements PaymentProcessor {

    @Override
    public void processPayment(Order order, Payment payment) {

        if (order.isEmpty()) {
            throw new EmptyOrderException(
                    "Cannot pay for an empty order.");
        }

        double totalAmount = order.calculateTotal();

        payment.pay(totalAmount);
    }
}