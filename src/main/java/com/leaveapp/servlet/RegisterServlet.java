package com.leaveapp.servlet;

import com.leaveapp.dao.UserDao;
import com.leaveapp.entity.User;
import com.leaveapp.entity.UserRole;
import com.leaveapp.util.PasswordUtil;
import com.leaveapp.util.ValidationUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/jsp/auth/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = trim(req.getParameter("username"));
        String email = trim(req.getParameter("email"));
        String fullName = trim(req.getParameter("fullName"));
        String password = req.getParameter("password");
        String confirm = req.getParameter("confirmPassword");

        if (password == null || confirm == null || !password.equals(confirm)) {
            req.setAttribute("error", "Passwords do not match.");
            req.setAttribute("username", username);
            req.setAttribute("email", email);
            req.setAttribute("fullName", fullName);
            req.getRequestDispatcher("/WEB-INF/jsp/auth/register.jsp").forward(req, resp);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            req.setAttribute("username", username);
            req.setAttribute("email", email);
            req.setAttribute("fullName", fullName);
            req.getRequestDispatcher("/WEB-INF/jsp/auth/register.jsp").forward(req, resp);
            return;
        }

        User user = User.builder()
                .username(username)
                .email(email)
                .fullName(fullName)
                .passwordHash(PasswordUtil.hash(password))
                .role(UserRole.USER)
                .build();

        List<String> violations = ValidationUtil.validate(user);
        if (!violations.isEmpty()) {
            req.setAttribute("error", String.join(" ", violations));
            req.setAttribute("username", username);
            req.setAttribute("email", email);
            req.setAttribute("fullName", fullName);
            req.getRequestDispatcher("/WEB-INF/jsp/auth/register.jsp").forward(req, resp);
            return;
        }

        if (userDao.findByUsername(username).isPresent()) {
            req.setAttribute("error", "Username is already taken.");
            req.setAttribute("username", username);
            req.setAttribute("email", email);
            req.setAttribute("fullName", fullName);
            req.getRequestDispatcher("/WEB-INF/jsp/auth/register.jsp").forward(req, resp);
            return;
        }

        if (userDao.findByEmail(email).isPresent()) {
            req.setAttribute("error", "Email is already registered.");
            req.setAttribute("username", username);
            req.setAttribute("email", email);
            req.setAttribute("fullName", fullName);
            req.getRequestDispatcher("/WEB-INF/jsp/auth/register.jsp").forward(req, resp);
            return;
        }

        userDao.save(user);
        resp.sendRedirect(req.getContextPath() + "/login?registered=1");
    }

    private static String trim(String s) {
        return s == null ? "" : s.trim();
    }
}
