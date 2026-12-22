
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.cravecart.model.Order" %>

<%
    List<Order> orders =
        (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders | CraveCart</title>
<link rel="icon" type="image/png"
      href="${pageContext.request.contextPath}/assets/images/favicon.png">
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #101010;
    color: white;
}

header {
    background: #181818;
    padding: 22px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 27px;
    font-weight: bold;
    color: white;
}

.logo span {
    color: #ff6b35;
}

header a {
    color: white;
    text-decoration: none;
}

.container {
    width: 86%;
    max-width: 1100px;
    margin: 45px auto;
}

h1 {
    margin-bottom: 10px;
}

.subtitle {
    color: #aaa;
    margin-bottom: 30px;
}

.order-card {
    background: #1c1c1c;
    border: 1px solid #333;
    border-radius: 12px;
    padding: 24px;
    margin-bottom: 20px;
}

.order-top {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    flex-wrap: wrap;
    margin-bottom: 20px;
}

.order-id {
    color: #ff784e;
    font-weight: bold;
}

.status {
    color: #42d392;
    font-weight: bold;
}

.details {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
    gap: 20px;
    margin-bottom: 22px;
}

.detail-label {
    color: #999;
    font-size: 13px;
    margin-bottom: 7px;
}

.detail-value {
    font-size: 16px;
}

.track-btn {
    display: inline-block;
    background: #ff6b35;
    color: white;
    padding: 11px 20px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
}

.track-btn:hover {
    background: #e65320;
}

.empty {
    text-align: center;
    background: #1c1c1c;
    padding: 45px;
    border-radius: 12px;
}

.empty a {
    display: inline-block;
    margin-top: 20px;
    color: #ff784e;
    text-decoration: none;
}
</style>
</head>

<body>

<header>
    <div class="logo">CRAVE<span>CART</span></div>
    <a href="<%= request.getContextPath() %>/home">Home</a>
</header>

<div class="container">

    <h1>My Orders</h1>
    <p class="subtitle">View and track all your previous orders.</p>

    <% if (orders == null || orders.isEmpty()) { %>

        <div class="empty">
            <h2>No orders yet!</h2>
            <p>You haven't placed any orders.</p>
            <a href="<%= request.getContextPath() %>/products">
                Explore Menu
            </a>
        </div>

    <% } else { %>

        <% for (Order order : orders) { %>

            <div class="order-card">

                <div class="order-top">
                    <div>
                        <div class="order-id">
                            Order #<%= order.getOrderId() %>
                        </div>
                        <p style="color:#999; margin-top:7px;">
                            <%= order.getOrderDate() %>
                        </p>
                    </div>

                    <div class="status">
                        <%= order.getOrderStatus() %>
                    </div>
                </div>

                <div class="details">

                    <div>
                        <div class="detail-label">Customer</div>
                        <div class="detail-value">
                            <%= order.getCustomerName() %>
                        </div>
                    </div>
                    <div>
                    <div class="detail-label">Email ID</div>
                        <div class="detail-value">
                            <%= request.getAttribute("userEmail") %>
                        </div>
                   </div>

                    <div>
                        <div class="detail-label">Total Amount</div>
                        <div class="detail-value">
                            ₹<%= order.getTotalAmount() %>
                        </div>
                    </div>

                    <div>
                        <div class="detail-label">Payment Method</div>
                        <div class="detail-value">
                            <%= order.getPaymentMethod() %>
                        </div>
                    </div>

                </div>

                <a class="track-btn"
                   href="<%= request.getContextPath() %>/track-order?orderId=<%= order.getOrderId() %>">
                    Track Order
                </a>

            </div>

        <% } %>

    <% } %>

</div>

</body>
</html>
