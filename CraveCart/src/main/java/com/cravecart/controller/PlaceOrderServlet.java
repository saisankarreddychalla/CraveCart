
package com.cravecart.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.List;

import com.cravecart.dao.CartDAO;
import com.cravecart.dao.impl.CartDAOImpl;
import com.cravecart.model.CartItem;
import com.cravecart.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = ((Number) session.getAttribute("userId")).intValue();
        String sessionId = session.getId();

        String customerName = request.getParameter("customerName");
        String phone = request.getParameter("phone");
        String address = request.getParameter("deliveryAddress");
        String paymentMethod = request.getParameter("paymentMethod");

        if (paymentMethod == null || paymentMethod.isBlank()) {
            paymentMethod = "COD";
        }

        if (customerName == null || customerName.isBlank()
                || phone == null || phone.isBlank()
                || address == null || address.isBlank()) {
            response.sendRedirect(request.getContextPath() + "/checkout?error=details");
            return;
        }

        try {
            CartDAO cartDAO = new CartDAOImpl();
            List<CartItem> cartItems = cartDAO.getCartItems(sessionId);

            if (cartItems == null || cartItems.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/cart");
                return;
            }

            double totalAmount = 0;

            for (CartItem item : cartItems) {
                totalAmount += item.getPrice() * item.getQuantity();
            }

            try (Connection con = DBConnection.getConnection()) {

                con.setAutoCommit(false);

                try {
                    String orderSql =
                        "INSERT INTO orders "
                        + "(user_id, session_id, customer_name, phone, "
                        + "delivery_address, total_amount, payment_method, order_status) "
                        + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

                    int orderId;

                    try (PreparedStatement ps = con.prepareStatement(
                            orderSql, Statement.RETURN_GENERATED_KEYS)) {

                        ps.setInt(1, userId);
                        ps.setString(2, sessionId);
                        ps.setString(3, customerName);
                        ps.setString(4, phone);
                        ps.setString(5, address);
                        ps.setDouble(6, totalAmount);
                        ps.setString(7, paymentMethod);
                        ps.setString(8, "PLACED");

                        ps.executeUpdate();

                        try (ResultSet rs = ps.getGeneratedKeys()) {
                            if (!rs.next()) {
                                throw new ServletException("Order ID was not generated.");
                            }
                            orderId = rs.getInt(1);
                        }
                    }

                    String itemSql =
                        "INSERT INTO order_items "
                        + "(order_id, product_id, quantity, price) "
                        + "VALUES (?, ?, ?, ?)";

                    try (PreparedStatement ps = con.prepareStatement(itemSql)) {

                        for (CartItem item : cartItems) {
                            ps.setInt(1, orderId);
                            ps.setInt(2, item.getProductId());
                            ps.setInt(3, item.getQuantity());
                            ps.setDouble(4, item.getPrice());
                            ps.addBatch();
                        }

                        ps.executeBatch();
                    }

                    String deleteSql =
                        "DELETE FROM cart_items "
                        + "WHERE cart_id = "
                        + "(SELECT cart_id FROM cart WHERE session_id = ?)";

                    try (PreparedStatement ps = con.prepareStatement(deleteSql)) {
                        ps.setString(1, sessionId);
                        ps.executeUpdate();
                    }

                    con.commit();

                    response.sendRedirect(
                        request.getContextPath()
                        + "/order-success?orderId=" + orderId
                    );

                } catch (Exception e) {
                    con.rollback();
                    throw e;
                } finally {
                    con.setAutoCommit(true);
                }
            }

        } catch (Exception e) {
            throw new ServletException("Unable to place order", e);
        }
    }
}
