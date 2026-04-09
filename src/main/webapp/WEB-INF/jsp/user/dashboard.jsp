<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Dashboard — LeavePortal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>
</head>
<body class="page-user">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>

<div class="container pb-5">
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-start align-items-md-center gap-3 mb-4">
        <div>
            <h1 class="h3 fw-bold mb-1">Hello, ${sessionScope.fullName}</h1>
            <p class="text-secondary mb-0">Here is a snapshot of your leave activity.</p>
        </div>
        <a class="btn btn-gradient rounded-pill px-4" href="${pageContext.request.contextPath}/leave/apply">Apply for leave</a>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-6 col-md-3">
            <div class="stat-card h-100">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-secondary small mb-1">Pending</p>
                        <p class="h3 fw-bold mb-0 text-warning">${countPending}</p>
                    </div>
                    <div class="stat-icon bg-warning bg-opacity-10 text-warning">⏳</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="stat-card h-100">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-secondary small mb-1">Approved</p>
                        <p class="h3 fw-bold mb-0 text-success">${countApproved}</p>
                    </div>
                    <div class="stat-icon bg-success bg-opacity-10 text-success">✓</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="stat-card h-100">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-secondary small mb-1">Rejected</p>
                        <p class="h3 fw-bold mb-0" style="color:#fca5a5;">${countRejected}</p>
                    </div>
                    <div class="stat-icon bg-danger bg-opacity-10 text-danger">✕</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="stat-card h-100">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-secondary small mb-1">Total requests</p>
                        <p class="h3 fw-bold mb-0 text-info">${countTotal}</p>
                    </div>
                    <div class="stat-icon bg-info bg-opacity-10 text-info">📋</div>
                </div>
            </div>
        </div>
    </div>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="h5 fw-semibold mb-0">Recent leave history</h2>
        <a class="link-muted small" href="${pageContext.request.contextPath}/leave/history">View all</a>
    </div>
    <div class="table-shell">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Type</th>
                    <th>Start</th>
                    <th>End</th>
                    <th>Days</th>
                    <th>Status</th>
                </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${empty leaveRequests}">
                        <tr><td colspan="6" class="text-secondary text-center py-4">No leave requests yet.</td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="lr" items="${leaveRequests}" end="7">
                            <tr>
                                <td class="font-monospace small">#${lr.id}</td>
                                <td>${lr.leaveType}</td>
                                <td><fmt:formatDate value="${lr.startDate}" pattern="dd MMM yyyy"/></td>
                                <td><fmt:formatDate value="${lr.endDate}" pattern="dd MMM yyyy"/></td>
                                <td>${lr.totalDays}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${lr.status.name() == 'PENDING'}">
                                            <span class="badge-status status-pending">Pending</span>
                                        </c:when>
                                        <c:when test="${lr.status.name() == 'APPROVED'}">
                                            <span class="badge-status status-approved">Approved</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge-status status-rejected">Rejected</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
