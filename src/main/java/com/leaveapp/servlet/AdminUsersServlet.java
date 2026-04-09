package com.leaveapp.servlet;

import com.leaveapp.dao.UserDao;
import com.leaveapp.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/users")
public class AdminUsersServlet extends HttpServlet {

    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String q = req.getParameter("search");
        List<User> users;
        if (q != null && !q.isBlank()) {
            users = userDao.searchUsersByNameHql(q.trim());
            req.setAttribute("search", q.trim());
        } else {
            users = userDao.findAllUsersHql();
        }
        req.setAttribute("users", users);
        req.getRequestDispatcher("/WEB-INF/jsp/admin/users.jsp").forward(req, resp);
    }
}
