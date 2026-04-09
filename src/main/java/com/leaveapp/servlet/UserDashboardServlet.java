package com.leaveapp.servlet;

import com.leaveapp.dao.LeaveRequestDao;
import com.leaveapp.entity.LeaveRequest;
import com.leaveapp.entity.LeaveStatus;
import com.leaveapp.util.SessionKeys;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class UserDashboardServlet extends HttpServlet {

    private final LeaveRequestDao leaveRequestDao = new LeaveRequestDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Long userId = (Long) session.getAttribute(SessionKeys.USER_ID);

        List<LeaveRequest> all = leaveRequestDao.findByUserIdHql(userId);
        long pending = leaveRequestDao.countByUserAndStatusHql(userId, LeaveStatus.PENDING);
        long approved = leaveRequestDao.countByUserAndStatusHql(userId, LeaveStatus.APPROVED);
        long rejected = leaveRequestDao.countByUserAndStatusHql(userId, LeaveStatus.REJECTED);

        req.setAttribute("leaveRequests", all);
        req.setAttribute("countPending", pending);
        req.setAttribute("countApproved", approved);
        req.setAttribute("countRejected", rejected);
        req.setAttribute("countTotal", all.size());

        req.getRequestDispatcher("/WEB-INF/jsp/user/dashboard.jsp").forward(req, resp);
    }
}
