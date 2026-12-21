
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CraveCart | Food Delivered With Love</title>
    <link rel="icon" type="image/png"
      href="${pageContext.request.contextPath}/assets/images/favicon.png">
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

<header class="navbar">
    <a href="${pageContext.request.contextPath}/home" class="logo">
        Crave<span>Cart.</span>
    </a>

    <nav class="nav-links">
        <a href="${pageContext.request.contextPath}/home" class="active">Home</a>
        <a href="#categories">Categories</a>
        <a href="#products">Products</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
        <a href="${pageContext.request.contextPath}/my-orders">My Orders</a>
        <% if ("ADMIN".equals(session.getAttribute("userRole"))) { %>
        <a href="${pageContext.request.contextPath}/admin">Admin Dashboard</a>

<% } %>
    </nav>

    <div class="nav-actions">
        <a href="${pageContext.request.contextPath}/login.jsp" class="login-btn">Login</a>
        <a href="${pageContext.request.contextPath}/register.jsp" class="signup-btn">Sign Up</a>

        <a href="${pageContext.request.contextPath}/cart" class="cart-btn">
            Cart <span id="cart-count"><%= request.getAttribute("cartCount") != null
                ? request.getAttribute("cartCount") : 0 %></span>
        </a>
    </div>
</header>

<section class="hero">
    <div class="hero-content">
        <p class="hero-tag">WELCOME TO CRAVECART</p>
        <h1>Delicious Food,<br><span>Delivered With Love.</span></h1>
        <p class="hero-description">
            Explore amazing flavours from around the world.
            Your favourite food is just one click away.
        </p>
        <a href="#categories" class="primary-btn">
            Explore Food <span>→</span>
        </a>
    </div>

    <div class="hero-image">
        <img src="${pageContext.request.contextPath}/assets/images/hero-food.jpg"
            alt="Delicious food served fresh">
    </div>
</section>

<section class="categories section" id="categories">
    <div class="section-heading">
        <p>EXPLORE OUR MENU</p>
        <h2>Choose Your Cuisine</h2>
    </div>

    <div class="category-container">
        <a href="${pageContext.request.contextPath}/products?category=1"
            class="category-card indian">
            <div>
                <h3>Indian</h3>
                <p>Rich flavours and authentic taste</p>
                <span>Explore →</span>
            </div>
        </a>

        <a href="${pageContext.request.contextPath}/products?category=2"
            class="category-card japanese">
            <div>
                <h3>Japanese</h3>
                <p>Fresh, healthy and delicious</p>
                <span>Explore →</span>
            </div>
        </a>

        <a href="${pageContext.request.contextPath}/products?category=3"
            class="category-card italian">
            <div>
                <h3>Italian</h3>
                <p>Classic recipes and timeless taste</p>
                <span>Explore →</span>
            </div>
        </a>
    </div>
</section>

<section class="products section" id="products">
    <div class="section-heading">
        <p>MADE FOR YOUR CRAVINGS</p>
        <h2>Popular Dishes</h2>
    </div>

    <div class="filter-buttons">
        <button class="filter-btn active" onclick="filterFood('all', this)">All</button>
        <button class="filter-btn" onclick="filterFood('indian', this)">Indian</button>
        <button class="filter-btn" onclick="filterFood('japanese', this)">Japanese</button>
        <button class="filter-btn" onclick="filterFood('italian', this)">Italian</button>
    </div>

    <div class="product-container">

        <!-- INDIAN FOOD -->

        <div class="product-card" data-category="indian">
            <img src="${pageContext.request.contextPath}/assets/images/chicken-biryani.jpg" alt="Chicken Biryani">
            <div class="product-info">
                <h3>Chicken Biryani</h3>
                <p>Aromatic basmati rice with spicy chicken.</p>
                <div class="product-bottom">
                    <span>₹249</span>
                    <button type="button" class="add-cart-btn" data-product-id="1">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="indian">
            <img src="${pageContext.request.contextPath}/assets/images/butter-chicken.jpg" alt="Butter Chicken">
            <div class="product-info">
                <h3>Butter Chicken</h3>
                <p>Creamy tomato gravy with tender chicken.</p>
                <div class="product-bottom">
                    <span>₹279</span>
                    <button type="button" class="add-cart-btn" data-product-id="2">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="indian">
            <img src="${pageContext.request.contextPath}/assets/images/masala-dosa.jpg" alt="Masala Dosa">
            <div class="product-info">
                <h3>Masala Dosa</h3>
                <p>Crispy dosa with chutney and sambar.</p>
                <div class="product-bottom">
                    <span>₹99</span>
                    <button type="button" class="add-cart-btn" data-product-id="3">+ Add</button>
                </div>
            </div>
        </div>

        <!-- JAPANESE FOOD -->

        <div class="product-card" data-category="japanese">
            <img src="${pageContext.request.contextPath}/assets/images/chicken-ramen.jpg" alt="Chicken Ramen">
            <div class="product-info">
                <h3>Chicken Ramen</h3>
                <p>Japanese noodles in rich flavorful broth.</p>
                <div class="product-bottom">
                    <span>₹299</span>
                    <button type="button" class="add-cart-btn" data-product-id="13">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="japanese">
            <img src="${pageContext.request.contextPath}/assets/images/sushi.jpg" alt="Sushi Platter">
            <div class="product-info">
                <h3>Sushi Platter</h3>
                <p>Fresh Japanese rice rolls.</p>
                <div class="product-bottom">
                    <span>₹349</span>
                    <button type="button" class="add-cart-btn" data-product-id="14">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="japanese">
            <img src="${pageContext.request.contextPath}/assets/images/tempura.jpg" alt="Tempura">
            <div class="product-info">
                <h3>Tempura</h3>
                <p>Light and crispy Japanese fried bites.</p>
                <div class="product-bottom">
                    <span>₹229</span>
                    <button type="button" class="add-cart-btn" data-product-id="15">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="japanese">
            <img src="${pageContext.request.contextPath}/assets/images/takoyaki.jpg" alt="Yakisoba Noodles">
            <div class="product-info">
                <h3>Yakisoba Noodles</h3>
                <p>Japanese stir-fried noodles with delicious flavours.</p>
                <div class="product-bottom">
                    <span>₹249</span>
                    <button type="button" class="add-cart-btn" data-product-id="18">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="japanese">
            <img src="${pageContext.request.contextPath}/assets/images/gyoza.jpg" alt="Chicken Gyoza">
            <div class="product-info">
                <h3>Chicken Gyoza</h3>
                <p>Japanese dumplings with savoury chicken filling.</p>
                <div class="product-bottom">
                    <span>₹219</span>
                    <button type="button" class="add-cart-btn" data-product-id="19">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="japanese">
            <img src="${pageContext.request.contextPath}/assets/images/udon-noodles.jpg" alt="Miso Ramen">
            <div class="product-info">
                <h3>Miso Ramen</h3>
                <p>Japanese ramen in a rich miso broth.</p>
                <div class="product-bottom">
                    <span>₹269</span>
                    <button type="button" class="add-cart-btn" data-product-id="20">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="japanese">
            <img src="${pageContext.request.contextPath}/assets/images/chicken-teriyaki.jpg" alt="Chicken Teriyaki Bowl">
            <div class="product-info">
                <h3>Chicken Teriyaki Bowl</h3>
                <p>Grilled chicken glazed with teriyaki sauce.</p>
                <div class="product-bottom">
                    <span>₹289</span>
                    <button type="button" class="add-cart-btn" data-product-id="17">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="japanese">
            <img src="${pageContext.request.contextPath}/assets/images/chicken-katsu.jpg" alt="Chicken Katsu Curry">
            <div class="product-info">
                <h3>Chicken Katsu Curry</h3>
                <p>Crispy chicken served with Japanese curry.</p>
                <div class="product-bottom">
                    <span>₹329</span>
                    <button type="button" class="add-cart-btn" data-product-id="16">+ Add</button>
                </div>
            </div>
        </div>

        <!-- ITALIAN FOOD -->

        <div class="product-card" data-category="italian">
            <img src="${pageContext.request.contextPath}/assets/images/margherita-pizza.jpg" alt="Margherita Pizza">
            <div class="product-info">
                <h3>Margherita Pizza</h3>
                <p>Classic Italian pizza with cheese and tomato.</p>
                <div class="product-bottom">
                    <span>₹249</span>
                    <button type="button" class="add-cart-btn" data-product-id="4">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="italian">
            <img src="${pageContext.request.contextPath}/assets/images/alfredo-pasta.jpg" alt="Alfredo Pasta">
            <div class="product-info">
                <h3>Alfredo Pasta</h3>
                <p>Creamy white sauce pasta.</p>
                <div class="product-bottom">
                    <span>₹229</span>
                    <button type="button" class="add-cart-btn" data-product-id="5">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="italian">
            <img src="${pageContext.request.contextPath}/assets/images/lasagna.jpg" alt="Lasagna">
            <div class="product-info">
                <h3>Lasagna</h3>
                <p>Layered pasta with rich cheese and sauce.</p>
                <div class="product-bottom">
                    <span>₹319</span>
                    <button type="button" class="add-cart-btn" data-product-id="6">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="italian">
            <img src="${pageContext.request.contextPath}/assets/images/bruschetta.jpg" alt="Pepperoni Pizza">
            <div class="product-info">
                <h3>Pepperoni Pizza</h3>
                <p>Italian pizza topped with cheese and pepperoni.</p>
                <div class="product-bottom">
                    <span>₹349</span>
                    <button type="button" class="add-cart-btn" data-product-id="21">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="italian">
            <img src="${pageContext.request.contextPath}/assets/images/spaghetti.jpg" alt="Aglio e Olio">
            <div class="product-info">
                <h3>Aglio e Olio</h3>
                <p>Italian pasta with garlic and olive oil.</p>
                <div class="product-bottom">
                    <span>₹219</span>
                    <button type="button" class="add-cart-btn" data-product-id="22">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="italian">
            <img src="${pageContext.request.contextPath}/assets/images/ravioli.jpg" alt="Pesto Pasta">
            <div class="product-info">
                <h3>Pesto Pasta</h3>
                <p>Italian pasta tossed in fresh pesto sauce.</p>
                <div class="product-bottom">
                    <span>₹259</span>
                    <button type="button" class="add-cart-btn" data-product-id="23">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="italian">
            <img src="${pageContext.request.contextPath}/assets/images/garlic-bread.jpg" alt="Cheesy Garlic Bread">
            <div class="product-info">
                <h3>Cheesy Garlic Bread</h3>
                <p>Toasted bread with garlic and herbs.</p>
                <div class="product-bottom">
                    <span>₹149</span>
                    <button type="button" class="add-cart-btn" data-product-id="25">+ Add</button>
                </div>
            </div>
        </div>

        <div class="product-card" data-category="italian">
            <img src="${pageContext.request.contextPath}/assets/images/risotto.jpg" alt="Mushroom Risotto">
            <div class="product-info">
                <h3>Mushroom Risotto</h3>
                <p>Creamy rice cooked with mushrooms.</p>
                <div class="product-bottom">
                    <span>₹279</span>
                    <button type="button" class="add-cart-btn" data-product-id="24">+ Add</button>
                </div>
            </div>
        </div>

    </div>
</section>

<section class="about section" id="about">
    <h2>Why Choose CraveCart?</h2>
    <p>
        From authentic Indian flavours to Japanese delicacies
        and Italian classics, we bring your favourite dishes
        closer to you.
    </p>
</section>

<footer id="contact">
    <h2>Crave<span>Cart.</span></h2>
    <p>Good food. Great mood. Delivered.</p>
    <p>© 2026 CraveCart. All rights reserved.</p>
</footer>

<script>
    const contextPath = "${pageContext.request.contextPath}";

    document.querySelectorAll(".add-cart-btn").forEach(button => {
        button.addEventListener("click", async function () {

            const productId = this.dataset.productId;
            const originalText = this.innerText;

            this.disabled = true;
            this.innerText = "Adding...";

            try {
                const formData = new URLSearchParams();
                formData.append("productId", productId);

                const response = await fetch(contextPath + "/add-to-cart", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: formData.toString()
                });

                if (!response.ok) {
                    throw new Error("Unable to add product");
                }

                const result = await response.json();

                if (result.success) {
                    document.getElementById("cart-count").innerText =
                        result.cartCount;

                    this.innerText = "Added ✓";

                    setTimeout(() => {
                        this.innerText = originalText;
                    }, 1000);
                } else {
                    throw new Error(result.message || "Unable to add product");
                }

            } catch (error) {
                alert("Could not add this product. Please try again.");
                this.innerText = originalText;
            } finally {
                this.disabled = false;
            }
        });
    });
</script>

<script src="${pageContext.request.contextPath}/assets/js/script.js"></script>

</body>
</html>