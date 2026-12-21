
package com.cravecart.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.cravecart.dao.CartDAO;
import com.cravecart.model.CartItem;
import com.cravecart.utility.DBConnection;

public class CartDAOImpl implements CartDAO {

    @Override
    public List<CartItem> getCartItems(String sessionId)
            throws SQLException {

        List<CartItem> items = new ArrayList<>();

        String sql = "SELECT ci.cart_item_id, ci.cart_id, "
                + "ci.product_id, ci.quantity, "
                + "p.product_name, p.description, "
                + "p.price, p.image_url "
                + "FROM cart_items ci "
                + "JOIN cart c ON ci.cart_id = c.cart_id "
                + "JOIN products p ON ci.product_id = p.product_id "
                + "WHERE c.session_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, sessionId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    CartItem item = new CartItem();

                    item.setCartItemId(rs.getInt("cart_item_id"));
                    item.setCartId(rs.getInt("cart_id"));
                    item.setProductId(rs.getInt("product_id"));
                    item.setQuantity(rs.getInt("quantity"));

                    item.setProductName(rs.getString("product_name"));
                    item.setDescription(rs.getString("description"));
                    item.setPrice(rs.getDouble("price"));
                    item.setImageUrl(rs.getString("image_url"));

                    items.add(item);
                }
            }
        }

        return items;
    }
}
