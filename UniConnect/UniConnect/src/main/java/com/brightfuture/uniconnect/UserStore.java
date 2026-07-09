package com.brightfuture.uniconnect.auth;

import java.util.concurrent.ConcurrentHashMap;
import java.util.Map;

public class UserStore {
    private static final Map<String, String> USERS = new ConcurrentHashMap<>();

    public static boolean register(String username, String password) {
        if (username == null || password == null || username.isBlank() || password.isBlank()) return false;
        return USERS.putIfAbsent(username.trim().toLowerCase(), password) == null;
    }

    public static boolean authenticate(String username, String password) {
        if (username == null || password == null) return false;
        String stored = USERS.get(username.trim().toLowerCase());
        return stored != null && stored.equals(password);
    }
}
