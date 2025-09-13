<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Check if user is logged in
    boolean loggedIn = session.getAttribute("userId") != null;

    // Optional: get cart item count
    java.util.Map<Integer,Integer> cart = (java.util.Map<Integer,Integer>) session.getAttribute("cart");
    int cartCount = (cart != null) ? cart.size() : 0;
%>

<style>
    /* Navbar styling */
    .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background-color: #2c3e50;
        padding: 12px 40px;
        color: white;
        font-family: Arial, sans-serif;
    }
    .navbar .logo {
        font-size: 26px;
        font-weight: bold;
    }
    .navbar .nav-links a {
        color: white;
        text-decoration: none;
        margin: 0 12px;
        font-size: 16px;
        transition: color 0.3s;
    }
    .navbar .nav-links a:hover {
        color: #1abc9c;
    }
    @media (max-width: 600px) {
        .navbar {
            flex-direction: column;
            align-items: flex-start;
        }
        .navbar .nav-links {
            margin-top: 8px;
        }
    }
</style>

<div class="navbar">
    <div class="logo"><a href="index.jsp" style="color:white; text-decoration:none;">🛒 A-Z Store</a></div>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="products.jsp">Products</a>
        <a href="about.html">About</a>
        <a href="contact.html">Contact</a>
        <% if(loggedIn) { %>
            <a href="checkout.jsp">Checkout</a>
            <a href="logout.jsp">Logout</a>
        <% } else { %>
            <a href="register.jsp">Register</a>
            <a href="login.jsp">Login</a>
        <% } %>
        <a href="cart.jsp">Cart (<%=cartCount%>)</a>
    </div>
</div>
