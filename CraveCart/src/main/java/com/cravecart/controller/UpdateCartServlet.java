
package com.cravecart.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cravecart.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/update-cart")
public class UpdateCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String itemIdParam = request.getParameter("cartItemId");
        String action = request.getParameter("action");

        if (itemIdParam == null || action == null ||
                (!action.equals("increase") && !action.equals("decrease"))) {

            response.setStatus(400);
            response.getWriter().write(
                "{\"success\":false,\"message\":\"Invalid request\"}"
            );
            return;
        }

        int cartItemId;

        try {
            cartItemId = Integer.parseInt(itemIdParam);
        } catch (NumberFormatException e) {
            response.setStatus(400);
            response.getWriter().write(
                "{\"success\":false,\"message\":\"Invalid item ID\"}"
            );
            return;
        }

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.setStatus(400);
            response.getWriter().write(
                "{\"success\":false,\"message\":\"Session expired\"}"
            );
            return;
        }

        String sessionId = session.getId();

        String selectSql =
            "SELECT ci.quantity " +
            "FROM cart_items ci " +
            "JOIN cart c ON ci.cart_id = c.cart_id " +
            "WHERE ci.cart_item_id = ? AND c.session_id = ?";

        String updateSql =
            "UPDATE cart_items ci " +
            "JOIN cart c ON ci.cart_id = c.cart_id " +
            "SET ci.quantity = ? " +
            "WHERE ci.cart_item_id = ? AND c.session_id = ?";

        String deleteSql =
            "DELETE ci FROM cart_items ci " +
            "JOIN cart c ON ci.cart_id = c.cart_id " +
            "WHERE ci.cart_item_id = ? AND c.session_id = ?";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {
                int quantity;

                // Get existing quantity
                try (PreparedStatement ps =
                        con.prepareStatement(selectSql)) {

                    ps.setInt(1, cartItemId);
                    ps.setString(2, sessionId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            con.rollback();
                            response.setStatus(404);
                            response.getWriter().write(
                                "{\"success\":false,\"message\":\"Item not found\"}"
                            );
                            return;
                        }

                        quantity = rs.getInt("quantity");
                    }
                }

                // Increase or decrease quantity
                if (action.equals("increase")) {
                    quantity++;
                } else {
                    quantity--;
                }

                boolean removed = quantity <= 0;

                if (removed) {

                    try (PreparedStatement ps =
                            con.prepareStatement(deleteSql)) {

                        ps.setInt(1, cartItemId);
                        ps.setString(2, sessionId);
                        ps.executeUpdate();
                    }

                } else {

                    try (PreparedStatement ps =
                            con.prepareStatement(updateSql)) {

                        ps.setInt(1, quantity);
                        ps.setInt(2, cartItemId);
                        ps.setString(3, sessionId);
                        ps.executeUpdate();
                    }
                }

                double itemSubtotal = 0;
                double grandTotal = 0;
                int cartCount = 0;

                // Get updated item subtotal
                if (!removed) {

                    String itemSql =
                        "SELECT ci.quantity * p.price AS subtotal " +
                        "FROM cart_items ci " +
                        "JOIN cart c ON ci.cart_id = c.cart_id " +
                        "JOIN products p ON ci.product_id = p.product_id " +
                        "WHERE ci.cart_item_id = ? AND c.session_id = ?";

                    try (PreparedStatement ps =
                            con.prepareStatement(itemSql)) {

                        ps.setInt(1, cartItemId);
                        ps.setString(2, sessionId);

                        try (ResultSet rs = ps.executeQuery()) {
                            if (rs.next()) {
                                itemSubtotal = rs.getDouble("subtotal");
                            }
                        }
                    }
                }

                // Get updated grand total and cart quantity
                String totalSql =
                    "SELECT COALESCE(SUM(ci.quantity * p.price), 0) AS total, " +
                    "COALESCE(SUM(ci.quantity), 0) AS cartCount " +
                    "FROM cart_items ci " +
                    "JOIN cart c ON ci.cart_id = c.cart_id " +
                    "JOIN products p ON ci.product_id = p.product_id " +
                    "WHERE c.session_id = ?";

                try (PreparedStatement ps =
                        con.prepareStatement(totalSql)) {

                    ps.setString(1, sessionId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            grandTotal = rs.getDouble("total");
                            cartCount = rs.getInt("cartCount");
                        }
                    }
                }

                con.commit();

                response.getWriter().write(
                    "{\"success\":true," +
                    "\"removed\":" + removed + "," +
                    "\"quantity\":" + (removed ? 0 : quantity) + "," +
                    "\"itemSubtotal\":" + itemSubtotal + "," +
                    "\"grandTotal\":" + grandTotal + "," +
                    "\"cartCount\":" + cartCount +
                    "}"
                );

            } catch (Exception e) {
                con.rollback();
                throw e;
            }

        } catch (Exception e) {
            throw new ServletException("Unable to update cart", e);
        }
    }
}
