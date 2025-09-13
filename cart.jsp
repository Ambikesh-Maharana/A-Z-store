<%@ include file="db.jsp" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map, java.util.HashMap" %>
<%@ page import="java.sql.*" %>
<%@ include file="navbar.jsp" %>


<%
    // Set character encoding
    request.setCharacterEncoding("UTF-8");

    // Get cart from session
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
    if (cart == null) {
        cart = new HashMap<>();
        session.setAttribute("cart", cart);
    }

    // Handle adding products to cart
    if (request.getParameter("add") != null) {
        int pid = Integer.parseInt(request.getParameter("add"));
        cart.put(pid, cart.getOrDefault(pid, 0) + 1);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Shopping Cart - A-Z Store</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 20px;
            color: #333;
        }
        .cart-container {
            max-width: 800px;
            margin: auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            animation: fadeIn 0.8s ease-in-out;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #2c3e50;
        }
        .cart-item {
            display: flex;
            justify-content: space-between;
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }
        .cart-item:last-child {
            border-bottom: none;
        }
        .cart-item span {
            font-size: 16px;
        }
        .cart-total {
            text-align: right;
            font-size: 18px;
            margin-top: 20px;
            font-weight: bold;
            color: #27ae60;
        }
        .checkout-btn {
            display: block;
            width: 220px;
            margin: 25px auto 0;
            text-align: center;
            padding: 14px;
            background: #e67e22;
            color: #fff;
            font-size: 16px;
            text-decoration: none;
            border-radius: 6px;
            transition: background 0.3s ease;
        }
        .checkout-btn:hover {
            background: #ca6416;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
<div class="cart-container">
    <h2>🛒 Your Shopping Cart</h2>
    <%
        double total = 0;
        if (conn != null) {
            for (int pid : cart.keySet()) {
                PreparedStatement ps = null;
                ResultSet rs = null;
                try {
                    ps = conn.prepareStatement("SELECT * FROM products WHERE id=?");
                    ps.setInt(1, pid);
                    rs = ps.executeQuery();
                    if (rs.next()) {
                        String name = rs.getString("name");
                        double price = rs.getDouble("price");
                        int qty = cart.get(pid);
                        total += price * qty;
    %>
    <div class="cart-item">
        <span><%= name %> (x<%= qty %>)</span>
        <span>₹<%= price * qty %></span>
    </div>
    <%
                    }
                } catch (Exception e) {
                    out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
                } finally {
                    if (rs != null) try { rs.close(); } catch(Exception e) {}
                    if (ps != null) try { ps.close(); } catch(Exception e) {}
                }
            }
        }
    %>
    <p class="cart-total">Total: ₹<%= total %></p>
    <a class="checkout-btn" href="checkout.jsp">Proceed to Checkout</a>
</div>

<%
    // Close connection at the end
    if (conn != null) try { conn.close(); } catch(Exception e) {}
%>
</body>
</html>
