<%@ include file="db.jsp" %>
<%
if(request.getParameter("submit")!=null){
   String name=request.getParameter("name");
   String email=request.getParameter("email");
   String pass=request.getParameter("password");

   PreparedStatement ps=conn.prepareStatement("INSERT INTO users(name,email,password) VALUES(?,?,?)");
   ps.setString(1,name);
   ps.setString(2,email);
   ps.setString(3,pass);
   ps.executeUpdate();
   out.println("<p style='color:green; text-align:center;'>Registered Successfully! <a href='login.jsp'>Login</a></p>");
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Registration - A-Z Store</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: Arial, sans-serif;
      background: linear-gradient(120deg, #8e44ad, #3498db);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
    }
    .register-container {
      background: #fff;
      padding: 40px;
      border-radius: 10px;
      box-shadow: 0 6px 15px rgba(0,0,0,0.2);
      width: 380px;
      text-align: center;
    }
    .register-container h2 {
      margin-bottom: 25px;
      color: #2c3e50;
    }
    .register-container input[type="text"],
    .register-container input[type="email"],
    .register-container input[type="password"] {
      width: 90%;
      padding: 12px;
      margin: 10px 0;
      border: 1px solid #ccc;
      border-radius: 5px;
      outline: none;
      font-size: 14px;
    }
    .register-container input[type="submit"] {
      width: 100%;
      padding: 12px;
      margin-top: 15px;
      background: #8e44ad;
      color: white;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      font-size: 16px;
      transition: 0.3s;
    }
    .register-container input[type="submit"]:hover {
      background: #732d91;
    }
    .register-container p {
      margin-top: 15px;
      font-size: 14px;
    }
    .register-container a {
      color: #8e44ad;
      text-decoration: none;
    }
    .register-container a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <div class="register-container">
    <h2>Create an Account</h2>
    <form method="post">
      <input type="text" name="name" placeholder="Enter your name" required><br>
      <input type="email" name="email" placeholder="Enter your email" required><br>
      <input type="password" name="password" placeholder="Enter your password" required><br>
      <input type="submit" name="submit" value="Register">
    </form>
    <p>Already have an account? <a href="login.jsp">Login here</a></p>
  </div>
</body>
</html>
