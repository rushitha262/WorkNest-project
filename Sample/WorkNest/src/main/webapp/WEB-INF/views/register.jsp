<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>Register</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background-color: #eef2f7;
      margin: 0;
      padding: 0;
    }

    .header, .footer {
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

    .register-container {
      background-color: white;
      max-width: 400px;
      margin: 80px auto;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    h2 {
      text-align: center;
      color: #2c3e50;
    }

    label {
      display: block;
      margin-top: 10px;
      color: #34495e;
    }

    input, select {
      width: 100%;
      padding: 8px;
      margin-top: 5px;
      box-sizing: border-box;
      border: 1px solid #ccc;
      border-radius: 4px;
    }

    button {
      width: 100%;
      padding: 10px;
      margin-top: 20px;
      background-color: #3498db;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }

    button:hover {
      background-color: #2980b9;
    }

    .message {
      padding: 10px;
      margin-bottom: 10px;
      border-radius: 4px;
    }

    .message.error {
      background-color: #f8d7da;
      color: #721c24;
    }

    .message.success {
      background-color: #d4edda;
      color: #155724;
    }

    .login-link {
      text-align: center;
      margin-top: 15px;
    }
  </style>
</head>
<body>

<div class="header">
  <h1>WorkNest</h1>
  <nav>
    <a href="${pageContext.request.contextPath}/">Home</a>
    
    
  </nav>
</div>

<div class="register-container">
  <h2>Register</h2>

  <c:if test="${not empty error}">
    <p class="message error">${error}</p>
  </c:if>

  <c:if test="${not empty success}">
    <p class="message success">${success}</p>
  </c:if>

  <form action="${pageContext.request.contextPath}/register" method="post">
    <label>Username</label>
    <input name="username" required />

    <label>Password</label>
    <input type="password" name="password" required />

    <label>Role</label>
    <select name="role">
      <option value="USER">USER</option>
      <option value="ADMIN">ADMIN</option>
    </select>

    <button type="submit">Register</button>
  </form>

  <div class="login-link">
    <p><a href="${pageContext.request.contextPath}/login">Back to Login</a></p>
  </div>
</div>

<div class="footer">
  <p>&copy; 2025 My Project. All rights reserved.</p>
</div>

</body>
</html>