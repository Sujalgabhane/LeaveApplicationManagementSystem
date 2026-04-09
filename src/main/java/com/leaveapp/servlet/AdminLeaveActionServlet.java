package com.leaveapp.servlet;

import com.leaveapp.dao.LeaveRequestDao;
import com.leaveapp.entity.LeaveRequest;
import com.leaveapp.entity.LeaveStatus;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/leave/action")
public class AdminLeaveActionServlet extends HttpServlet {

    private final LeaveRequestDao leaveRequestDao = new LeaveRequestDao();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("leaveId");
        String action = req.getParameter("action");
        String remarks = req.getParameter("remarks");

        if (idStr == null || idStr.isBlank()) {
            resp.sendRedirect(req.getContextPath() + "/admin/leaves?error=missing");
            return;
        }

        long id;
        try {
            id = Long.parseLong(idStr);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/admin/leaves?error=invalid");
            return;
        }

        LeaveRequest lr = leaveRequestDao.findById(id).orElse(null);
        if (lr == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/leaves?error=notfound");
            return;
        }

        if (lr.getStatus() != LeaveStatus.PENDING) {
            resp.sendRedirect(req.getContextPath() + "/admin/leaves?error=already");
            return;
        }

        if ("approve".equalsIgnoreCase(action)) {
            lr.setStatus(LeaveStatus.APPROVED);
        } else if ("reject".equalsIgnoreCase(action)) {
            lr.setStatus(LeaveStatus.REJECTED);
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/leaves?error=action");
            return;
        }

        if (remarks != null) {
            lr.setRemarks(remarks.trim());
        }

        leaveRequestDao.update(lr);
        resp.sendRedirect(req.getContextPath() + "/admin/leaves?updated=1");
    }
}
