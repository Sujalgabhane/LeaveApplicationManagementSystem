<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Register — LeavePortal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>
</head>
<body class="auth-body d-flex align-items-center">
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-6 col-md-8">
            <div class="auth-card p-4 p-md-5 text-white">
                <h2 class="h4 fw-bold mb-1">Create your account</h2>
                <p class="text-white-50 small mb-4">Join your team on LeavePortal</p>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger py-2 small">${error}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/register" method="post">
                    <div class="mb-3">
                        <label class="form-label small text-white-50">Full name</label>
                        <input type="text" name="fullName" class="form-control" value="${fullName}" required maxlength="100"/>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small text-white-50">Username</label>
                        <input type="text" name="username" class="form-control" value="${username}" required minlength="3" maxlength="50"/>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small text-white-50">Email</label>
                        <input type="email" name="email" class="form-control" value="${email}" required maxlength="120"/>
                    </div>
                    <div class="row g-3 mb-4">
                        <div class="col-md-6">
                            <label class="form-label small text-white-50">Password</label>
                            <input type="password" name="password" class="form-control" required minlength="6"/>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small text-white-50">Confirm password</label>
                            <input type="password" name="confirmPassword" class="form-control" required minlength="6"/>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-gradient w-100 py-2 rounded-pill">Register</button>
                </form>
                <p class="text-center mt-4 mb-0 small text-white-50">
                    Already registered? <a class="link-light fw-semibold" href="${pageContext.request.contextPath}/login">Sign in</a>
                </p>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
