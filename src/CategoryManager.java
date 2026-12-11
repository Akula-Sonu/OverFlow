import java.util.Set;
import java.util.HashSet;

public class CategoryManager {
    private Set<String> categories;


    public CategoryManager(){
        this.categories = new HashSet<>();
    }

    void addCategory(String category){
        categories.add(category);
    }
    void removeCategory(String category){
        categories.remove(category);
    }
    boolean hasCategory(String category){
        return categories.contains(category);
    }
    int getCategoryCount(){
        return categories.size();
    }
    void displayCategories(){
        if(categories.isEmpty()){
            System.out.println("Empty Categories");
        }
        System.out.println("=====Categories=====");
        for(String category:categories){
            System.out.println(category);
        }
    }
}

