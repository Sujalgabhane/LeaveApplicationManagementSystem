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
import java.util.List;

@WebServlet("/admin/leaves")
public class AdminLeavesServlet extends HttpServlet {

    private final LeaveRequestDao leaveRequestDao = new LeaveRequestDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String statusFilter = req.getParameter("status");
        String search = req.getParameter("search");

        boolean hasSearch = search != null && !search.isBlank();
        String st = statusFilter == null || statusFilter.isBlank() ? "ALL" : statusFilter.toUpperCase();

        List<LeaveRequest> list;

        if (!hasSearch) {
            if ("ALL".equals(st)) {
                list = leaveRequestDao.findAllWithUsersHql();
            } else {
                try {
                    LeaveStatus ls = LeaveStatus.valueOf(st);
                    list = leaveRequestDao.findAllByStatusHql(ls);
                } catch (IllegalArgumentException e) {
                    list = leaveRequestDao.findAllWithUsersHql();
                    st = "ALL";
                }
            }
        } else {
            String term = search.trim();
            if ("ALL".equals(st)) {
                list = leaveRequestDao.findAllForUserSearchHql(term);
            } else {
                try {
                    LeaveStatus ls = LeaveStatus.valueOf(st);
                    list = leaveRequestDao.findByStatusAndUserSearchHql(ls, term);
                } catch (IllegalArgumentException e) {
                    list = leaveRequestDao.findAllForUserSearchHql(term);
                    st = "ALL";
                }
            }
            req.setAttribute("search", term);
        }

        req.setAttribute("leaveRequests", list);
        req.setAttribute("statusFilter", st);
        req.getRequestDispatcher("/WEB-INF/jsp/admin/leaves.jsp").forward(req, resp);
    }
}
