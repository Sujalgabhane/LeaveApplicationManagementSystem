<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Leave requests — Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>
</head>
<body class="page-admin">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>

<div class="container-fluid px-lg-4 pb-5">
    <h1 class="h4 fw-bold mb-3">Leave requests</h1>

    <c:if test="${param.updated == '1'}">
        <div class="alert alert-success py-2 small mb-3">Request updated successfully.</div>
    </c:if>
    <c:if test="${param.error == 'already'}">
        <div class="alert alert-warning py-2 small mb-3">This request was already processed.</div>
    </c:if>

    <form class="row g-2 mb-4 align-items-end" method="get" action="${pageContext.request.contextPath}/admin/leaves">
        <div class="col-md-3">
            <label class="form-label small text-secondary">Status</label>
            <select name="status" class="form-select form-select-sm" onchange="this.form.submit()">
                <option value="ALL" ${statusFilter == 'ALL' ? 'selected' : ''}>All</option>
                <option value="PENDING" ${statusFilter == 'PENDING' ? 'selected' : ''}>Pending</option>
                <option value="APPROVED" ${statusFilter == 'APPROVED' ? 'selected' : ''}>Approved</option>
                <option value="REJECTED" ${statusFilter == 'REJECTED' ? 'selected' : ''}>Rejected</option>
            </select>
        </div>
        <div class="col-md-4">
            <label class="form-label small text-secondary">Search by employee name</label>
            <input type="text" name="search" class="form-control form-control-sm" placeholder="Name or username"
                   value="${search}"/>
        </div>
        <div class="col-auto">
            <button type="submit" class="btn btn-sm btn-warning rounded-pill px-3">Apply</button>
        </div>
        <c:if test="${not empty search}">
            <div class="col-12">
                <a class="link-muted small" href="${pageContext.request.contextPath}/admin/leaves">Clear filters</a>
            </div>
        </c:if>
    </form>

    <div class="table-shell">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Employee</th>
                    <th>Type</th>
                    <th>Start</th>
                    <th>End</th>
                    <th>Days</th>
                    <th>Reason</th>
                    <th>Status</th>
                    <th>Remarks</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${empty leaveRequests}">
                        <tr><td colspan="10" class="text-center text-secondary py-4">No records.</td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="lr" items="${leaveRequests}">
                            <tr>
                                <td class="font-monospace small">#${lr.id}</td>
                                <td>
                                    <div class="fw-semibold">${lr.user.fullName}</div>
                                    <div class="small text-secondary">@${lr.user.username}</div>
                                </td>
                                <td>${lr.leaveType}</td>
                                <td><fmt:formatDate value="${lr.startDate}" pattern="dd MMM yyyy"/></td>
                                <td><fmt:formatDate value="${lr.endDate}" pattern="dd MMM yyyy"/></td>
                                <td>${lr.totalDays}</td>
                                <td><span class="d-inline-block text-truncate" style="max-width:160px;" title="${lr.reason}">${lr.reason}</span></td>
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
                                <td class="small text-secondary" style="max-width:140px;">
                                    ${empty lr.remarks ? '—' : lr.remarks}
                                </td>
                                <td style="min-width:200px;">
                                    <c:if test="${lr.status.name() == 'PENDING'}">
                                        <form action="${pageContext.request.contextPath}/admin/leave/action" method="post" class="mb-2">
                                            <input type="hidden" name="leaveId" value="${lr.id}"/>
                                            <input type="hidden" name="action" value="approve"/>
                                            <textarea name="remarks" class="form-control form-control-sm mb-1" rows="2" placeholder="Optional remarks"></textarea>
                                            <button type="submit" class="btn btn-sm btn-success w-100">Approve</button>
                                        </form>
                                        <form action="${pageContext.request.contextPath}/admin/leave/action" method="post">
                                            <input type="hidden" name="leaveId" value="${lr.id}"/>
                                            <input type="hidden" name="action" value="reject"/>
                                            <textarea name="remarks" class="form-control form-control-sm mb-1" rows="2" placeholder="Reason for rejection"></textarea>
                                            <button type="submit" class="btn btn-sm btn-outline-danger w-100">Reject</button>
                                        </form>
                                    </c:if>
                                    <c:if test="${lr.status.name() != 'PENDING'}">
                                        <span class="small text-secondary">—</span>
                                    </c:if>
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
