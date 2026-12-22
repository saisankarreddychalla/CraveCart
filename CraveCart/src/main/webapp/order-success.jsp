
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Confirmed | CraveCart</title>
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
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    width: 90%;
    max-width: 550px;
    background: #1c1c1c;
    padding: 40px;
    border-radius: 18px;
    text-align: center;
    box-shadow: 0 10px 35px rgba(0,0,0,0.5);
}

.check {
    width: 85px;
    height: 85px;
    background: #16a34a;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 0 auto 25px;
    font-size: 45px;
}

h1 {
    color: #22c55e;
    margin-bottom: 12px;
}

.message {
    color: #bbb;
    margin-bottom: 30px;
    line-height: 1.6;
}

.details {
    background: #292929;
    padding: 22px;
    border-radius: 12px;
    text-align: left;
    margin-bottom: 25px;
}

.details p {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    margin: 13px 0;
    color: #ccc;
}

.details strong {
    color: white;
    text-align: right;
}

.total {
    color: #f59e0b !important;
    font-size: 20px;
}

.buttons {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

a {
    text-decoration: none;
    padding: 14px;
    border-radius: 8px;
    font-weight: bold;
}

.track {
    background: #f59e0b;
    color: #111;
}

.home {
    border: 1px solid #555;
    color: white;
}

a:hover {
    opacity: 0.85;
}
</style>
</head>

<body>

<div class="container">

    <div class="check">&#10003;</div>

    <h1>Order Placed Successfully!</h1>

    <p class="message">
        Thank you, ${customerName}! Your delicious food is on its way.
        We have received your order.
    </p>

    <div class="details">

        <p>
            Order ID:
            <strong>#${orderId}</strong>
        </p>

        <p>
            Customer:
            <strong>${customerName}</strong>
        </p>

        <p>
            Payment:
            <strong>${paymentMethod}</strong>
        </p>

        <p>
            Status:
            <strong>${orderStatus}</strong>
        </p>

        <p class="total">
            Total Amount:
            <strong>₹${totalAmount}</strong>
        </p>

    </div>

    <div class="buttons">

        <a class="track"
           href="${pageContext.request.contextPath}/track-order?orderId=${orderId}">Track My Order
        </a>

        <a class="home"
           href="${pageContext.request.contextPath}/home">
            Continue Shopping
        </a>
        <% if ("ADMIN".equals(session.getAttribute("userRole"))) { %>

    <a class="home"
       href="${pageContext.request.contextPath}/admin">
        Admin Dashboard
    </a>

<% } %>

    </div>

</div>

</body>
</html>
