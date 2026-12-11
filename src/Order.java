import java.util.List;
import java.util.ArrayList;


public class Order {
    private int orderId;
    private Customer customer;
    private List<OrderItem> items;

    public Order(int orderId, Customer customer) {
        this.orderId = orderId;
        this.customer = customer;
        this.items = new ArrayList<>();
    }


    public int getOrderId() {
        return orderId;
    }
    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }
    public Customer getCustomer() {
        return customer;
    }
    public void setCustomer(Customer customer) {
        this.customer = customer;
    }
    public List<OrderItem> getItems(){
        return new ArrayList<>(items);
    }
    public boolean isEmpty(){
        return items.isEmpty();
    }

    public void addItem(Product product,int quantity) throws InsufficientStockException {
        if(product == null){
            throw new ProductNotFoundException("Product not found.");
        }
        if(quantity <= 0){
            throw new InvalidQuantityException("Quantity must be greater than zero.");
        }
        int existingQuantity = 0;
        for (OrderItem item : items) {
            if (item.getProduct().getProductId() == product.getProductId()) {
                existingQuantity += item.getQuantity();
            }
        }
        if (existingQuantity + quantity > product.getStock()) {
            throw new InsufficientStockException(
                    "Insufficient stock available."
            );
        }
        OrderItem newItem = new OrderItem(product,quantity);
        items.add(newItem);

    }

    public void removeItem(int productId){
        for(int i=0;i<items.size();i++){
            if(items.get(i).getProduct().getProductId() == productId){
                items.remove(i);
                break;
            }
        }
    }

    public double calculateTotal(){
        double total = 0.0;
        for(OrderItem item:items){
            total += item.calculateSubtotal();
        }
        return total;
    }

}
