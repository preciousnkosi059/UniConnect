<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>UniConnect • Login</title>
  <link rel="stylesheet" href="styles.css">
</head>
<body>
<header>UniConnect Live Chat</header>

<main class="card">
  <h1>Welcome back</h1>
  <p class="muted">Sign in to continue to BrightFuture University</p>
  <form action="<%= request.getContextPath() %>/login" method="post" class="form-grid">
    <label>Username
      <input type="text" name="username" required>
    </label>
    <label>Password
      <input type="password" name="password" required>
    </label>
    <button type="submit" class="btn">Login</button>
  </form>
  <div class="hint">
    <span>New here?</span> <a href="register.jsp">Create an account</a>
  </div>
  <%
    String error = (String) request.getAttribute("error");
    if (error != null) {
  %>
  <div class="alert"><%= error %></div>
  <% } %>
</main>
<footer>© 2025 BrightFuture University</footer>
</body>
</html>


