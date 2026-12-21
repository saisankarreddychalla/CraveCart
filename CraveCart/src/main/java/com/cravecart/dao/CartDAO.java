
package com.cravecart.dao;

import java.sql.SQLException;
import java.util.List;

import com.cravecart.model.CartItem;

public interface CartDAO {

    List<CartItem> getCartItems(String sessionId) throws SQLException;

}
