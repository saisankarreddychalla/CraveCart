
// =============================
// CRAVECART - JAVASCRIPT
// =============================

// Cart count
let cartCount = 0;

// Add product to cart
function addToCart(productName, price) {

    cartCount++;

    // Update cart count on navbar
    document.getElementById("cart-count").innerText = cartCount;

    // Show confirmation
    alert(productName + " added to your cart!");

    console.log("Product: " + productName);
    console.log("Price: ₹" + price);
}

// Smooth scrolling
document.addEventListener("DOMContentLoaded", function () {

    const links = document.querySelectorAll('a[href^="#"]');

    links.forEach(function(link) {

        link.addEventListener("click", function(event) {

            const target = document.querySelector(this.getAttribute("href"));

            if (target) {
                event.preventDefault();

                target.scrollIntoView({
                    behavior: "smooth"
                });
            }
        });
    });

});

function filterFood(category, clickedButton) {

    const foodCards = document.querySelectorAll(".product-card");

    foodCards.forEach(function(card) {

        const foodCategory = (
            card.getAttribute("data-category") || ""
        ).trim().toLowerCase();

        if (category === "all" || foodCategory === category) {
            card.style.display = "";
        } else {
            card.style.display = "none";
        }
    });

    document.querySelectorAll(".filter-btn").forEach(function(button) {
        button.classList.remove("active");
    });

    clickedButton.classList.add("active");

    console.log("Selected category:", category);
    console.log("Visible dishes:",
        document.querySelectorAll(".product-card:not([style*='display: none'])").length
    );
}
