public class UPIPayment implements Payment {
    private String upiId;
    public UPIPayment(String upiId){
        this.upiId = upiId;
    }
    @Override
    public void pay(double amount) {
        System.out.println("Payment Method: UPI");
        System.out.println("UPI ID: "+ upiId);
        System.out.println("Amount Paid: $"+amount);
        System.out.println("Payment Successful!");
    }
}
