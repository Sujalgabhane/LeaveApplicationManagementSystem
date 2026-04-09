package com.leaveapp.servlet;

import com.leaveapp.dao.LeaveRequestDao;
import com.leaveapp.dao.UserDao;
import com.leaveapp.entity.LeaveRequest;
import com.leaveapp.entity.LeaveStatus;
import com.leaveapp.entity.LeaveType;
import com.leaveapp.entity.User;
import com.leaveapp.util.LeaveDayCalculator;
import com.leaveapp.util.SessionKeys;
import com.leaveapp.util.ValidationUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.TimeZone;

@WebServlet("/leave/apply")
public class LeaveApplyServlet extends HttpServlet {

    private final LeaveRequestDao leaveRequestDao = new LeaveRequestDao();
    private final UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/jsp/user/leave-apply.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Long userId = (Long) session.getAttribute(SessionKeys.USER_ID);

        String leaveTypeStr = req.getParameter("leaveType");
        String startStr = req.getParameter("startDate");
        String endStr = req.getParameter("endDate");
        String reason = req.getParameter("reason");

        LeaveType leaveType;
        try {
            leaveType = LeaveType.valueOf(leaveTypeStr);
        } catch (Exception e) {
            req.setAttribute("error", "Select a valid leave type.");
            req.getRequestDispatcher("/WEB-INF/jsp/user/leave-apply.jsp").forward(req, resp);
            return;
        }

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        sdf.setTimeZone(TimeZone.getDefault());
        Date start;
        Date end;
        try {
            start = sdf.parse(startStr);
            end = sdf.parse(endStr);
        } catch (ParseException e) {
            req.setAttribute("error", "Invalid date format. Use the date picker.");
            req.getRequestDispatcher("/WEB-INF/jsp/user/leave-apply.jsp").forward(req, resp);
            return;
        }

        if (end.before(start)) {
            req.setAttribute("error", "End date cannot be before start date.");
            req.getRequestDispatcher("/WEB-INF/jsp/user/leave-apply.jsp").forward(req, resp);
            return;
        }

        int totalDays = LeaveDayCalculator.inclusiveDays(start, end);
        if (totalDays < 1) {
            req.setAttribute("error", "Leave must be at least one day.");
            req.getRequestDispatcher("/WEB-INF/jsp/user/leave-apply.jsp").forward(req, resp);
            return;
        }

        User user = userDao.findById(userId).orElseThrow();

        LeaveRequest lr = LeaveRequest.builder()
                .user(user)
                .leaveType(leaveType)
                .startDate(start)
                .endDate(end)
                .totalDays(totalDays)
                .reason(reason == null ? "" : reason.trim())
                .status(LeaveStatus.PENDING)
                .build();

        List<String> violations = ValidationUtil.validate(lr);
        if (!violations.isEmpty()) {
            req.setAttribute("error", String.join(" ", violations));
            req.getRequestDispatcher("/WEB-INF/jsp/user/leave-apply.jsp").forward(req, resp);
            return;
        }

        leaveRequestDao.save(lr);
        resp.sendRedirect(req.getContextPath() + "/leave/history?success=1");
    }
}
