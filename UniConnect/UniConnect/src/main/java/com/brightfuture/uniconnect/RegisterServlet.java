package com.brightfuture.uniconnect;

import com.brightfuture.uniconnect.auth.UserStore;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        if (UserStore.register(username, password)) {
            req.getSession(true).setAttribute("username", username);

            resp.sendRedirect(req.getContextPath() + "/home.jsp");
        } else {
            // Show error message on register.jsp
            req.setAttribute("error", "⚠️ Username already exists or invalid input.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }
}