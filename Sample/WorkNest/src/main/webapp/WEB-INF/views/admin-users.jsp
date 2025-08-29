<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>Manage Users</title>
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

    .container {
      max-width: 800px;
      margin: 60px auto;
      background-color: white;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    h2, h3 {
      text-align: center;
      color: #2c3e50;
    }

    a {
      color: #3498db;
      text-decoration: none;
    }

    a:hover {
      text-decoration: underline;
    }

    table {
      border-collapse: collapse;
      width: 100%;
      margin: 20px 0;
    }

    th, td {
      border: 1px solid #ccc;
      padding: 10px;
      text-align: center;
    }

    th {
      background-color: #f0f4f8;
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
      margin-top: 15px;
      padding: 10px 20px;
      background-color: #3498db;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }

    button:hover {
      background-color: #2980b9;
    }

    .error {
      color: #721c24;
      background-color: #f8d7da;
      padding: 10px;
      border-radius: 4px;
      margin-bottom: 10px;
    }

    .success {
      color: #155724;
      background-color: #d4edda;
      padding: 10px;
      border-radius: 4px;
      margin-bottom: 10px;
    }
  </style>
</head>
<body>

<div class="header">
  <h1>WrokNest</h1>
  <nav>
   
    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
  </nav>
</div>

<div class="container">
  <h2>Manage Users</h2>
  <p><a href="${pageContext.request.contextPath}/admin/dashboard">Back to Dashboard</a></p>

  <c:if test="${not empty error}">
    <p class="error">${error}</p>
  </c:if>
  <c:if test="${not empty successMessage}">
    <p class="success">${successMessage}</p>
  </c:if>

  <table>
    <tr>
      <th>ID</th>
      <th>Username</th>
      <th>Role</th>
      <th>Action</th>
    </tr>
    <c:forEach items="${users}" var="u">
      <tr>
        <td>${u.id}</td>
        <td>${u.username}</td>
        <td>${u.role}</td>
        <td>
          <form action="${pageContext.request.contextPath}/admin/users/${u.id}/delete" method="post" style="display:inline">
            <button type="submit" onclick="return confirm('Delete user?')">Delete</button>
          </form>
        </td>
      </tr>
    </c:forEach>
  </table>

  <h3>Add New User</h3>
  <form action="${pageContext.request.contextPath}/admin/users" method="post">
    <label>Username:</label>
    <input name="username" value="${newUser.username}" required />

    <label>Password:</label>
    <input type="password" name="password" required />

    <label>Role:</label>
    <select name="role">
      <option value="USER">USER</option>
      <option value="ADMIN">ADMIN</option>
    </select>

    <button type="submit">Add User</button>
  </form>
</div>

<div class="footer">
  <p>&copy; 2025 My Project. All rights reserved.</p>
</div>

</body>
</html>