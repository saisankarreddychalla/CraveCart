
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Track Order | CraveCart</title>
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
    padding: 40px 15px;
}

.container {
    max-width: 750px;
    margin: auto;
    background: #1c1c1c;
    padding: 35px;
    border-radius: 16px;
}

h1 {
    text-align: center;
    color: #f59e0b;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #aaa;
    margin-bottom: 30px;
}

.order-info {
    background: #292929;
    padding: 20px;
    border-radius: 10px;
    margin-bottom: 35px;
}

.order-info p {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    margin: 12px 0;
    color: #bbb;
}

.order-info strong {
    color: white;
    text-align: right;
}

.progress {
    margin: 35px 0;
}

.step {
    display: flex;
    align-items: center;
    gap: 18px;
    margin: 28px 0;
    position: relative;
}

.circle {
    width: 38px;
    height: 38px;
    min-width: 38px;
    border-radius: 50%;
    background: #444;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
}

.completed .circle {
    background: #16a34a;
}

.current .circle {
    background: #f59e0b;
    color: #111;
}

.step h3 {
    font-size: 16px;
    margin-bottom: 5px;
}

.step p {
    color: #999;
    font-size: 13px;
}

.completed h3 {
    color: #22c55e;
}

.current h3 {
    color: #f59e0b;
}

.home {
    display: block;
    text-align: center;
    background: #f59e0b;
    color: #111;
    text-decoration: none;
    padding: 14px;
    border-radius: 8px;
    font-weight: bold;
    margin-top: 30px;
}

@media(max-width: 500px) {
    .container {
        padding: 22px;
    }
}
</style>
</head>

<body>

<%
String status = (String) request.getAttribute("orderStatus");

if (status == null) {
    status = "PLACED";
}

String[] statuses = {
    "PLACED",
    "CONFIRMED",
    "PREPARING",
    "OUT FOR DELIVERY",
    "DELIVERED"
};

String[] descriptions = {
    "We have received your order.",
    "Restaurant has confirmed your order.",
    "Your food is being prepared.",
    "Your order is on its way.",
    "Your order has been delivered."
};

int currentStep = 0;

for (int i = 0; i < statuses.length; i++) {
    if (statuses[i].equalsIgnoreCase(status.trim())) {
        currentStep = i;
        break;
    }
}
%>

<div class="container">

    <h1>Track Your Order</h1>

    <p class="subtitle">
        Follow your delicious journey with CraveCart!
    </p>

    <div class="order-info">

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
            Total:
            <strong>₹${totalAmount}</strong>
        </p>

        <p>
            Order Date:
            <strong>${orderDate}</strong>
        </p>

    </div>

    <div class="progress">

        <% for (int i = 0; i < statuses.length; i++) {
            String cssClass = "";

            if (i < currentStep) {
                cssClass = "completed";
            } else if (i == currentStep) {
                cssClass = "current";
            }
        %>

        <div class="step <%= cssClass %>">

            <div class="circle">
                <% if (i < currentStep) { %>
                    &#10003;
                <% } else { %>
                    <%= i + 1 %>
                <% } %>
            </div>

            <div>
                <h3><%= statuses[i] %></h3>
                <p><%= descriptions[i] %></p>
            </div>

        </div>

        <% } %>

    </div>

    <a class="home"
       href="${pageContext.request.contextPath}/home">
        Continue Shopping
    </a>

</div>

</body>
</html>
