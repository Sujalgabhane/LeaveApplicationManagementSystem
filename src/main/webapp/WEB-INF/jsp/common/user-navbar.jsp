<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar navbar-expand-lg navbar-dark glass-nav mb-4">
    <div class="container-fluid px-lg-4">
        <a class="navbar-brand fw-semibold" href="${pageContext.request.contextPath}/dashboard">
            <span class="brand-dot"></span> LeavePortal
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMain">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMain">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/leave/apply">Apply Leave</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/leave/history">Leave History</a></li>
            </ul>
            <div class="d-flex align-items-center gap-3">
                <span class="text-white-50 small d-none d-md-inline">${sessionScope.fullName}</span>
                <a class="btn btn-outline-light btn-sm rounded-pill" href="${pageContext.request.contextPath}/logout">Logout</a>
            </div>
        </div>
    </div>
</nav>
