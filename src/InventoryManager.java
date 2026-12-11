import java.util.Map;
import java.util.HashMap;
public class InventoryManager {
    private Map<Integer,Product> inventory;

    public InventoryManager(){
        this.inventory = new HashMap<>();
    }


    public void addProduct(Product product){
        if(inventory.containsKey(product.getProductId())){
            System.out.println("Product already exists");
        }else{
            inventory.put(product.getProductId(),product);
        }
    }
    public Product getProduct(int productId){
        if(inventory.get(productId) == null){
            throw new ProductNotFoundException("Product with ID "+productId+" not found.");
        }
       return inventory.get(productId);
    }
    public void removeProduct(int productId){
        inventory.remove(productId);
    }
    public boolean hasProduct(int productId){
        return inventory.containsKey(productId);
    }
    public int getProductCount(){
        return inventory.size();
    }
    public void updateStock(int productId,int newStock){
        Product product = inventory.get(productId);
        if(product != null){
            product.setStock(newStock);
        }else{
            System.out.println("Product with ID "+productId+ " not found.");
        }
    }
    public void displayInventory() {
        System.out.println("===== Inventory =====");
        if (inventory.isEmpty()) {
            System.out.println("Inventory is empty.");
        } else {
            for (Product product : inventory.values()) {
                product.displayProduct();
                System.out.println("---------------------");
            }
        }
    }
}
