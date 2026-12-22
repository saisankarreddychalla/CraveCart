
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.cravecart.model.CartItem" %>

<%
    List<CartItem> cartItems =
        (List<CartItem>) request.getAttribute("cartItems");

    Double grandTotal =
        (Double) request.getAttribute("grandTotal");

    if (cartItems == null || cartItems.isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/cart");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CraveCart | Checkout</title>
<link rel="icon" type="image/png"
      href="${pageContext.request.contextPath}/assets/images/favicon.png">
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: #101010;
    color: white;
    font-family: Arial, sans-serif;
}

header {
    background: #181818;
    padding: 22px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 27px;
    font-weight: bold;
    color: #ff6b35;
}

header a {
    color: white;
    text-decoration: none;
}

.container {
    width: 85%;
    max-width: 1100px;
    margin: 45px auto;
}

h1 {
    color: #ff6b35;
    margin-bottom: 30px;
}

.checkout-layout {
    display: grid;
    grid-template-columns: 1.3fr 1fr;
    gap: 30px;
}

.section {
    background: #1c1c1c;
    padding: 28px;
    border-radius: 12px;
    margin-bottom: 20px;
}

h2 {
    margin-bottom: 22px;
    font-size: 21px;
}

label {
    display: block;
    margin: 16px 0 8px;
    color: #ddd;
}

input, textarea {
    width: 100%;
    padding: 13px;
    background: #292929;
    color: white;
    border: 1px solid #444;
    border-radius: 6px;
    outline: none;
}

textarea {
    resize: vertical;
    min-height: 100px;
}

input:focus, textarea:focus {
    border-color: #ff6b35;
}

.payment {
    background: #292929;
    padding: 15px;
    border-radius: 7px;
    color: #eee;
}

.food-item {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    padding: 13px 0;
    border-bottom: 1px solid #383838;
    color: #ddd;
}

.total {
    display: flex;
    justify-content: space-between;
    margin-top: 25px;
    font-size: 21px;
    font-weight: bold;
}

.total span:last-child {
    color: #ff6b35;
}

.place-order {
    width: 100%;
    margin-top: 25px;
    padding: 15px;
    background: #ff6b35;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
}

.place-order:hover {
    background: #e95825;
}

@media(max-width: 750px) {
    .checkout-layout {
        grid-template-columns: 1fr;
    }

    .container {
        width: 92%;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">CRAVE<span style="color:white">CART</span></div>
    <a href="<%= request.getContextPath() %>/cart">← Back to Cart</a>
</header>

<div class="container">

    <h1>Complete Your Order</h1>

    <form action="<%= request.getContextPath() %>/place-order"
          method="post">

        <div class="checkout-layout">

            <div>

                <div class="section">
                    <h2>Delivery Details</h2>

                    <label>Full Name</label>
                    <input type="text"
                           name="customerName"
                           placeholder="Enter your full name"
                           required>

                    <label>Phone Number</label>
                    <input type="tel"
                           name="phone"
                           pattern="[0-9]{10}"
                           maxlength="10"
                           placeholder="10-digit mobile number"
                           required>

                    <label>Delivery Address</label>
                    <textarea name="deliveryAddress"
                              placeholder="Enter your complete delivery address"
                              required></textarea>
                </div>

                <div class="section">
                    <h2>Payment Method</h2>

                    <div class="payment">
                        <input type="radio"
                               name="paymentMethod"
                               value="COD"
                               checked
                               style="width:auto;">
                        Cash on Delivery
                    </div>
                </div>

            </div>

            <div class="section">

                <h2>Your Order</h2>

                <% for (CartItem item : cartItems) { %>

                    <div class="food-item">
                        <span>
                            <%= item.getProductName() %>
                            × <%= item.getQuantity() %>
                        </span>

                        <span>
                            ₹<%= String.format("%.2f",
                                item.getPrice() * item.getQuantity()) %>
                        </span>
                    </div>

                <% } %>

                <div class="total">
                    <span>Total Amount</span>
                    <span>₹<%= String.format("%.2f", grandTotal) %></span>
                </div>

                <button type="submit" class="place-order">
                    Place Order
                </button>

            </div>

        </div>

    </form>

</div>

</body>
</html>