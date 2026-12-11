public class PayPalPayment implements Payment {

    private String email;

    public PayPalPayment(String email) {
        this.email = email;
    }

    @Override
    public void pay(double amount) {

        System.out.println("Payment Method: PayPal");
        System.out.println("Email: " + email);
        System.out.println("Amount Paid: $" + amount);
        System.out.println("Payment Successful!");
    }
}