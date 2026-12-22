
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.cravecart.model.Order" %>

<%
    if (session.getAttribute("userId") == null ||
        !"ADMIN".equals(session.getAttribute("userRole"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Order> orders =
        (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Orders | CraveCart</title>
<link rel="icon" type="image/png"
      href="${pageContext.request.contextPath}/assets/images/favicon.png">
<style>
    body {
        margin: 0;
        padding: 30px;
        font-family: Arial, sans-serif;
        background: #101010;
        color: white;
    }

    h1 {
        color: #ff7043;
        text-align: center;
    }

    .back {
        display: inline-block;
        color: #ff7043;
        text-decoration: none;
        margin-bottom: 25px;
    }

    .order-card {
        background: #1d1d1d;
        border: 1px solid #333;
        border-radius: 12px;
        padding: 22px;
        margin-bottom: 20px;
    }

    .order-card h2 {
        color: #ff7043;
    }

    .order-card p {
        color: #ddd;
        line-height: 1.6;
    }

    .status {
        color: #ffb74d;
        font-weight: bold;
    }

    .update-btn {
        background: #ff7043;
        color: white;
        border: none;
        padding: 10px 18px;
        border-radius: 6px;
        cursor: pointer;
    }

    select {
        padding: 9px;
        border-radius: 5px;
        margin-right: 8px;
    }

    .empty {
        text-align: center;
        color: #aaa;
        margin-top: 60px;
    }
</style>
</head>

<body>

<a class="back" href="<%= request.getContextPath() %>/admin">
    ← Back to Dashboard
</a>

<h1>Manage Customer Orders</h1>

<%
    if (orders == null || orders.isEmpty()) {
%>
    <p class="empty">No orders found.</p>
<%
    } else {
        for (Order order : orders) {
%>

<div class="order-card">

    <h2>Order #<%= order.getOrderId() %></h2>

    <p><strong>Customer:</strong>
        <%= order.getCustomerName() %></p>

    <p><strong>Phone:</strong>
        <%= order.getPhone() %></p>

    <p><strong>Delivery Address:</strong>
        <%= order.getDeliveryAddress() %></p>

    <p><strong>Total Amount:</strong>
        ₹<%= order.getTotalAmount() %></p>

    <p><strong>Payment:</strong>
        <%= order.getPaymentMethod() %></p>

    <p><strong>Order Date:</strong>
        <%= order.getOrderDate() %></p>

    <p><strong>Current Status:</strong>
        <span class="status">
            <%= order.getOrderStatus() %>
        </span>
    </p>

    <form action="<%= request.getContextPath() %>/update-order-status"
          method="post">

        <input type="hidden" name="orderId"
               value="<%= order.getOrderId() %>">

        <select name="orderStatus" required>
            <option value="PLACED">PLACED</option>
            <option value="CONFIRMED">CONFIRMED</option>
            <option value="PREPARING">PREPARING</option>
            <option value="OUT FOR DELIVERY">OUT FOR DELIVERY</option>
            <option value="DELIVERED">DELIVERED</option>
        </select>

        <button type="submit" class="update-btn">
            Update Status
        </button>

    </form>

</div>

<%
        }
    }
%>

</body>
</html>
