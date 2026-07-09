package com.uniconnect.chat;

import jakarta.websocket.*;
import jakarta.websocket.server.ServerEndpoint;
import org.json.JSONObject;
import java.io.IOException;
import java.util.*;
import java.util.concurrent.CopyOnWriteArraySet;

@ServerEndpoint("/chat")
public class ChatEndpoint {

    private static Set<Session> chatUsers = new CopyOnWriteArraySet<>();
    private static List<JSONObject> chatHistory = Collections.synchronizedList(new ArrayList<>());

    @OnOpen
    public void onOpen(Session session) {
        chatUsers.add(session);

        // Send chat history to the newly connected user
        synchronized (chatHistory) {
            for (JSONObject msg : chatHistory) {
                try {
                    session.getBasicRemote().sendText(msg.toString());
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    @OnMessage
    public void onMessage(String message, Session sender) {
        try {
            JSONObject received = new JSONObject(message);

            String type = received.optString("type", "text");
            String username = received.optString("username", "Unknown");

            JSONObject outgoing = new JSONObject();
            outgoing.put("username", username);
            outgoing.put("type", type);

            if ("image".equals(type)) {
                // handle image
                String imageData = received.getString("content");
                outgoing.put("content", imageData);
            } else {
                // handle text
                String text = received.getString("text");
                outgoing.put("text", text);
            }

            // Save in history
            chatHistory.add(outgoing);

            // Broadcast to all users
            for (Session session : chatUsers) {
                if (session.isOpen()) {
                    session.getBasicRemote().sendText(outgoing.toString());
                }
            }

        } catch (Exception e) {
            System.err.println("❌ Error handling message: " + e.getMessage());
        }
    }

    @OnClose
    public void onClose(Session session) {
        chatUsers.remove(session);
    }

    @OnError
    public void onError(Session session, Throwable throwable) {
        System.err.println("⚠️ Error in session " + session.getId() + ": " + throwable.getMessage());
    }
}
