
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniConnect • Conversations</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<header>UniConnect Live Chat</header>
<nav class="topnav">
    <a href="home.jsp">Home</a>
    <a href="chat.jsp" class="active">Conversations</a>
    <a href="camera.jsp">Camera</a>
    <a href="logout" class="right">Logout</a>
</nav>

<main class="chat-layout">
    <section id="messages" class="messages"></section>
    <form id="chatForm" class="chat-input" autocomplete="off">
        <input id="messageInput" type="text" placeholder="Type a message and hit Enter…" required>
        <button type="submit" class="btn">Send</button>
    </form>
</main>

<script>
    const USERNAME = "<%= username %>";
</script>
<script src="assets/js/chat.js"></script>
<footer>© 2025 BrightFuture University</footer>
</body>
</html>
