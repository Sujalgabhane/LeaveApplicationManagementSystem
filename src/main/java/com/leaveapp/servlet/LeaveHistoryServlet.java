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

@WebServlet("/leave/history")
public class LeaveHistoryServlet extends HttpServlet {

    private final LeaveRequestDao leaveRequestDao = new LeaveRequestDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Long userId = (Long) session.getAttribute(SessionKeys.USER_ID);

        String filter = req.getParameter("status");
        List<LeaveRequest> list;

        if (filter == null || filter.isBlank() || "ALL".equalsIgnoreCase(filter)) {
            list = leaveRequestDao.findByUserIdHql(userId);
            req.setAttribute("filter", "ALL");
        } else {
            try {
                LeaveStatus st = LeaveStatus.valueOf(filter.toUpperCase());
                list = leaveRequestDao.findByUserIdAndStatusHql(userId, st);
                req.setAttribute("filter", st.name());
            } catch (IllegalArgumentException e) {
                list = leaveRequestDao.findByUserIdHql(userId);
                req.setAttribute("filter", "ALL");
            }
        }

        req.setAttribute("leaveRequests", list);
        req.getRequestDispatcher("/WEB-INF/jsp/user/leave-history.jsp").forward(req, resp);
    }
}
