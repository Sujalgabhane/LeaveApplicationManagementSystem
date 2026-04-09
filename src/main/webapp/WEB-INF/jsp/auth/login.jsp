<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Sign In — LeavePortal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>
</head>
<body class="auth-body d-flex align-items-center">
<div class="container py-5">
    <div class="row justify-content-center align-items-center g-4">
        <div class="col-lg-5 d-none d-lg-block">
            <div class="auth-hero p-5 text-white">
                <h1 class="display-6 fw-bold mb-3">Leave management, simplified.</h1>
                <p class="text-white-50 mb-0">Apply, track, and review leave requests in one secure workspace with real-time status updates.</p>
            </div>
        </div>
        <div class="col-lg-5 col-md-8">
            <div class="auth-card p-4 p-md-5 text-white">
                <h2 class="h4 fw-bold mb-1">Welcome back</h2>
                <p class="text-white-50 small mb-4">Sign in to your LeavePortal account</p>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger py-2 small">${error}</div>
                </c:if>
                <c:if test="${not empty success}">
                    <div class="alert alert-success py-2 small">${success}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post" novalidate>
                    <div class="mb-3">
                        <label class="form-label small text-white-50">Username</label>
                        <input type="text" name="username" class="form-control" required autocomplete="username"/>
                    </div>
                    <div class="mb-4">
                        <label class="form-label small text-white-50">Password</label>
                        <input type="password" name="password" class="form-control" required autocomplete="current-password"/>
                    </div>
                    <button type="submit" class="btn btn-gradient w-100 py-2 rounded-pill">Sign in</button>
                </form>
                <p class="text-center mt-4 mb-0 small text-white-50">
                    New employee? <a class="link-light fw-semibold" href="${pageContext.request.contextPath}/register">Create an account</a>
                </p>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
