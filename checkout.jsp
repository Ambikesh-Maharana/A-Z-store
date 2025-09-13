<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.Map" %>
<%@ include file="navbar.jsp" %>


<%
if (session.getAttribute("userId") == null) {
    response.sendRedirect("login.jsp");
    return;
}

Map<Integer,Integer> cart = (Map<Integer,Integer>) session.getAttribute("cart");
String message = "";
double total = 0;
int orderId = 0;

if (cart != null && !cart.isEmpty()) {
    int uid = (Integer) session.getAttribute("userId");
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        // Calculate total
        for (int pid : cart.keySet()) {
            ps = conn.prepareStatement("SELECT price FROM products WHERE id=?");
            ps.setInt(1, pid);
            rs = ps.executeQuery();
            if (rs.next()) total += rs.getDouble(1) * cart.get(pid);
            rs.close();
            ps.close();
        }

        // Insert order
        PreparedStatement orderPs = conn.prepareStatement(
            "INSERT INTO orders(user_id,total) VALUES(?,?)",
            Statement.RETURN_GENERATED_KEYS
        );
        orderPs.setInt(1, uid);
        orderPs.setDouble(2, total);
        orderPs.executeUpdate();

        ResultSet ors = orderPs.getGeneratedKeys();
        if (ors.next()) orderId = ors.getInt(1);
        ors.close();
        orderPs.close();

        // Insert order items
        for (int pid : cart.keySet()) {
            int qty = cart.get(pid);
            PreparedStatement itemPs = conn.prepareStatement(
                "INSERT INTO order_items(order_id,product_id,quantity) VALUES(?,?,?)"
            );
            itemPs.setInt(1, orderId);
            itemPs.setInt(2, pid);
            itemPs.setInt(3, qty);
            itemPs.executeUpdate();
            itemPs.close();
        }

        session.removeAttribute("cart");
        message = "✅ Order placed successfully! Order ID: " + orderId;

    } catch (Exception e) {
        message = "❌ Error placing order: " + e.getMessage();
    } finally {
        if (rs != null) try { rs.close(); } catch(Exception e) {}
        if (ps != null) try { ps.close(); } catch(Exception e) {}
        if (conn != null) try { conn.close(); } catch(Exception e) {}
    }
} else {
    message = "🛒 Your cart is empty.";
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Checkout - A-Z Store</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: #f4f6f8;
        margin: 0;
        padding: 0;
        color: #333;
    }
    .checkout-container {
        max-width: 700px;
        margin: 50px auto;
        background: #fff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.1);
        animation: fadeIn 0.8s ease-in-out;
        text-align: center;
    }
    h2 {
        margin-bottom: 20px;
        color: #2c3e50;
    }
    p {
        font-size: 18px;
        margin: 15px 0;
    }
    .total {
        font-weight: bold;
        font-size: 20px;
        color: #27ae60;
    }
    .back-btn {
        display: inline-block;
        margin-top: 20px;
        padding: 12px 25px;
        background: #3498db;
        color: #fff;
        text-decoration: none;
        border-radius: 6px;
        transition: background 0.3s ease;
    }
    .back-btn:hover {
        background: #217dbb;
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-10px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
<div class="checkout-container">
    <h2>Checkout</h2>
    <p><%= message %></p>
    <% if(orderId > 0) { %>
        <p class="total">Total Paid: ₹<%= total %></p>
    <% } %>
    <a class="back-btn" href="index.html">Continue Shopping</a>

</div>
</body>
</html>
