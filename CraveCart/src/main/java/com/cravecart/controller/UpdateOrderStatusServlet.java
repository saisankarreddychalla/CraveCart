
package com.cravecart.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.cravecart.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/update-order-status")
public class UpdateOrderStatusServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check admin login
        if (session == null ||
                session.getAttribute("userId") == null ||
                !"ADMIN".equals(session.getAttribute("userRole"))) {

            response.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Access denied");
            return;
        }

        String orderIdText = request.getParameter("orderId");
        String orderStatus = request.getParameter("orderStatus");

        // Allow only these statuses
        if (orderIdText == null || orderStatus == null ||
                !orderStatus.matches(
                    "PLACED|CONFIRMED|PREPARING|OUT FOR DELIVERY|DELIVERED")) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid order details");
            return;
        }

        try {
            int orderId = Integer.parseInt(orderIdText);

            if (orderId <= 0) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid order ID");
                return;
            }

            String sql =
                "UPDATE orders SET order_status = ? WHERE order_id = ?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, orderStatus);
                ps.setInt(2, orderId);

                int rows = ps.executeUpdate();

                if (rows == 0) {
                    response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Order not found");
                    return;
                }
            }

            response.sendRedirect(
                request.getContextPath() + "/admin-orders");

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid order ID");

        } catch (Exception e) {

            throw new ServletException(
                "Unable to update order status", e);
        }
    }
}
