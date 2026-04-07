<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>StudentHub - Chi tiết sinh viên</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #eef2f3, #ffffff);
        }

        .card {
            border-radius: 15px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        }

        .card-header {
            font-size: 1.3rem;
            font-weight: 600;
        }

        .info-label {
            font-weight: 600;
            color: #555;
        }

        .info-value {
            font-size: 1.05rem;
        }

        .row-item {
            padding: 10px 0;
            border-bottom: 1px solid #eee;
        }

        .row-item:last-child {
            border-bottom: none;
        }

        .btn {
            border-radius: 8px;
        }
    </style>
</head>

<body>

<div class="container py-5">
    <div class="card">
        <div class="card-header bg-primary text-white text-center">
            Thông tin chi tiết sinh viên
        </div>
        <div class="card-body px-4">
            <div class="row-item row">
                <div class="col-md-4 info-label">ID</div>
                <div class="col-md-8 info-value">${student.id}</div>
            </div>

            <div class="row-item row">
                <div class="col-md-4 info-label">Mã sinh viên</div>
                <div class="col-md-8 info-value">
                    <strong>${student.studentCode}</strong>
                </div>
            </div>

            <div class="row-item row">
                <div class="col-md-4 info-label">Họ tên</div>
                <div class="col-md-8 info-value">${student.fullName}</div>
            </div>

            <div class="row-item row">
                <div class="col-md-4 info-label">Khoa</div>
                <div class="col-md-8 info-value">${student.faculty}</div>
            </div>

            <div class="row-item row">
                <div class="col-md-4 info-label">Năm nhập học</div>
                <div class="col-md-8 info-value">${student.enrollmentYear}</div>
            </div>

            <div class="row-item row">
                <div class="col-md-4 info-label">GPA</div>
                <div class="col-md-8 info-value">
                    <span class="badge bg-info text-dark fs-6">
                        ${student.gpa}
                    </span>
                </div>
            </div>

            <div class="row-item row">
                <div class="col-md-4 info-label">Trạng thái</div>
                <div class="col-md-8 info-value">
                    <span class="badge text-bg-${student.status.badgeClass}">
                        ${student.status.label}
                    </span>
                </div>
            </div>

            <div class="text-end mt-4">
                <a class="btn btn-outline-secondary"
                   href="${pageContext.request.contextPath}/students">
                    ← Quay lại danh sách
                </a>
            </div>

        </div>
    </div>

</div>

</body>
</html>