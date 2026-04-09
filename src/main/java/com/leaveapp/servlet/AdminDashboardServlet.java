package com.leaveapp.servlet;

import com.leaveapp.dao.LeaveRequestDao;
import com.leaveapp.dao.UserDao;
import com.leaveapp.entity.LeaveStatus;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private final UserDao userDao = new UserDao();
    private final LeaveRequestDao leaveRequestDao = new LeaveRequestDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("totalUsers", userDao.countAllHql());
        req.setAttribute("totalLeaves", leaveRequestDao.countAllHql());
        req.setAttribute("pendingLeaves", leaveRequestDao.countPendingHql());
        req.setAttribute("approvedLeaves", leaveRequestDao.countByStatusHql(LeaveStatus.APPROVED));
        req.setAttribute("rejectedLeaves", leaveRequestDao.countByStatusHql(LeaveStatus.REJECTED));

        req.getRequestDispatcher("/WEB-INF/jsp/admin/dashboard.jsp").forward(req, resp);
    }
}
