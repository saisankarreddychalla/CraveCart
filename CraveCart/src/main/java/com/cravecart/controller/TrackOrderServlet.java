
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

@WebServlet("/track-order")
public class TrackOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int userId = ((Number) session.getAttribute("userId")).intValue();

            String orderIdParam = request.getParameter("orderId");

            if (orderIdParam == null) {
                response.sendRedirect(request.getContextPath() + "/home");
                return;
            }

            int orderId = Integer.parseInt(orderIdParam);

            String sql = "SELECT order_id, customer_name, total_amount, "
                    + "payment_method, order_status, order_date "
                    + "FROM orders WHERE order_id = ? AND user_id = ?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, orderId);
                ps.setInt(2, userId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        request.setAttribute("orderId", rs.getInt("order_id"));
                        request.setAttribute("customerName", rs.getString("customer_name"));
                        request.setAttribute("totalAmount", rs.getDouble("total_amount"));
                        request.setAttribute("paymentMethod", rs.getString("payment_method"));
                        request.setAttribute("orderStatus", rs.getString("order_status"));
                        request.setAttribute("orderDate", rs.getTimestamp("order_date"));

                        request.getRequestDispatcher("/track-order.jsp")
                               .forward(request, response);
                    } else {
                        response.sendRedirect(request.getContextPath() + "/home");
                    }
                }
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/home");
        } catch (Exception e) {
            throw new ServletException("Unable to track order", e);
        }
    }
}
