<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>StudentHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5">
    <div class="p-4 bg-white border rounded-3">
        <h1 class="mb-3">StudentHub</h1>
        <p class="text-muted">He thong quan ly sinh vien - phien ban Spring MVC + JSP/JSTL.</p>
        <div class="d-flex gap-2">
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/students">Danh sach sinh vien</a>
            <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
        </div>
    </div>
</div>
</body>
</html>