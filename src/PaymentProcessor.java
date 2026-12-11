public interface PaymentProcessor {

    void processPayment(Order order, Payment payment);
}