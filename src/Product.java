public class Product {
        private int productId;
        private String name;
        private double price;
        private int stock;
        private String category;
        public Product(int productId,String name,double price,int stock,String category){
            this.productId = productId;
            this.name = name;
            this.price = price;
            this.stock = stock;
            this.category = category;
        }
        public int  getProductId(){
            return productId;
        }
        public void setProductId(int productId){
            this.productId = productId;
        }
        public double  getPrice(){
            return price;
        }
        public void setPrice(double price){
            this.price = price;
        }
        public String  getName(){
            return name;
        }
        public void setName(String name){
            this.name = name;
        }
        public int  getStock(){
            return stock;
        }
        public void setStock(int stock){
            this.stock = stock;
        }
        public void setCategory(String category){
            this.category=category;
        }
        public String getCategory(){
            return category;
        }



        public void displayProduct(){
            System.out.println("Product ID: "+ productId);
            System.out.println("Name: "+ name);
            System.out.println("Price: $"+ price);
            System.out.println("Stock: "+ stock);
            System.out.println("Category: "+ category);
        }
    }
