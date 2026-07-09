<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniConnect • Register</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<header>UniConnect Live Chat</header>
<main class="card">
    <h1>Create your account</h1>
    <form action="register" method="post" class="form-grid">
        <label>Username
            <input type="text" name="username" required>
        </label>
        <label>Password
            <input type="password" name="password" required>
        </label>
        <button type="submit" class="btn">Register</button>
    </form>
    <div class="hint">
        <span>Already registered?</span> <a href="index.jsp">Login</a>
    </div>
    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
    <div class="alert"><%= error %></div>
    <% } %>
</main>
<footer>© 2025 BrightFuture University • Source: Netshisumbewa, T (2025)</footer>
</body>
</html>
