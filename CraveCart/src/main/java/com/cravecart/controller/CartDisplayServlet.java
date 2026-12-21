
package com.cravecart.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.cravecart.dao.CartDAO;
import com.cravecart.dao.impl.CartDAOImpl;
import com.cravecart.model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartDisplayServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;

    @Override
    public void init() {
        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("\n===== CART DISPLAY SERVLET =====");

        HttpSession session = request.getSession();

        String sessionId = session.getId();

        System.out.println("CART DISPLAY SESSION ID: " + sessionId);

        try {

            // Retrieve cart items for this session
            List<CartItem> cartItems =
                    cartDAO.getCartItems(sessionId);

            System.out.println("TOTAL CART ITEMS: " + cartItems.size());

            for (CartItem item : cartItems) {
                System.out.println(
                    "Product: " + item.getProductName() +
                    " | Quantity: " + item.getQuantity()
                );
            }

            request.setAttribute("cartItems", cartItems);

            request.getRequestDispatcher("/cart.jsp")
                   .forward(request, response);

        } catch (SQLException e) {

            e.printStackTrace();

            throw new ServletException(
                    "Unable to retrieve cart items", e);
        }
    }
}