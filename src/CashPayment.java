public class CashPayment implements Payment {

    @Override
    public void pay(double amount) {

        System.out.println("Payment Method: Cash");
        System.out.println("Amount Paid: $" + amount);
        System.out.println("Payment Successful!");
    }
}