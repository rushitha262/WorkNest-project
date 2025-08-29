<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>Admin Dashboard</title>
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
      max-width: 1000px;
      margin: 40px auto;
      background-color: white;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    h2 {
      color: #2c3e50;
      text-align: center;
    }
    
    h3{
      color: #2c3e50;
      
    }

    a {
      color: #3498db;
      text-decoration: none;
    }

    a:hover {
      text-decoration: underline;
    }

    .message {
      padding: 10px;
      margin-bottom: 10px;
      border-radius: 4px;
    }

    #flashMsg {
      font-weight: bold;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
    }

    table, th, td {
      border: 1px solid #ccc;
    }

    th {
      background-color: #f0f4f8;
      color: #2c3e50;
      padding: 10px;
    }

    td {
      padding: 8px;
      text-align: center;
    }

    select {
      padding: 5px;
      border-radius: 4px;
    }

    .button-link {
      background-color: #3498db;
      color: white;
      padding: 6px 12px;
      border-radius: 4px;
      text-decoration: none;
      display: inline-block;
    }

    .button-link:hover {
      background-color: #2980b9;
    }
  </style>
</head>
<body>

<div class="header">
  <h1>WorkNest</h1>
  <nav>
    
    <a href="${pageContext.request.contextPath}/admin/users">Manage Users</a>
    <a href="${pageContext.request.contextPath}/admin/tasks/new">Allocate Task</a>
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
  </nav>
</div>

<div class="container">
  <h2>Admin Dashboard</h2>

  <c:if test="${not empty successMessage}">
    <div class="message" style="background-color:#d4edda; color:#155724;" id="flashMsg">${successMessage}</div>
  </c:if>
  <c:if test="${not empty errorMessage}">
    <div class="message" style="background-color:#f8d7da; color:#721c24;" id="flashMsg">${errorMessage}</div>
  </c:if>

  <h3>Task Status</h3>
  <ul>
    <li>Pending: ${counts['PENDING']}</li>
    <li>In Progress: ${counts['IN_PROGRESS']}</li>
    <li>Completed: ${counts['COMPLETED']}</li>
    <li>Delayed: ${counts['DELAYED']}</li>
  </ul>

  <h3>All Tasks</h3>
  <table>
    <tr>
      <th>ID</th>
      <th>Title</th>
      <th>Assignee</th>
      <th>Status</th>
      <th>Start</th>
      <th>Due</th>
      <th>Comments</th>
    </tr>
    <c:forEach items="${tasks}" var="t">
      <tr>
        <td>${t.id}</td>
        <td>${t.title}</td>
        <td>
          <c:choose>
            <c:when test="${not empty t.assignee}">
              <c:out value="${t.assignee.username}"/>
            </c:when>
            <c:otherwise>
              Unassigned
            </c:otherwise>
          </c:choose>
        </td>
        <td>
          <form action="${pageContext.request.contextPath}/admin/tasks/${t.id}/status" method="post">
            <select name="status" onchange="this.form.submit()">
              <option value="PENDING"     <c:if test="${t.status == 'PENDING'}">selected</c:if>>Pending</option>
              <option value="IN_PROGRESS" <c:if test="${t.status == 'IN_PROGRESS'}">selected</c:if>>In Progress</option>
              <option value="COMPLETED"   <c:if test="${t.status == 'COMPLETED'}">selected</c:if>>Completed</option>
              <option value="DELAYED"     <c:if test="${t.status == 'DELAYED'}">selected</c:if>>Delayed</option>
            </select>
          </form>
        </td>
        <td>${t.startDate}</td>
        <td>${t.dueDate}</td>
        <td><a class="button-link" href="${pageContext.request.contextPath}/admin/tasks/${t.id}/comments">View</a></td>
      </tr>
    </c:forEach>
  </table>
</div>

<div class="footer">
  <p>&copy; 2025 My Project. All rights reserved.</p>
</div>

<script>
  setTimeout(() => {
    const msg = document.getElementById("flashMsg");
    if (msg) msg.style.display = "none";
  }, 4000);
</script>

</body>
</html>