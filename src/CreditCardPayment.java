public class CreditCardPayment implements Payment, Refundable {

    private String cardHolderName;
    private String lastFourDigits;

    public CreditCardPayment(String cardHolderName,
                             String lastFourDigits) {

        this.cardHolderName = cardHolderName;
        this.lastFourDigits = lastFourDigits;
    }

    @Override
    public void pay(double amount) {

        System.out.println("Payment Method: Credit Card");
        System.out.println("Card Holder: " + cardHolderName);
        System.out.println("Card Number: XXXX-" + lastFourDigits);
        System.out.println("Amount Paid: $" + amount);
        System.out.println("Payment Successful!");
    }

    @Override
    public void refund(double amount) {

        System.out.println("Refund Amount: $" + amount);
        System.out.println("Credit Card Refund Successful!");
    }
}