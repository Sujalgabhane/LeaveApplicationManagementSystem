<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Apply Leave — LeavePortal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css"/>
</head>
<body class="page-user">
<jsp:include page="/WEB-INF/jsp/common/user-navbar.jsp"/>

<div class="container pb-5" style="max-width: 640px;">
    <h1 class="h4 fw-bold mb-4">Apply for leave</h1>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <div class="stat-card">
        <form action="${pageContext.request.contextPath}/leave/apply" method="post" id="leaveForm">
            <div class="mb-3">
                <label class="form-label small text-secondary">Leave type</label>
                <select name="leaveType" class="form-select" required>
                    <option value="">Select type</option>
                    <option value="SICK">Sick</option>
                    <option value="CASUAL">Casual</option>
                    <option value="EARNED">Earned</option>
                    <option value="MATERNITY">Maternity</option>
                    <option value="PATERNITY">Paternity</option>
                    <option value="UNPAID">Unpaid</option>
                </select>
            </div>
            <div class="row g-3 mb-3">
                <div class="col-md-6">
                    <label class="form-label small text-secondary">Start date</label>
                    <input type="date" name="startDate" id="startDate" class="form-control" required/>
                </div>
                <div class="col-md-6">
                    <label class="form-label small text-secondary">End date</label>
                    <input type="date" name="endDate" id="endDate" class="form-control" required/>
                </div>
            </div>
            <div class="mb-3 p-3 rounded-3 bg-dark bg-opacity-25 border border-secondary border-opacity-25">
                <span class="text-secondary small">Total leave days (inclusive): </span>
                <strong id="dayCount" class="text-info">—</strong>
            </div>
            <div class="mb-4">
                <label class="form-label small text-secondary">Reason</label>
                <textarea name="reason" class="form-control" rows="4" required maxlength="2000" placeholder="Describe the purpose of your leave"></textarea>
            </div>
            <button type="submit" class="btn btn-gradient rounded-pill px-4">Submit request</button>
        </form>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
(function () {
    function parseLocalDate(s) {
        if (!s) return null;
        var p = s.split('-');
        return new Date(parseInt(p[0], 10), parseInt(p[1], 10) - 1, parseInt(p[2], 10));
    }
    function updateDays() {
        var s = document.getElementById('startDate').value;
        var e = document.getElementById('endDate').value;
        var out = document.getElementById('dayCount');
        if (!s || !e) { out.textContent = '—'; return; }
        var ds = parseLocalDate(s);
        var de = parseLocalDate(e);
        if (de < ds) { out.textContent = 'Invalid range'; return; }
        var diff = Math.round((de - ds) / 86400000) + 1;
        out.textContent = diff;
    }
    document.getElementById('startDate').addEventListener('change', updateDays);
    document.getElementById('endDate').addEventListener('change', updateDays);
})();
</script>
</body>
</html>
