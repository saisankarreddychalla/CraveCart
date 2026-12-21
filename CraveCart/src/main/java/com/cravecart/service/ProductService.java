
package com.cravecart.service;

import java.util.List;

import com.cravecart.dao.ProductDAO;
import com.cravecart.dao.impl.ProductDAOImpl;
import com.cravecart.model.Product;

public class ProductService {

    private ProductDAO productDAO = new ProductDAOImpl();

    // Get all available products
    public List<Product> getAllProducts() {

        return productDAO.getAllProducts();
    }

    // Get products by cuisine
    public List<Product> getProductsByCategory(int categoryId) {

        if (categoryId <= 0) {
            return null;
        }

        return productDAO.getProductsByCategory(categoryId);
    }

    // Get product using ID
    public Product getProductById(int productId) {

        if (productId <= 0) {
            return null;
        }

        return productDAO.getProductById(productId);
    }

    // Add a new product
    public boolean addProduct(Product product) {

        if (product == null ||
            product.getProductName() == null ||
            product.getProductName().isBlank() ||
            product.getPrice() <= 0 ||
            product.getCategoryId() <= 0) {

            return false;
        }

        return productDAO.addProduct(product);
    }
}
