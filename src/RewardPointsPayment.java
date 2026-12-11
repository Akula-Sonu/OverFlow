public class RewardPointsPayment
        implements Payment, BalanceCheckable {

    private double rewardPoints;

    public RewardPointsPayment(double rewardPoints) {
        this.rewardPoints = rewardPoints;
    }

    @Override
    public void pay(double amount) {

        if (rewardPoints < amount) {
            throw new IllegalStateException(
                    "Insufficient reward points.");
        }

        rewardPoints -= amount;

        System.out.println("Payment Method: Reward Points");
        System.out.println("Amount Paid: $" + amount);
        System.out.println("Payment Successful!");
    }

    @Override
    public void checkBalance() {

        System.out.println("Available Points: " + rewardPoints);
    }
}