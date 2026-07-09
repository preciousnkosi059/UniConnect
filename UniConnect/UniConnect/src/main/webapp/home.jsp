<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniConnect • Home</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<header>UniConnect Live Chat</header>
<nav class="topnav">
    <a href="home.jsp" class="active">Home</a>
    <a href="chat.jsp">Conversations</a>
    <a href="camera.jsp">Camera</a>
    <a href="index.jsp">Login Page</a>

</nav>
<main class="card">
    <h1>Hello, <%= (username != null ? username : "Guest") %> 👋</h1>
    <p class="muted">Welcome to UniConnect. Use the navigation above to start chatting or try the camera.</p>
</main>
<footer>© 2025 BrightFuture University</footer>
</body>
</html>
