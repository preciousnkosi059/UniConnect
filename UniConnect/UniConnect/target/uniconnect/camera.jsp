<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniConnect • Camera</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<header>UniConnect Live Chat</header>
<nav class="topnav">
    <a href="home.jsp">Home</a>
    <a href="chat.jsp">Conversations</a>
    <a href="camera.jsp" class="active">Camera</a>
</nav>

<main class="card">
    <h2>Camera</h2>
    <div class="camera-grid">
        <video id="video" autoplay playsinline></video>
        <canvas id="canvas"></canvas>
    </div>
    <div class="actions">
        <button id="start" class="btn">Start Camera</button>
        <button id="capture" class="btn">Capture & Share</button>
        <a id="download" class="btn" download="snapshot.png">Download</a>
    </div>
</main>

<script>
    const video = document.getElementById('video');
    const canvas = document.getElementById('canvas');
    const startBtn = document.getElementById('start');
    const captureBtn = document.getElementById('capture');
    const downloadLink = document.getElementById('download');

    // 🔹 Get username from session
    const username = "<%= session.getAttribute("username") != null ? session.getAttribute("username") : "Guest" %>";

    // 🔹 WebSocket connection (same as chat.jsp)
    const chatSocket = new WebSocket("ws://localhost:8080/uniconnect/chat");

    startBtn.addEventListener('click', async () => {
        try {
            const stream = await navigator.mediaDevices.getUserMedia({ video: true, audio: false });
            video.srcObject = stream;
        } catch (e) {
            alert('Camera access denied or unavailable.');
        }
    });

    captureBtn.addEventListener('click', () => {
        const ctx = canvas.getContext('2d');
        canvas.width = video.videoWidth;
        canvas.height = video.videoHeight;
        ctx.drawImage(video, 0, 0, canvas.width, canvas.height);

        // ✅ 1. Save for download
        canvas.toBlob(blob => {
            const url = URL.createObjectURL(blob);
            downloadLink.href = url;
        });

        // ✅ 2. Send to chat as Base64
        const imageData = canvas.toDataURL("image/png");
        const msg = {
            type: "image",
            username: username,
            content: imageData
        };
        chatSocket.send(JSON.stringify(msg));
        alert("📸 Image sent to chat!");
    });
</script>

<footer>© 2025 BrightFuture University</footer>
</body>
</html>
