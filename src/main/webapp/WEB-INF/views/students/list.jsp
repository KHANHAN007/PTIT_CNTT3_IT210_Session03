<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>StudentHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #eef2f3, #ffffff);
        }

        .card {
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .table thead th {
            text-align: center;
            vertical-align: middle;
        }

        .table tbody td {
            vertical-align: middle;
        }

        .badge {
            font-size: 0.85rem;
            padding: 6px 10px;
        }

        .btn {
            border-radius: 8px;
        }

        .title {
            font-weight: 600;
            color: #2c3e50;
        }

        .table-hover tbody tr:hover {
            background-color: #f1f7ff;
        }
    </style>
</head>

<body>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="title">StudentHub - Danh sách sinh viên</h2>
        <a class="btn btn-outline-primary"
           href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    </div>
    <div class="card mb-4">
        <div class="card-body">
            <div class="mb-3">
                <span class="small text-muted">Sắp xếp:</span>
                <div class="d-flex flex-wrap gap-2 mt-2">
                    <a class="btn btn-sm btn-outline-primary"
                       href="?sortBy=name">Tên</a>
                    <a class="btn btn-sm btn-outline-primary"
                       href="?sortBy=gpa">GPA</a>
                    <a class="btn btn-sm btn-outline-secondary"
                       href="${pageContext.request.contextPath}/students">Reset</a>
                </div>
            </div>

            <div class="small text-muted">
                Tìm thấy <strong>${resultCount}</strong> sinh viên
                <c:if test="${not empty search}">
                    | Tìm: <code>${search}</code>
                </c:if>
                <c:if test="${not empty faculty}">
                    | Khoa: <code>${faculty}</code>
                </c:if>
            </div>

            <div class="small mt-2">
                Gợi ý:
                <a href="?search=Nguyen">Nguyen</a> |
                <a href="?faculty=CNTT">CNTT</a> |
                <a href="?search=Linh&faculty=CNTT">Linh_CNTT</a>
            </div>

        </div>
    </div>

    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover table-striped mb-0">
                    <thead class="table-dark">
                    <tr>
                        <th>#</th>
                        <th>Mã SV</th>
                        <th>Họ tên</th>
                        <th>Khoa</th>
                        <th>Năm</th>
                        <th>GPA</th>
                        <th>Trạng thái</th>
                        <th></th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach var="student" items="${students}" varStatus="loop">
                        <tr>
                            <td class="text-center">${loop.index + 1}</td>
                            <td><strong>${student.studentCode}</strong></td>
                            <td>${student.fullName}</td>
                            <td>${student.faculty}</td>
                            <td>${student.enrollmentYear}</td>
                            <td>
                                <span class="badge bg-info text-dark">
                                        ${student.gpa}
                                </span>
                            </td>

                            <td>
                                <span class="badge text-bg-${student.status.badgeClass}">
                                        ${student.status.label}
                                </span>
                            </td>

                            <td class="text-center">
                                <a class="btn btn-sm btn-outline-info"
                                   href="${pageContext.request.contextPath}/students/detail?id=${student.id}">
                                    Xem
                                </a>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty students}">
                        <tr>
                            <td colspan="8" class="text-center text-muted py-4">
                                Không có dữ liệu sinh viên
                            </td>
                        </tr>
                    </c:if>

                    </tbody>

                </table>
            </div>

        </div>
    </div>

</div>

</body>
</html>