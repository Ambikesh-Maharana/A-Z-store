<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp" %>
<%@ include file="navbar.jsp" %>

<%
Statement st = conn.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM products");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Product Catalog - A-Z Store</title>
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background: #f5f6fa;
      color: #333;
      padding: 20px;
    }
    h2 {
      text-align: center;
      color: #2c3e50;
      margin-bottom: 30px;
    }
    .product-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
      gap: 20px;
      max-width: 1000px;
      margin: 0 auto;
    }
    .product-card {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      padding: 15px;
      text-align: center;
      transition: transform 0.3s ease;
    }
    .product-card:hover {
      transform: translateY(-5px);
    }
    .product-img {
      width: 150px;
      height: 150px;
      object-fit: cover;
      border-radius: 8px;
      margin-bottom: 10px;
    }
    .product-name {
      font-weight: bold;
      margin-bottom: 8px;
    }
    .product-price {
      color: #27ae60;
      font-weight: bold;
      margin-bottom: 12px;
    }
    .add-btn {
      padding: 8px 15px;
      background: #2ecc71;
      color: white;
      text-decoration: none;
      border-radius: 5px;
      transition: background 0.3s ease;
    }
    .add-btn:hover {
      background: #27ae60;
    }
    .cart-link {
      display: block;
      width: 200px;
      margin: 30px auto;
      text-align: center;
      padding: 12px;
      background: #e67e22;
      color: white;
      text-decoration: none;
      border-radius: 6px;
      transition: background 0.3s ease;
    }
    .cart-link:hover {
      background: #ca6416;
    }
  </style>
</head>
<body>
  <h2>🛒 Product Catalog</h2>
  <div class="product-grid">
    <% while(rs.next()) {
         String img = "";
         switch(rs.getInt("id")) {
             case 1: img = "laptop.jpg"; break;
             case 2: img = "smartphone.jpg"; break;
             case 3: img = "headphones.jpg"; break;
             case 4: img = "keyboard.jpg"; break;
             case 5: img = "mouse.jpg"; break;
             default: img = "default.png";
         }
    %>
    <div class="product-card">
      <img class="product-img" src="images/<%=img%>" alt="<%=rs.getString("name")%>">
      <div class="product-name"><%=rs.getString("name")%></div>
      <div class="product-price">₹<%=rs.getDouble("price")%></div>
      <a class="add-btn" href="cart.jsp?add=<%=rs.getInt("id")%>">Add to Cart</a>
    </div>
    <% } %>
  </div>
  <a class="cart-link" href="cart.jsp">View Cart</a>
</body>
</html>
