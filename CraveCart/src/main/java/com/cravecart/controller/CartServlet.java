
package com.cravecart.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.cravecart.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/add-to-cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String productIdParam = request.getParameter("productId");

        if (productIdParam == null || productIdParam.trim().isEmpty()) {
            response.sendError(400, "Product ID is required");
            return;
        }

        int productId;

        try {
            productId = Integer.parseInt(productIdParam);
        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid Product ID");
            return;
        }

        HttpSession session = request.getSession();
        String sessionId = session.getId();

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {

                // STEP 1: Create cart if it does not exist

                String cartSql =
                    "INSERT INTO cart (session_id) VALUES (?) " +
                    "ON DUPLICATE KEY UPDATE cart_id = LAST_INSERT_ID(cart_id)";

                try (PreparedStatement ps = con.prepareStatement(cartSql)) {
                    ps.setString(1, sessionId);
                    ps.executeUpdate();
                }

                // STEP 2: Get cart ID

                int cartId = 0;

                String selectSql =
                    "SELECT cart_id FROM cart WHERE session_id = ?";

                try (PreparedStatement ps = con.prepareStatement(selectSql)) {

                    ps.setString(1, sessionId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            cartId = rs.getInt("cart_id");
                        }
                    }
                }

                if (cartId == 0) {
                    throw new SQLException("Cart ID not found");
                }

                // STEP 3: Insert product or increase quantity

                String itemSql =
                    "INSERT INTO cart_items " +
                    "(cart_id, product_id, quantity) " +
                    "VALUES (?, ?, 1) " +
                    "ON DUPLICATE KEY UPDATE quantity = quantity + 1";

                try (PreparedStatement ps = con.prepareStatement(itemSql)) {

                    ps.setInt(1, cartId);
                    ps.setInt(2, productId);

                    ps.executeUpdate();
                }

                // STEP 4: Get total cart quantity

                int cartCount = 0;

                String countSql =
                    "SELECT COALESCE(SUM(quantity), 0) AS total " +
                    "FROM cart_items WHERE cart_id = ?";

                try (PreparedStatement ps = con.prepareStatement(countSql)) {

                    ps.setInt(1, cartId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            cartCount = rs.getInt("total");
                        }
                    }
                }

                con.commit();

                // STEP 5: Send JSON response instead of redirecting

                response.getWriter().write(
                    "{\"success\":true,\"cartCount\":" + cartCount + "}"
                );

            } catch (SQLException e) {

                con.rollback();
                throw e;

            } finally {
                con.setAutoCommit(true);
            }

        } catch (SQLException e) {

            e.printStackTrace();

            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);

            response.getWriter().write(
                "{\"success\":false,\"message\":\"Unable to add product to cart\"}"
            );
        }
    }
}