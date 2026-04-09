<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Admin Overview — LeavePortal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>
</head>
<body class="page-admin">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>

<div class="container pb-5">
    <div class="admin-hero p-4 mb-4">
        <h1 class="h3 fw-bold mb-1">Operations overview</h1>
        <p class="text-secondary mb-0 small">Monitor users and leave pipeline at a glance.</p>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-6 col-md-4 col-xl-2">
            <div class="stat-card h-100">
                <p class="text-secondary small mb-1">Users</p>
                <p class="h3 fw-bold mb-0">${totalUsers}</p>
            </div>
        </div>
        <div class="col-6 col-md-4 col-xl-2">
            <div class="stat-card h-100">
                <p class="text-secondary small mb-1">All requests</p>
                <p class="h3 fw-bold mb-0 text-info">${totalLeaves}</p>
            </div>
        </div>
        <div class="col-6 col-md-4 col-xl-2">
            <div class="stat-card h-100">
                <p class="text-secondary small mb-1">Pending</p>
                <p class="h3 fw-bold mb-0 text-warning">${pendingLeaves}</p>
            </div>
        </div>
        <div class="col-6 col-md-4 col-xl-2">
            <div class="stat-card h-100">
                <p class="text-secondary small mb-1">Approved</p>
                <p class="h3 fw-bold mb-0 text-success">${approvedLeaves}</p>
            </div>
        </div>
        <div class="col-6 col-md-4 col-xl-2">
            <div class="stat-card h-100">
                <p class="text-secondary small mb-1">Rejected</p>
                <p class="h3 fw-bold mb-0" style="color:#fca5a5;">${rejectedLeaves}</p>
            </div>
        </div>
    </div>

    <div class="row g-3">
        <div class="col-md-6">
            <div class="stat-card h-100">
                <h2 class="h6 fw-semibold mb-3">Quick actions</h2>
                <a class="btn btn-outline-warning w-100 mb-2" href="${pageContext.request.contextPath}/admin/leaves?status=PENDING">Review pending leaves</a>
                <a class="btn btn-outline-light w-100" href="${pageContext.request.contextPath}/admin/users">Browse directory</a>
            </div>
        </div>
        <div class="col-md-6">
            <div class="stat-card h-100">
                <h2 class="h6 fw-semibold mb-2">Tips</h2>
                <p class="small text-secondary mb-0">Use the leave queue to approve or reject with remarks. Search users by full name or username from the Users screen.</p>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
