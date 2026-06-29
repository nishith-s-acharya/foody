<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.instafood.model.OrderTable" %>
<%@ page import="com.instafood.model.OrderItem" %>
<%@ page import="com.instafood.model.Menu" %>
<%@ page import="com.instafood.model.Restaurant" %>
<%@ page import="com.instafood.daoimpl.OrderItemDAOImpl" %>
<%@ page import="com.instafood.daoimpl.MenuDAOImpl" %>
<%@ page import="com.instafood.daoimpl.RestaurantDAOImpl" %>
<%
List<OrderTable> userOrders = (List<OrderTable>) request.getAttribute("userOrders");
OrderItemDAOImpl orderItemDAO = (OrderItemDAOImpl) request.getAttribute("orderItemDAO");
MenuDAOImpl menuDAO = (MenuDAOImpl) request.getAttribute("menuDAO");
RestaurantDAOImpl restaurantDAO = (RestaurantDAOImpl) request.getAttribute("restaurantDAO");
SimpleDateFormat dateFormat = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - Tapify Food</title>
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Main Style Sheet -->
    <style>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&family=Outfit:wght@400;500;600;700;800&display=swap');

:root {
    /* Color Palette */
    --bg-primary: #120f0d;
    --bg-secondary: #1c1815;
    --bg-tertiary: #25201b;
    --accent-orange: #fc8019;
    --accent-yellow: #ff9f00;
    --text-primary: #ffffff;
    --text-secondary: #a89f95;
    --text-muted: #72685e;
    --border-color: #2c241e;
    --border-hover: #3d3229;
    --glow-orange: rgba(252, 128, 25, 0.25);
    --glow-yellow: rgba(255, 159, 0, 0.3);
    
    /* Fonts */
    --font-heading: 'Outfit', sans-serif;
    --font-body: 'Inter', sans-serif;
    
    /* Transitions */
    --transition-fast: 0.2s ease;
    --transition-medium: 0.3s ease;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background-color: var(--bg-primary);
    color: var(--text-primary);
    font-family: var(--font-body);
    line-height: 1.6;
    overflow-x: hidden;
}

/* Custom Scrollbar */
::-webkit-scrollbar {
    width: 8px;
}
::-webkit-scrollbar-track {
    background: var(--bg-primary);
}
::-webkit-scrollbar-thumb {
    background: var(--border-color);
    border-radius: 4px;
}
::-webkit-scrollbar-thumb:hover {
    background: var(--border-hover);
}

a {
    color: inherit;
    text-decoration: none;
    transition: var(--transition-fast);
}

/* Header/Navbar */
header {
    background-color: rgba(18, 15, 13, 0.95);
    backdrop-filter: blur(10px);
    border-bottom: 1px solid var(--border-color);
    position: sticky;
    top: 0;
    z-index: 1000;
}

.nav-container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 1.2rem 2rem;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo-section {
    display: flex;
    align-items: center;
    gap: 0.6rem;
    font-family: var(--font-heading);
    font-size: 1.5rem;
    font-weight: 700;
    color: var(--accent-yellow);
}

.logo-icon {
    color: var(--accent-yellow);
    animation: pulse 2s infinite;
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 2rem;
    list-style: none;
}

.nav-links li a {
    font-size: 0.95rem;
    font-weight: 500;
    color: var(--text-secondary);
}

.nav-links li a:hover,
.nav-links li a.active {
    color: var(--accent-yellow);
}

.cart-icon-container {
    position: relative;
    display: flex;
    align-items: center;
    gap: 0.4rem;
}

.cart-badge {
    background-color: var(--accent-orange);
    color: white;
    font-size: 0.75rem;
    font-weight: 600;
    padding: 0.1rem 0.4rem;
    border-radius: 10px;
    position: absolute;
    top: -8px;
    right: -10px;
}

/* Buttons */
.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 0.5rem;
    font-family: var(--font-heading);
    font-weight: 600;
    padding: 0.8rem 1.8rem;
    border-radius: 8px;
    cursor: pointer;
    transition: all var(--transition-fast);
    border: none;
    outline: none;
}

.btn-primary {
    background-color: var(--accent-yellow);
    color: var(--bg-primary);
    box-shadow: 0 0 15px var(--glow-yellow);
}

.btn-primary:hover {
    background-color: #ffb300;
    transform: translateY(-2px);
    box-shadow: 0 0 22px var(--glow-yellow);
}

.btn-outline {
    background-color: transparent;
    color: var(--text-primary);
    border: 1px solid var(--border-color);
}

.btn-outline:hover {
    border-color: var(--accent-yellow);
    color: var(--accent-yellow);
    transform: translateY(-2px);
}

.btn-orange {
    background-color: var(--accent-orange);
    color: white;
    box-shadow: 0 0 15px var(--glow-orange);
}

.btn-orange:hover {
    background-color: #ff9133;
    transform: translateY(-2px);
    box-shadow: 0 0 22px var(--glow-orange);
}

/* Responsive Grid layouts */
.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 2rem;
}

/* Footer Section */
footer {
    background-color: #0d0a08;
    border-top: 1px solid var(--border-color);
    padding: 3rem 2rem;
    margin-top: 4rem;
    color: var(--text-secondary);
}

.footer-container {
    max-width: 1200px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 2rem;
}

.footer-col h4 {
    font-family: var(--font-heading);
    color: var(--text-primary);
    margin-bottom: 1.2rem;
    font-size: 1.1rem;
}

.footer-col ul {
    list-style: none;
}

.footer-col ul li {
    margin-bottom: 0.6rem;
}

.footer-col ul li a:hover {
    color: var(--accent-orange);
}

.footer-bottom {
    text-align: center;
    margin-top: 3rem;
    padding-top: 1.5rem;
    border-top: 1px solid var(--border-color);
    font-size: 0.85rem;
    color: var(--text-muted);
}

/* Animations */
@keyframes pulse {
    0% { transform: scale(1); }
    50% { transform: scale(1.1); text-shadow: 0 0 10px rgba(255, 159, 0, 0.6); }
    100% { transform: scale(1); }
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(10px); }
    to { opacity: 1; transform: translateY(0); }
}

.fade-in {
    animation: fadeIn 0.4s ease-out forwards;
}

/* ===== ORDER HISTORY PAGE SPECIFIC STYLES ===== */

.orders-page-title {
    display: flex;
    align-items: center;
    gap: 0.8rem;
    font-family: var(--font-heading);
    font-size: 1.8rem;
    font-weight: 800;
    margin-bottom: 2rem;
    padding-bottom: 1.2rem;
    border-bottom: 1px solid var(--border-color);
}

.orders-page-title i {
    color: var(--accent-orange);
}

/* Order Card */
.order-card {
    background-color: var(--bg-secondary);
    border: 1px solid var(--border-color);
    border-radius: 16px;
    padding: 1.8rem;
    margin-bottom: 1.5rem;
    transition: all var(--transition-medium);
    animation: fadeIn 0.4s ease-out;
}

.order-card:hover {
    border-color: var(--border-hover);
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.4);
}

.order-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    margin-bottom: 1.2rem;
    flex-wrap: wrap;
    gap: 0.8rem;
}

.order-header-left {
    display: flex;
    flex-direction: column;
    gap: 0.3rem;
}

.order-id {
    font-family: var(--font-heading);
    font-size: 1.1rem;
    font-weight: 700;
    color: var(--accent-yellow);
}

.order-date {
    font-size: 0.85rem;
    color: var(--text-muted);
}

.order-restaurant-name {
    font-size: 0.95rem;
    font-weight: 600;
    color: var(--text-secondary);
    display: flex;
    align-items: center;
    gap: 0.4rem;
}

.order-restaurant-name i {
    color: var(--accent-orange);
    font-size: 0.85rem;
}

.order-status {
    display: inline-flex;
    align-items: center;
    gap: 0.3rem;
    padding: 0.3rem 0.9rem;
    border-radius: 20px;
    font-size: 0.8rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.order-status.confirmed {
    background-color: rgba(27, 138, 90, 0.15);
    color: #4caf50;
    border: 1px solid rgba(76, 175, 80, 0.3);
}

.order-status.pending {
    background-color: rgba(255, 159, 0, 0.15);
    color: var(--accent-yellow);
    border: 1px solid rgba(255, 159, 0, 0.3);
}

.order-status.delivered {
    background-color: rgba(33, 150, 243, 0.15);
    color: #42a5f5;
    border: 1px solid rgba(66, 165, 245, 0.3);
}

.order-status.cancelled {
    background-color: rgba(198, 40, 40, 0.15);
    color: #ef5350;
    border: 1px solid rgba(239, 83, 80, 0.3);
}

/* Order Items List */
.order-items-list {
    border-top: 1px solid var(--border-color);
    padding-top: 1rem;
    margin-top: 0.5rem;
}

.order-item-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0.6rem 0;
    border-bottom: 1px dashed rgba(44, 36, 30, 0.6);
}

.order-item-row:last-child {
    border-bottom: none;
}

.order-item-info {
    display: flex;
    align-items: center;
    gap: 0.6rem;
}

.item-qty-badge {
    background-color: var(--bg-tertiary);
    border: 1px solid var(--border-color);
    color: var(--accent-orange);
    font-weight: 700;
    font-size: 0.8rem;
    width: 28px;
    height: 28px;
    border-radius: 6px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.order-item-name {
    font-size: 0.95rem;
    font-weight: 500;
    color: var(--text-primary);
}

.order-item-price {
    font-size: 0.95rem;
    font-weight: 600;
    color: var(--text-secondary);
}

/* Order Footer */
.order-footer {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 1rem;
    padding-top: 1rem;
    border-top: 1px solid var(--border-color);
    flex-wrap: wrap;
    gap: 0.8rem;
}

.order-payment-info {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    font-size: 0.85rem;
    color: var(--text-muted);
}

.order-payment-info i {
    color: var(--accent-orange);
}

.order-total {
    font-family: var(--font-heading);
    font-size: 1.2rem;
    font-weight: 700;
    color: var(--text-primary);
}

.order-total span {
    color: var(--accent-orange);
}

/* Empty Orders State */
.empty-orders-container {
    text-align: center;
    padding: 5rem 2rem;
    background-color: var(--bg-secondary);
    border: 1px dashed var(--border-color);
    border-radius: 20px;
    animation: fadeIn 0.4s ease-out;
    max-width: 600px;
    margin: 2rem auto;
}

.empty-orders-icon {
    font-size: 4rem;
    color: var(--text-muted);
    margin-bottom: 1.5rem;
}

.empty-orders-container h3 {
    font-family: var(--font-heading);
    font-size: 1.6rem;
    font-weight: 700;
    margin-bottom: 0.6rem;
}

.empty-orders-container p {
    color: var(--text-secondary);
    font-size: 0.95rem;
    margin-bottom: 2rem;
}

/* Responsive */
@media (max-width: 768px) {
    .nav-container {
        padding: 1rem 1.2rem;
        gap: 0.5rem;
    }
    .nav-links {
        gap: 1.2rem;
    }
    .nav-links li a span,
    .nav-links li a .dynamic-auth-text {
        display: none !important;
    }
    .nav-links li a i,
    .nav-links li a svg {
        font-size: 1.25rem;
        display: inline-block;
    }
    .cart-icon-container {
        gap: 0;
    }
    .cart-badge {
        top: -6px;
        right: -8px;
    }
    .order-header {
        flex-direction: column;
    }
    .order-footer {
        flex-direction: column;
        align-items: flex-start;
    }
}

@media (max-width: 480px) {
    .orders-page-title {
        font-size: 1.4rem;
    }
    .order-card {
        padding: 1.2rem;
    }
}

/* User Profile Badge Styling */
.user-badge-item {
    display: flex;
    align-items: center;
}

.user-badge {
    background: var(--bg-tertiary);
    border: 1px solid var(--border-color);
    color: var(--text-primary);
    padding: 0.4rem 0.9rem;
    border-radius: 20px;
    display: flex;
    align-items: center;
    gap: 0.5rem;
    font-family: var(--font-heading);
    font-size: 0.9rem;
    font-weight: 600;
}

.user-avatar {
    width: 24px;
    height: 24px;
    border-radius: 50%;
    background-color: var(--accent-orange);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 0.8rem;
    font-weight: 700;
}

.logout-link {
    color: #ef5350 !important;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 0.4rem;
    transition: all var(--transition-fast);
}

.logout-link:hover {
    color: #ef9a9a !important;
    text-shadow: 0 0 10px rgba(239, 83, 80, 0.3);
}
    </style>
</head>
<body>
    <%
    com.instafood.model.User loggedUser = (com.instafood.model.User) session.getAttribute("user");
    if (loggedUser != null) {
    %>
    <script>
        localStorage.setItem('tapify_user', JSON.stringify({
            userName: "<%= loggedUser.getUserName().replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r") %>",
            email: "<%= loggedUser.getEmail() %>",
            address: "<%= loggedUser.getAddress().replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r") %>",
            role: "<%= loggedUser.getRole() %>"
        }));
    </script>
    <%
    } else {
    %>
    <script>
        localStorage.removeItem('tapify_user');
    </script>
    <%
    }
    %>

    <!-- Sticky Header -->
    <header>
        <div class="nav-container">
            <a href="home.html" class="logo-section">
                <i class="fa-solid fa-bolt logo-icon"></i>
                <span>Tapify Food</span>
            </a>
            
            <ul class="nav-links">
                <li><a href="home.html"><i class="fa-solid fa-house"></i> <span>Home</span></a></li>
                <li><a href="home"><i class="fa-solid fa-utensils"></i> <span>Restaurants</span></a></li>
                <li><a href="orders" class="active"><i class="fa-solid fa-clock-rotate-left"></i> <span>My Orders</span></a></li>
                <li class="cart-nav-item">
                    <a href="cart.html" class="cart-icon-container">
                        <i class="fa-solid fa-bag-shopping"></i>
                        <span>Cart</span>
                        <span class="cart-badge" style="display: none;">0</span>
                    </a>
                </li>
            </ul>
        </div>
    </header>

    <!-- Main Content -->
    <main class="container">
        <div class="orders-page-title">
            <i class="fa-solid fa-clock-rotate-left"></i>
            <span>My Orders</span>
        </div>

        <%
        if (userOrders != null && !userOrders.isEmpty()) {
            for (OrderTable order : userOrders) {
                // Fetch restaurant name
                Restaurant rest = restaurantDAO.getRestaurantById(order.getRestaurantId());
                String restaurantName = (rest != null) ? rest.getName() : "Unknown Restaurant";
                
                // Fetch order items
                List<OrderItem> items = orderItemDAO.getOrderItemsByOrderId(order.getOrderId());
                
                // Determine status CSS class
                String status = order.getStatus();
                String statusClass = "confirmed";
                if ("Pending".equalsIgnoreCase(status)) statusClass = "pending";
                else if ("Delivered".equalsIgnoreCase(status)) statusClass = "delivered";
                else if ("Cancelled".equalsIgnoreCase(status)) statusClass = "cancelled";
        %>
        <div class="order-card">
            <!-- Order Header -->
            <div class="order-header">
                <div class="order-header-left">
                    <span class="order-id">Order #TAP-<%= order.getOrderId() %></span>
                    <span class="order-date"><%= dateFormat.format(order.getOrderDate()) %></span>
                    <span class="order-restaurant-name">
                        <i class="fa-solid fa-store"></i> <%= restaurantName %>
                    </span>
                </div>
                <span class="order-status <%= statusClass %>">
                    <i class="fa-solid fa-circle" style="font-size: 0.5rem;"></i>
                    <%= status %>
                </span>
            </div>

            <!-- Order Items -->
            <div class="order-items-list">
                <%
                for (OrderItem item : items) {
                    Menu menuItem = menuDAO.getMenuById(item.getMenuId());
                    String itemName = (menuItem != null) ? menuItem.getItemName() : "Item #" + item.getMenuId();
                %>
                <div class="order-item-row">
                    <div class="order-item-info">
                        <span class="item-qty-badge"><%= item.getQuantity() %>x</span>
                        <span class="order-item-name"><%= itemName %></span>
                    </div>
                    <span class="order-item-price">₹<%= String.format("%.0f", item.getItemTotal()) %></span>
                </div>
                <%
                }
                %>
            </div>

            <!-- Order Footer -->
            <div class="order-footer">
                <div class="order-payment-info">
                    <i class="fa-solid fa-credit-card"></i>
                    <span><%= order.getPaymentMethod() %></span>
                </div>
                <div class="order-total">
                    Total: <span>₹<%= String.format("%.0f", order.getTotalAmount()) %></span>
                </div>
            </div>
        </div>
        <%
            }
        } else {
        %>
        <div class="empty-orders-container">
            <i class="fa-solid fa-receipt empty-orders-icon"></i>
            <h3>No orders yet</h3>
            <p>You haven't placed any orders yet. Explore restaurants and order something delicious!</p>
            <a href="home" class="btn btn-orange">
                <i class="fa-solid fa-utensils"></i> Explore Restaurants
            </a>
        </div>
        <%
        }
        %>
    </main>

    <!-- Footer -->
    <footer>
        <div class="footer-container">
            <div class="footer-col">
                <h4>Tapify Food</h4>
                <p style="font-size: 0.9rem; margin-top: 0.5rem;">Fastest street food and gourmet delivery at your fingertips.</p>
            </div>
            <div class="footer-col">
                <h4>About Us</h4>
                <ul>
                    <li><a href="#">Our Story</a></li>
                    <li><a href="#">Careers</a></li>
                    <li><a href="#">Blog</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4>Contact</h4>
                <ul>
                    <li><a href="#">Help & Support</a></li>
                    <li><a href="#">Partner with us</a></li>
                    <li><a href="#">Ride with us</a></li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; 2026 Tapify Food. All rights reserved.</p>
        </div>
    </footer>

    <!-- Global Helpers -->
    <script>
// Global Utilities for Tapify Food

// Format Currency
function formatPrice(amount) {
    return new Intl.NumberFormat('en-IN', {
        style: 'currency',
        currency: 'INR',
        minimumFractionDigits: 0
    }).format(amount);
}

// User Session Management
const SessionManager = {
    getUser() {
        const user = localStorage.getItem('tapify_user');
        return user ? JSON.parse(user) : null;
    },
    
    setUser(user) {
        localStorage.setItem('tapify_user', JSON.stringify(user));
        this.updateHeaderUser();
    },
    
    logout() {
        localStorage.removeItem('tapify_user');
        window.location.href = 'logout';
    },
    
    updateHeaderUser() {
        const user = this.getUser();
        const navLinks = document.querySelector('.nav-links');
        if (!navLinks) return;
        
        // Remove existing dynamic nodes (like Profile or Login links)
        const dynamicNodes = navLinks.querySelectorAll('.dynamic-auth');
        dynamicNodes.forEach(node => node.remove());
        
        if (user) {
            // Logged in: Add Profile Badge and Logout Link
            const badgeLi = document.createElement('li');
            badgeLi.className = 'dynamic-auth user-badge-item';
            
            // Get user initials for avatar
            const initials = user.userName ? user.userName.split(' ').map(n => n[0]).join('').substring(0, 2).toUpperCase() : 'U';
            
            badgeLi.innerHTML = `
                <div class="user-badge">
                    <div class="user-avatar">${initials}</div>
                    <span class="user-name">Hi, ${user.userName.split(' ')[0]}</span>
                </div>
            `;
            
            const logoutLi = document.createElement('li');
            logoutLi.className = 'dynamic-auth';
            logoutLi.innerHTML = `<a href="#" id="logout-btn" class="logout-link"><i class="fas fa-sign-out-alt"></i> Logout</a>`;
            
            // Insert before cart if cart exists
            const cartItem = navLinks.querySelector('.cart-nav-item');
            if (cartItem) {
                navLinks.insertBefore(badgeLi, cartItem);
                navLinks.insertBefore(logoutLi, cartItem);
            } else {
                navLinks.appendChild(badgeLi);
                navLinks.appendChild(logoutLi);
            }
            
            // Bind logout
            document.getElementById('logout-btn')?.addEventListener('click', (e) => {
                e.preventDefault();
                this.logout();
            });
        } else {
            // Not logged in: Add Login / Register links
            const loginLi = document.createElement('li');
            loginLi.className = 'dynamic-auth';
            loginLi.innerHTML = `<a href="login.html"><i class="fas fa-sign-in-alt"></i> <span class="dynamic-auth-text">Login</span></a>`;
            
            const registerLi = document.createElement('li');
            registerLi.className = 'dynamic-auth';
            registerLi.innerHTML = `<a href="register.html" class="btn btn-outline" style="padding: 0.4rem 1rem; font-size: 0.9rem;"><i class="fas fa-user-plus"></i> <span class="dynamic-auth-text">Register</span></a>`;
            
            // Insert
            const cartItem = navLinks.querySelector('.cart-nav-item');
            if (cartItem) {
                navLinks.insertBefore(loginLi, cartItem);
                navLinks.insertBefore(registerLi, cartItem);
            } else {
                navLinks.appendChild(loginLi);
                navLinks.appendChild(registerLi);
            }
        }
    }
};

// Cart Management (Persisted in LocalStorage)
const CartManager = {
    getCart() {
        const cart = localStorage.getItem('tapify_cart');
        return cart ? JSON.parse(cart) : { restaurantId: null, items: [] };
    },
    
    saveCart(cart) {
        localStorage.setItem('tapify_cart', JSON.stringify(cart));
        this.updateCartBadge();
        
        // Dispatch custom event for pages to listen to
        window.dispatchEvent(new CustomEvent('cartUpdated', { detail: cart }));
    },
    
    addItem(restaurantId, menuItem, quantity = 1) {
        const cart = this.getCart();
        
        if (cart.restaurantId && cart.restaurantId !== restaurantId && cart.items.length > 0) {
            if (confirm("Your cart contains dishes from another restaurant. Do you want to clear your cart and add this dish instead?")) {
                cart.restaurantId = restaurantId;
                cart.items = [];
            } else {
                return false;
            }
        }
        
        if (!cart.restaurantId) {
            cart.restaurantId = restaurantId;
        }
        
        const existingItem = cart.items.find(item => item.menuId === menuItem.menuId);
        if (existingItem) {
            existingItem.quantity += quantity;
        } else {
            cart.items.push({
                menuId: menuItem.menuId,
                itemName: menuItem.itemName,
                price: menuItem.price,
                imagePath: menuItem.imagePath,
                quantity: quantity
            });
        }
        
        this.saveCart(cart);
        return true;
    },
    
    updateQuantity(menuId, quantity) {
        const cart = this.getCart();
        const existingItem = cart.items.find(item => item.menuId === menuId);
        
        if (existingItem) {
            existingItem.quantity = quantity;
            if (existingItem.quantity <= 0) {
                cart.items = cart.items.filter(item => item.menuId !== menuId);
            }
        }
        
        if (cart.items.length === 0) {
            cart.restaurantId = null;
        }
        
        this.saveCart(cart);
    },
    
    clearCart() {
        this.saveCart({ restaurantId: null, items: [] });
    },
    
    updateCartBadge() {
        const cart = this.getCart();
        const totalItems = cart.items.reduce((sum, item) => sum + item.quantity, 0);
        
        const badge = document.querySelector('.cart-badge');
        if (badge) {
            badge.textContent = totalItems;
            badge.style.display = totalItems > 0 ? 'inline-block' : 'none';
        }
    }
};

// Initialize common behaviors
document.addEventListener('DOMContentLoaded', () => {
    SessionManager.updateHeaderUser();
    CartManager.updateCartBadge();
    
    // Smooth scroll navigation hooks
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            const href = this.getAttribute('href');
            if (href === '#') return;
            const target = document.querySelector(href);
            if (target) {
                e.preventDefault();
                target.scrollIntoView({
                    behavior: 'smooth'
                });
            }
        });
    });
});

</script>
</body>
</html>
