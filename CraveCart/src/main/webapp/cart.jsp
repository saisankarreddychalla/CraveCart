
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.cravecart.model.CartItem" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Cart | CraveCart</title>
    <link rel="icon" type="image/png"
      href="${pageContext.request.contextPath}/assets/images/favicon.png">
    <link rel="stylesheet"
        href="<%= request.getContextPath() %>/assets/css/style.css">

    <style>
        .cart-section {
            padding: 40px 6%;
        }

        .cart-section h2 {
            text-align: center;
            margin-bottom: 30px;
        }

        .cart-container {
            max-width: 1000px;
            margin: auto;
        }

        .cart-item {
            display: flex;
            align-items: center;
            gap: 25px;
            padding: 20px;
            margin-bottom: 20px;
            background: #222;
            border-radius: 12px;
        }

        .cart-image {
            width: 140px;
            height: 120px;
            object-fit: cover;
            border-radius: 10px;
        }

        .cart-details {
            flex: 1;
        }

        .cart-details h3 {
            margin-bottom: 10px;
        }

        .cart-details p {
            margin: 7px 0;
        }

        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 12px 0;
        }

        .quantity-controls button {
            width: 35px;
            height: 35px;
            background: #ff6b35;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 20px;
            cursor: pointer;
        }

        .quantity-controls button:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .quantity-controls span {
            font-size: 18px;
            font-weight: bold;
        }

        .remove-btn {
            background: #e74c3c;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .cart-summary {
            text-align: right;
            padding: 25px;
            background: #222;
            border-radius: 12px;
        }

        .cart-summary h2 {
            margin-bottom: 20px;
        }

        .cart-summary button,
        .empty-cart a {
            padding: 12px 25px;
            background: #ff6b35;
            color: white;
            border: none;
            border-radius: 6px;
            text-decoration: none;
            cursor: pointer;
            font-size: 16px;
        }

        .empty-cart {
            text-align: center;
            padding: 60px 20px;
        }

        @media(max-width: 600px) {
            .cart-item {
                flex-direction: column;
                text-align: center;
            }

            .cart-image {
                width: 100%;
                height: 180px;
            }

            .quantity-controls {
                justify-content: center;
            }
        }
    </style>
</head>

<body>

    <header>
        <h1>CraveCart</h1>

        <nav>
            <a href="<%= request.getContextPath() %>/home">Home</a>
            <a href="<%= request.getContextPath() %>/products">Menu</a>
            <a href="<%= request.getContextPath() %>/cart">My Cart</a>
        </nav>
    </header>

    <section class="cart-section">

        <h2>My Shopping Cart</h2>

        <%
            List<CartItem> cartItems =
                (List<CartItem>) request.getAttribute("cartItems");

            double grandTotal = 0;

            if (cartItems == null || cartItems.isEmpty()) {
        %>

            <div class="empty-cart" id="empty-cart">

                <h3>Your Cart is Empty!</h3>

                <p>Add some delicious food to your cart.</p>

                <br>

                <a href="<%= request.getContextPath() %>/products">
                    Explore Menu
                </a>

            </div>

        <%
            } else {
        %>

            <div class="cart-container" id="cart-container">

                <div id="cart-items">

                    <% for (CartItem item : cartItems) {

                        double itemTotal =
                            item.getPrice() * item.getQuantity();

                        grandTotal += itemTotal;
                    %>

                        <div class="cart-item"
                             id="cart-item-<%= item.getCartItemId() %>">

                            <img
                                src="<%= request.getContextPath() %>/<%= item.getImageUrl() %>"
                                alt="<%= item.getProductName() %>"
                                class="cart-image">

                            <div class="cart-details">

                                <h3>
                                    <%= item.getProductName() %>
                                </h3>

                                <p>
                                    <%= item.getDescription() %>
                                </p>

                                <p>
                                    Price: ₹<%= item.getPrice() %>
                                </p>

                                <div class="quantity-controls">

                                    <button type="button"
                                        onclick="updateQuantity(<%= item.getCartItemId() %>, 'decrease', this)">
                                        −
                                    </button>

                                    <span id="quantity-<%= item.getCartItemId() %>">
                                        <%= item.getQuantity() %>
                                    </span>

                                    <button type="button"
                                        onclick="updateQuantity(<%= item.getCartItemId() %>, 'increase', this)">
                                        +
                                    </button>

                                </div>

                                <h4>
                                    Subtotal: ₹<span
                                        id="subtotal-<%= item.getCartItemId() %>"><%= String.format("%.2f", itemTotal) %></span>
                                </h4>
                                <button type="button"
        class="remove-btn"
        onclick="removeCartItem(<%= item.getCartItemId() %>, this)">
    Remove
</button>

                            </div>

                        </div>

                    <% } %>

                </div>

                <div class="cart-summary" id="cart-summary">

                    <h2>
                        Grand Total: ₹<span id="grand-total"><%= String.format("%.2f", grandTotal) %></span>
                    </h2>
                    <button type="button" onclick="window.location.href = contextPath + '/checkout';">Proceed to Checkout</button>

                </div>

            </div>

        <% } %>

    </section>

    <script>

        const contextPath = "<%= request.getContextPath() %>";

        async function updateQuantity(cartItemId, action, button) {

            const itemElement =
                document.getElementById("cart-item-" + cartItemId);

            const buttons =
                itemElement.querySelectorAll(".quantity-controls button");

            // Prevent multiple clicks during request
            buttons.forEach(btn => btn.disabled = true);

            try {

                const formData = new URLSearchParams();

                formData.append("cartItemId", cartItemId);
                formData.append("action", action);

                const response = await fetch(
                    contextPath + "/update-cart",
                    {
                        method: "POST",
                        headers: {
                            "Content-Type":
                                "application/x-www-form-urlencoded"
                        },
                        body: formData.toString()
                    }
                );

                const result = await response.json();

                if (!response.ok || !result.success) {
                    throw new Error(result.message || "Update failed");
                }

                // Update cart count if the element exists
                const cartCountElement =
                    document.getElementById("cart-count");

                if (cartCountElement) {
                    cartCountElement.innerText = result.cartCount;
                }

                // Remove item if quantity becomes zero
                if (result.removed) {

                    itemElement.remove();

                    const remainingItems =
                        document.querySelectorAll(".cart-item");

                    if (remainingItems.length === 0) {

                        document.getElementById("cart-container").innerHTML =
                            '<div class="empty-cart">' +
                            '<h3>Your Cart is Empty!</h3>' +
                            '<p>Add some delicious food to your cart.</p>' +
                            '<br>' +
                            '<a href="' + contextPath + '/products">Explore Menu</a>' +
                            '</div>';
                    }

                } else {

                    // Update quantity
                    document.getElementById(
                        "quantity-" + cartItemId
                    ).innerText = result.quantity;

                    // Update item subtotal
                    document.getElementById(
                        "subtotal-" + cartItemId
                    ).innerText = Number(result.itemSubtotal).toFixed(2);
                }

                // Update grand total
                const grandTotalElement =
                    document.getElementById("grand-total");

                if (grandTotalElement) {
                    grandTotalElement.innerText =
                        Number(result.grandTotal).toFixed(2);
                }

            } catch (error) {

                alert("Unable to update cart. Please try again.");

            } finally {

                if (document.body.contains(itemElement)) {
                    buttons.forEach(btn => btn.disabled = false);
                }
            }
        }

        async function removeCartItem(cartItemId, button) {

            const itemElement =
                document.getElementById("cart-item-" + cartItemId);

            button.disabled = true;
            button.innerText = "Removing...";

            try {

                const formData = new URLSearchParams();
                formData.append("cartItemId", cartItemId);

                const response = await fetch(
                    contextPath + "/remove-from-cart",
                    {
                        method: "POST",
                        headers: {
                            "Content-Type":
                                "application/x-www-form-urlencoded"
                        },
                        body: formData.toString()
                    }
                );

                const result = await response.json();

                if (!response.ok || !result.success) {
                    throw new Error(result.message || "Unable to remove item");
                }

                // Remove the item from the page
                itemElement.remove();

                // Update grand total
                document.getElementById("grand-total").innerText =
                    Number(result.grandTotal).toFixed(2);

                // Update cart count
                const cartCountElement =
                    document.getElementById("cart-count");

                if (cartCountElement) {
                    cartCountElement.innerText = result.cartCount;
                }

                // Show empty cart if no products remain
                if (document.querySelectorAll(".cart-item").length === 0) {

                    document.getElementById("cart-container").innerHTML =
                        '<div class="empty-cart">' +
                        '<h3>Your Cart is Empty!</h3>' +
                        '<p>Add some delicious food to your cart.</p>' +
                        '<br>' +
                        '<a href="' + contextPath + '/products">Explore Menu</a>' +
                        '</div>';
                }

            } catch (error) {

                alert("Unable to remove item. Please try again.");
                button.disabled = false;
                button.innerText = "Remove";
            }
        }


    </script>

</body>
</html>
