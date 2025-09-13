<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp" %>
<%
    // Check if user is logged in
    boolean loggedIn = session.getAttribute("userId") != null;

    // Fetch products from DB
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM products");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>A-Z Store</title>
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background: #f4f6f8;
      color: #333;
    }

    /* Navbar */
    .navbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      background-color: #2c3e50;
      padding: 12px 40px;
      color: white;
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
      transition: 0.3s;
    }
    .navbar .nav-links a:hover {
      color: #1abc9c;
    }

    .hero {
      background: url("https://images.unsplash.com/photo-1542293787938-c9e299b8805f") no-repeat center/cover;
      height: 400px;
      display: flex;
      justify-content: center;
      align-items: center;
      text-align: center;
      color: white;
    }
    .hero h2 {
      font-size: 40px;
      margin: 0;
      background: rgba(0,0,0,0.5);
      padding: 20px;
      border-radius: 10px;
    }

    .container {
      width: 90%;
      margin: 40px auto;
      text-align: center;
    }
    .products {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
    }
    .product-card {
      background: white;
      border-radius: 10px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.1);
      padding: 15px;
      transition: transform 0.3s;
    }
    .product-card:hover {
      transform: translateY(-5px);
    }
    .product-card img {
      width: 100%;
      height: 200px;
      object-fit: cover;
      border-radius: 10px;
    }
    .product-card h3 {
      margin: 15px 0 10px;
    }
    .product-card p {
      color: #555;
    }
    .btn {
      display: inline-block;
      margin-top: 10px;
      padding: 10px 18px;
      background: #1abc9c;
      color: white;
      text-decoration: none;
      border-radius: 5px;
      transition: background 0.3s;
    }
    .btn:hover {
      background: #16a085;
    }
    footer {
      background: #2c3e50;
      color: white;
      text-align: center;
      padding: 15px;
      margin-top: 40px;
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <div class="navbar">
    <div class="logo">🛒 A-Z Store</div>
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
      <a href="cart.jsp">Cart</a>
    </div>
  </div>

  <!-- Hero Section -->
  <section class="hero">
    <h2>Welcome to A-Z Store – Your One Stop Shop!</h2>
  </section>

  <!-- Products Section -->
  <div class="container">
    <h2>Available Products</h2>
    <div class="products">
      <% while(rs.next()) {
            String img = "";
            switch(rs.getInt("id")) {
                case 1: img="laptop.jpg"; break;
                case 2: img="smartphone.jpg"; break;
                case 3: img="headphones.jpg"; break;
                case 4: img="keyboard.jpg"; break;
                case 5: img="mouse.jpg"; break;
                default: img="default.png";
            }
      %>
      <div class="product-card">
        <img src="images/<%=img%>" alt="<%=rs.getString("name")%>">
        <h3><%=rs.getString("name")%></h3>
        <p>Price: ₹<%=rs.getDouble("price")%></p>
        <a href="cart.jsp?add=<%=rs.getInt("id")%>" class="btn">Add to Cart</a>
      </div>
      <% } %>
    </div>
  </div>

  <footer>
    <p>© 2025 A-Z Store. All Rights Reserved.</p>
  </footer>

</body>
</html>
