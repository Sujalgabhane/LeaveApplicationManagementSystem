<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Leave History — LeavePortal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>
</head>
<body class="page-user">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>

<div class="container pb-5">
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-start gap-3 mb-4">
        <div>
            <h1 class="h4 fw-bold mb-1">Leave history</h1>
            <p class="text-secondary mb-0 small">Filter by approval status</p>
        </div>
        <c:if test="${param.success == '1'}">
            <div class="alert alert-success py-2 small mb-0">Leave request submitted successfully.</div>
        </c:if>
    </div>

    <div class="btn-group flex-wrap mb-4" role="group">
        <a class="btn btn-sm ${filter == 'ALL' ? 'btn-primary' : 'btn-outline-light'}" href="${pageContext.request.contextPath}/leave/history">All</a>
        <a class="btn btn-sm ${filter == 'PENDING' ? 'btn-warning' : 'btn-outline-warning'}" href="${pageContext.request.contextPath}/leave/history?status=PENDING">Pending</a>
        <a class="btn btn-sm ${filter == 'APPROVED' ? 'btn-success' : 'btn-outline-success'}" href="${pageContext.request.contextPath}/leave/history?status=APPROVED">Approved</a>
        <a class="btn btn-sm ${filter == 'REJECTED' ? 'btn-danger' : 'btn-outline-danger'}" href="${pageContext.request.contextPath}/leave/history?status=REJECTED">Rejected</a>
    </div>

    <div class="table-shell">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                <tr>
                    <th>Leave ID</th>
                    <th>Start</th>
                    <th>End</th>
                    <th>Type</th>
                    <th>Reason</th>
                    <th>Status</th>
                    <th>Remarks</th>
                </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${empty leaveRequests}">
                        <tr><td colspan="7" class="text-center text-secondary py-4">No records for this filter.</td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="lr" items="${leaveRequests}">
                            <tr>
                                <td class="font-monospace small">#${lr.id}</td>
                                <td><fmt:formatDate value="${lr.startDate}" pattern="dd MMM yyyy"/></td>
                                <td><fmt:formatDate value="${lr.endDate}" pattern="dd MMM yyyy"/></td>
                                <td>${lr.leaveType}</td>
                                <td><span class="d-inline-block text-truncate" style="max-width:220px;" title="${lr.reason}">${lr.reason}</span></td>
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
                                <td class="small text-secondary">${empty lr.remarks ? '—' : lr.remarks}</td>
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
