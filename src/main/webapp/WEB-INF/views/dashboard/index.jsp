<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>StudentHub - Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #eef2f3, #ffffff);
        }

        .card {
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }

        .stat-card h3 {
            font-weight: 700;
        }

        .title {
            font-weight: 600;
            color: #2c3e50;
        }

        .progress {
            height: 10px;
            border-radius: 10px;
        }

        .progress-bar {
            border-radius: 10px;
        }

        .top-student {
            font-size: 1.1rem;
            font-weight: 600;
        }
    </style>
</head>

<body>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="title">Dashboard</h2>
        <a class="btn btn-outline-primary"
           href="${pageContext.request.contextPath}/students">
            Danh sách sinh viên
        </a>
    </div>

    <div class="row g-4 mb-4">

        <div class="col-md-4">
            <div class="card stat-card text-center p-3">
                <div class="text-muted">Tổng số sinh viên</div>
                <h3 class="text-primary">${report.totalStudents}</h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card stat-card text-center p-3">
                <div class="text-muted">GPA trung bình</div>
                <h3 class="text-success">
                    <fmt:formatNumber value="${report.averageGpa}" maxFractionDigits="2"/>
                </h3>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card stat-card p-3 text-center">
                <div class="text-muted">Thủ khoa</div>
                <div class="top-student text-dark">
                    ${report.topStudent.fullName}
                </div>
                <div class="text-muted small">
                    GPA: ${report.topStudent.gpa}
                </div>
            </div>
        </div>

    </div>
    <div class="card">
        <div class="card-header fw-bold">
            Tỷ lệ trạng thái học tập
        </div>
        <div class="card-body">
            <c:forEach var="item" items="${report.statusStats}">
                <div class="mb-3">
                    <div class="d-flex justify-content-between mb-1">
                        <span>
                            ${item.status.label}
                            <span class="text-muted">(${item.count})</span>
                        </span>
                        <span>
                            <fmt:formatNumber value="${item.percent}" maxFractionDigits="1"/>%
                        </span>
                    </div>
                    <div class="progress">
                        <div class="progress-bar bg-${item.status.badgeClass}"
                             style="width: ${item.percent}%">
                        </div>
                    </div>
                </div>
            </c:forEach>

        </div>
    </div>

</div>

</body>
</html>