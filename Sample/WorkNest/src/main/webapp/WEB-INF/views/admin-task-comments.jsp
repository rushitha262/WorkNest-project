<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>Task Comments</title>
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

    h2 {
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
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
    }

    th {
      background-color: #f0f4f8;
      color: #2c3e50;
      padding: 10px;
      border: 1px solid #ccc;
    }

    td {
      padding: 8px;
      border: 1px solid #ccc;
      text-align: center;
    }
  </style>
</head>
<body>

<div class="header">
  <h1>WorkNest</h1>
  <nav>
    
    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
  </nav>
</div>

<div class="container">
  <h2>Task Comments</h2>
  <p><a href="${pageContext.request.contextPath}/admin/dashboard">Back</a></p>

  <table>
    <tr>
      <th>#</th>
      <th>Author</th>
      <th>Comment</th>
      <th>At</th>
    </tr>
    <c:forEach items="${comments}" var="cmt" varStatus="vs">
      <tr>
        <td>${vs.index + 1}</td>
        <td>${cmt.author.username}</td>
        <td>${cmt.content}</td>
        <td>${cmt.createdAt}</td>
      </tr>
    </c:forEach>
  </table>
</div>

<div class="footer">
  <p>&copy; 2025 My Project. All rights reserved.</p>
</div>

</body>
</html>