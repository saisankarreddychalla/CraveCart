package com.cravecart.dao;

import java.util.List;
import com.cravecart.model.Product;

public interface ProductDAO {

    // Add a new food product
    boolean addProduct(Product product);

    // Retrieve all products
    List<Product> getAllProducts();

    // Retrieve products by cuisine category
    List<Product> getProductsByCategory(int categoryId);

    // Retrieve product using product ID
    Product getProductById(int productId);

}
