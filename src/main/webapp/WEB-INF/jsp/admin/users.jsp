<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Users — Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>
</head>
<body class="page-admin">
<jsp:include page="/WEB-INF/jsp/common/admin-navbar.jsp"/>

<div class="container pb-5">
    <h1 class="h4 fw-bold mb-3">All users</h1>

    <form class="row g-2 mb-4" method="get" action="${pageContext.request.contextPath}/admin/users">
        <div class="col-md-6 col-lg-4">
            <input type="text" name="search" class="form-control" placeholder="Search by name or username"
                   value="${search}"/>
        </div>
        <div class="col-auto">
            <button type="submit" class="btn btn-warning rounded-pill px-4">Search</button>
        </div>
        <c:if test="${not empty search}">
            <div class="col-12">
                <a class="link-muted small" href="${pageContext.request.contextPath}/admin/users">Clear search</a>
            </div>
        </c:if>
    </form>

    <div class="table-shell">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Username</th>
                    <th>Full name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Joined</th>
                </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${empty users}">
                        <tr><td colspan="6" class="text-center text-secondary py-4">No users found.</td></tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="u" items="${users}">
                            <tr>
                                <td class="font-monospace small">#${u.id}</td>
                                <td>${u.username}</td>
                                <td>${u.fullName}</td>
                                <td>${u.email}</td>
                                <td><span class="badge ${u.role.name() == 'ADMIN' ? 'bg-warning text-dark' : 'bg-secondary'}">${u.role}</span></td>
                                <td class="small text-secondary"><fmt:formatDate value="${u.createdAt}" pattern="dd MMM yyyy"/></td>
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
