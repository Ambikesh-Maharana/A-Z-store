<%@ include file="db.jsp" %>
<%@ include file="navbar.jsp" %>

<%
if(request.getParameter("submit")!=null){
   String email=request.getParameter("email");
   String pass=request.getParameter("password");

   PreparedStatement ps=conn.prepareStatement("SELECT * FROM users WHERE email=? AND password=?");
   ps.setString(1,email);
   ps.setString(2,pass);
   ResultSet rs=ps.executeQuery();
   if(rs.next()){
     session.setAttribute("userId", rs.getInt("id"));
     response.sendRedirect("products.jsp");
   } else {
     out.println("<p style='color:red; text-align:center;'>Invalid login</p>");
   }
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Login - A-Z Store</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: Arial, sans-serif;
      background: linear-gradient(120deg, #3498db, #8e44ad);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
    }
    .login-container {
      background: #fff;
      padding: 40px;
      border-radius: 10px;
      box-shadow: 0 6px 15px rgba(0,0,0,0.2);
      width: 350px;
      text-align: center;
    }
    .login-container h2 {
      margin-bottom: 25px;
      color: #2c3e50;
    }
    .login-container input[type="email"],
    .login-container input[type="password"] {
      width: 90%;
      padding: 12px;
      margin: 10px 0;
      border: 1px solid #ccc;
      border-radius: 5px;
      outline: none;
      font-size: 14px;
    }
    .login-container input[type="submit"] {
      width: 100%;
      padding: 12px;
      margin-top: 15px;
      background: #3498db;
      color: white;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      font-size: 16px;
      transition: 0.3s;
    }
    .login-container input[type="submit"]:hover {
      background: #2980b9;
    }
    .login-container p {
      margin-top: 15px;
      font-size: 14px;
    }
    .login-container a {
      color: #3498db;
      text-decoration: none;
    }
    .login-container a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <div class="login-container">
    <h2>User Login</h2>
    <form method="post">
      <input type="email" name="email" placeholder="Enter your email" required><br>
      <input type="password" name="password" placeholder="Enter your password" required><br>
      <input type="submit" name="submit" value="Login">
    </form>
    <p>Don't have an account? <a href="register.jsp">Register here</a></p>
  </div>
</body>
</html>
