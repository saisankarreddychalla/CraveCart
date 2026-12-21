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

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    private CartDAO cartDAO;

    @Override
    public void init() {
        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String sessionId = session.getId();

        try {
            List<CartItem> cartItems =
                    cartDAO.getCartItems(sessionId);

            int cartCount = 0;

            for (CartItem item : cartItems) {
                cartCount += item.getQuantity();
            }

            request.setAttribute("cartCount", cartCount);

            request.getRequestDispatcher("/index.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                    "Unable to load homepage cart count", e);
        }
    }
}