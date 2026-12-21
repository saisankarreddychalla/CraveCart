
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

@WebServlet("/remove-from-cart")
public class RemoveFromCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.setStatus(400);
            response.getWriter().write(
                "{\"success\":false,\"message\":\"Session expired\"}"
            );
            return;
        }

        String itemIdParam = request.getParameter("cartItemId");

        int cartItemId;

        try {
            cartItemId = Integer.parseInt(itemIdParam);
        } catch (Exception e) {
            response.setStatus(400);
            response.getWriter().write(
                "{\"success\":false,\"message\":\"Invalid cart item ID\"}"
            );
            return;
        }

        String sessionId = session.getId();

        String deleteSql =
            "DELETE ci FROM cart_items ci " +
            "JOIN cart c ON ci.cart_id = c.cart_id " +
            "WHERE ci.cart_item_id = ? AND c.session_id = ?";

        String totalSql =
            "SELECT COALESCE(SUM(ci.quantity * p.price), 0) AS total, " +
            "COALESCE(SUM(ci.quantity), 0) AS cartCount " +
            "FROM cart_items ci " +
            "JOIN cart c ON ci.cart_id = c.cart_id " +
            "JOIN products p ON ci.product_id = p.product_id " +
            "WHERE c.session_id = ?";

        try (Connection con = DBConnection.getConnection()) {

            int deletedRows;

            try (PreparedStatement ps = con.prepareStatement(deleteSql)) {
                ps.setInt(1, cartItemId);
                ps.setString(2, sessionId);
                deletedRows = ps.executeUpdate();
            }

            if (deletedRows == 0) {
                response.setStatus(404);
                response.getWriter().write(
                    "{\"success\":false,\"message\":\"Item not found\"}"
                );
                return;
            }

            double grandTotal = 0;
            int cartCount = 0;

            try (PreparedStatement ps = con.prepareStatement(totalSql)) {

                ps.setString(1, sessionId);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        grandTotal = rs.getDouble("total");
                        cartCount = rs.getInt("cartCount");
                    }
                }
            }

            response.getWriter().write(
                "{\"success\":true," +
                "\"grandTotal\":" + grandTotal + "," +
                "\"cartCount\":" + cartCount +
                "}"
            );

        } catch (Exception e) {
            throw new ServletException("Unable to remove cart item", e);
        }
    }
}
