
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.cravecart.model.Product" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Our Menu | CraveCart</title>
<link rel="icon" type="image/png"
      href="${pageContext.request.contextPath}/assets/images/favicon.png">
<link rel="stylesheet"
    href="${pageContext.request.contextPath}/assets/css/style.css">

<style>
    .cart-count {
        background: #ff7043;
        color: white;
        padding: 3px 8px;
        border-radius: 50%;
        font-size: 12px;
        margin-left: 4px;
    }

    .add-cart-btn {
        background: #ff7043;
        color: white;
        border: none;
        padding: 11px 20px;
        border-radius: 6px;
        cursor: pointer;
    }

    .add-cart-btn:hover {
        background: #e85b30;
    }

    .add-cart-btn:disabled {
        opacity: 0.6;
        cursor: not-allowed;
    }

    .cart-message {
        margin-top: 10px;
        font-size: 14px;
        color: #4caf50;
    }

    .cart-error {
        color: #ff5252;
    }
</style>

</head>

<body>

<header>

    <h2>CraveCart</h2>

    <nav>
        <a href="${pageContext.request.contextPath}/index.jsp">
            Home
        </a>

        <a href="${pageContext.request.contextPath}/products">
            Menu
        </a>

        <a href="${pageContext.request.contextPath}/cart">
            My Cart <span id="cartCount" class="cart-count">0</span>
        </a>
    </nav>

</header>

<section class="products-section">

    <h1>Explore Our Menu</h1>

    <div class="product-container">

        <%
            List<Product> products =
                (List<Product>) request.getAttribute("products");

            if (products != null && !products.isEmpty()) {

                for (Product product : products) {
        %>

        <div class="product-card">

            <img
                src="<%= request.getContextPath() %>/<%= product.getImageUrl() %>"
                alt="<%= product.getProductName() %>"
                class="product-image">

            <h3><%= product.getProductName() %></h3>

            <p><%= product.getDescription() %></p>

            <h4>₹<%= product.getPrice() %></h4>

            <form class="add-cart-form"
                  action="<%= request.getContextPath() %>/add-to-cart"
                  method="post">

                <input
                    type="hidden"
                    name="productId"
                    value="<%= product.getProductId() %>">

                <button type="submit" class="add-cart-btn">
                    Add to Cart
                </button>

            </form>

            <p class="cart-message"></p>

        </div>

        <%
                }
            } else {
        %>

        <h3>No products available right now.</h3>

        <%
            }
        %>

    </div>

</section>

<script>

    const contextPath = "<%= request.getContextPath() %>";

    document.querySelectorAll(".add-cart-form").forEach(form => {

        form.addEventListener("submit", async function(event) {

            event.preventDefault();

            const button = form.querySelector(".add-cart-btn");
            const message = form.nextElementSibling;

            button.disabled = true;
            button.textContent = "Adding...";

            message.textContent = "";
            message.classList.remove("cart-error");

            try {
            	const formData = new FormData(form);

            	const response = await fetch(
            	    contextPath + "/add-to-cart",
            	    {
            	        method: "POST",
            	        headers: {
            	            "Content-Type": "application/x-www-form-urlencoded"
            	        },
            	        body: new URLSearchParams(formData)
            	    }
            	);

                if (!response.ok) {
                    throw new Error("Unable to add product");
                }

                const result = await response.json();

                if (result.success) {

                    document.getElementById("cartCount").textContent =
                        result.cartCount;

                    message.textContent = "Added to cart successfully!";

                    button.textContent = "Added ✓";

                } else {

                    throw new Error("Product could not be added");

                }

            } catch (error) {

                message.textContent = "Unable to add product. Please try again.";
                message.classList.add("cart-error");

                button.textContent = "Add to Cart";

            } finally {

                button.disabled = false;

            }

        });

    });

</script>

</body>
</html>