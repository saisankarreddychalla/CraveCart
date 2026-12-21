
package com.cravecart.controller;

import java.io.IOException;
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

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether customer is logged in
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            CartDAO cartDAO = new CartDAOImpl();

            List<CartItem> cartItems =
                cartDAO.getCartItems(session.getId());

            if (cartItems == null || cartItems.isEmpty()) {
                response.sendRedirect(
                    request.getContextPath() + "/cart");
                return;
            }

            double grandTotal = 0;

            for (CartItem item : cartItems) {
                grandTotal += item.getPrice() * item.getQuantity();
            }

            request.setAttribute("cartItems", cartItems);
            request.setAttribute("grandTotal", grandTotal);

            request.getRequestDispatcher("/checkout.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load checkout page", e);
        }
    }
}