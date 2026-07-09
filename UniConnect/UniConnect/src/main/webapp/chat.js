const socket = new WebSocket("ws://localhost:8080/uniconnect/chat");

// DOM references
const messagesDiv = document.getElementById("messages");
const chatForm = document.getElementById("chatForm");
const messageInput = document.getElementById("messageInput");

socket.onopen = () => {
    addSystemMessage("✅ Connected to UniConnect Chat");
};

socket.onmessage = (event) => {
    try {
        const data = JSON.parse(event.data);

        if (data.type === "image") {
            addImageMessage(data.username, data.content);
        } else {
            addChatMessage(data.username, data.text);
        }
    } catch (e) {
        console.error("Invalid message from server:", event.data);
    }
};

// Connection closed
socket.onclose = () => {
    addSystemMessage("⚠️ Connection closed");
};

socket.onerror = (error) => {
    console.error("WebSocket Error:", error);
    addSystemMessage("❌ Connection error");
};

// Handle form submission
chatForm.addEventListener("submit", (e) => {
    e.preventDefault();
    const text = messageInput.value.trim();
    if (text === "") return;

    const msg = {
        type: "text",
        username: USERNAME,
        text: text
    };

    socket.send(JSON.stringify(msg));
    messageInput.value = "";
});

// Utility: add text messages
function addChatMessage(username, text) {
    const div = document.createElement("div");
    div.className = "message";
    div.innerHTML = `<strong>${username}:</strong> ${text}`;
    messagesDiv.appendChild(div);
    messagesDiv.scrollTop = messagesDiv.scrollHeight;
}

// Utility: add image messages
function addImageMessage(username, base64Data) {
    const div = document.createElement("div");
    div.className = "message";

    const strong = document.createElement("strong");
    strong.textContent = username + ":";
    div.appendChild(strong);

    const br = document.createElement("br");
    div.appendChild(br);

    const img = document.createElement("img");
    img.src = base64Data;
    img.style.maxWidth = "200px";
    img.style.borderRadius = "8px";
    img.style.marginTop = "5px";
    div.appendChild(img);

    messagesDiv.appendChild(div);
    messagesDiv.scrollTop = messagesDiv.scrollHeight;
}

function addSystemMessage(text) {
    const div = document.createElement("div");
    div.className = "system-message";
    div.textContent = text;
    messagesDiv.appendChild(div);
    messagesDiv.scrollTop = messagesDiv.scrollHeight;
}
