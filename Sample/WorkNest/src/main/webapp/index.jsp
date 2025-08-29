<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Welcome to WorkNest</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #eef2f7;
            margin: 0;
            padding: 0;
        }

        .header,.footer{
            background-color: #2c3e50;
            color: white;
            text-align: center;
            padding: 15px;
        }

        .header nav a {
            color: white;
            margin: 0 10px;
            text-decoration: none;
        }
       

        .container {
            max-width: 600px;
            margin: 80px auto;
            background-color: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            text-align: center;
        }

       
         h2 {
      text-align: center;
      color: #2c3e50;
      font-size: xx-large;
    }
        

       

        .btn {
            display: inline-block;
            padding: 10px 20px;
            margin: 10px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
        }

        .btn-login {
            background-color: #3498db;
            color: white;
        }

        .btn-login:hover {
            background-color: #2980b9;
        }

        .btn-register {
            background-color: #2ecc71;
            color: white;
        }

        .btn-register:hover {
            background-color: #27ae60;
        }
    </style>
</head>
<body>

<div class="header">
    <h1>WorkNest</h1>
    <nav>
      
      
        <a href="${pageContext.request.contextPath}/login">Login</a>
        <a href="${pageContext.request.contextPath}/register">Register</a>
    </nav>
</div>

<div class="container">
    <h2>Welcome to WorkNest</h2>
    
    
</div>

<div class="footer">
    <p>&copy; 2025 WorkNest. All rights reserved.</p>
</div>

</body>
</html>