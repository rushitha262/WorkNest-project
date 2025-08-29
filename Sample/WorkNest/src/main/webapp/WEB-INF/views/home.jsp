<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head><title>Home</title><link rel="stylesheet" href="<c:url value='/static/styles.css' />" /></head>
<body>
  <div class="header">
    <h1>WorkNest</h1>
    <nav>
      <a href="${pageContext.request.contextPath}/user/home">Home</a>
      <a href="${pageContext.request.contextPath}/user/login">My Tasks</a>
      <a href="${pageContext.request.contextPath}/user/about">About</a>
      <a href="${pageContext.request.contextPath}/user/contact">Contact</a>
      <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </nav>
  </div>
  <div class="container">
    <h2>Welcome to WorkNest</h2>
    <p>Your workspace for managing tasks efficiently and collaboratively.</p>
  </div>
  <div class="footer">
    <p>&copy; 2025 WorkNest. All rights reserved.</p>
  </div>
</body>
</html>