public class OrderItem {
    private Product product;
    private int quantity;

    public OrderItem(Product product, int quantity){
        this.product = product;
        this.quantity = quantity;
    }


    public void setProduct(Product product){
        this.product = product;
    }
    public Product getProduct(){
        return this.product;
    }
    public void setQuantity(int quantity){
        this.quantity = quantity;
    }
    public int getQuantity(){
        return this.quantity;
    }

    public double calculateSubtotal(){
        return product.getPrice()*quantity;
    }

    public void displayItem() {
        System.out.println("Product: " + product.getName()
                + " | Unit Price: $" + product.getPrice()
                + " | Quantity: " + quantity
                + " | Subtotal: $" + calculateSubtotal());
    }


}
