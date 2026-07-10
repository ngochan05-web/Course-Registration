<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Registration" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách đăng ký môn học</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #f7fbff, #eef5ff, #dbeafe);
            padding: 45px;
            color: #0f172a;
        }

        .shape {
            position: fixed;
            background: #bcd7ff;
            opacity: 0.65;
            z-index: 0;
        }

        .shape.top {
            width: 260px;
            height: 150px;
            top: -40px;
            right: -30px;
            border-radius: 0 0 0 120px;
        }

        .shape.bottom {
            width: 300px;
            height: 160px;
            bottom: -60px;
            left: -40px;
            border-radius: 0 120px 0 0;
        }

        .icon {
            position: fixed;
            color: #a9c8f8;
            font-size: 80px;
            opacity: 0.35;
            z-index: 0;
        }

        .book {
            left: 120px;
            top: 300px;
        }

        .cap {
            right: 160px;
            top: 160px;
        }

        .check {
            right: 150px;
            top: 390px;
        }

        .container {
            position: relative;
            z-index: 2;
            max-width: 1150px;
            margin: 0 auto;
            padding: 32px;
            border-radius: 22px;
            background: rgba(255, 255, 255, 0.88);
            box-shadow: 0 25px 60px rgba(37, 99, 235, 0.16);
            border: 1px solid rgba(255, 255, 255, 0.8);
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
        }

        h2 {
            margin: 0;
            color: #123b7a;
            font-size: 28px;
            font-weight: 800;
        }

        .actions {
            display: flex;
            gap: 12px;
        }

        .btn {
            padding: 11px 18px;
            border-radius: 10px;
            text-decoration: none;
            border: none;
            color: white;
            font-weight: bold;
            font-size: 14px;
            cursor: pointer;
            display: inline-block;
        }

        .btn-add {
            background: linear-gradient(90deg, #2563eb, #1d4ed8);
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.3);
        }

        .btn-logout {
            background: #64748b;
        }

        .btn-edit {
            background: #2563eb;
            padding: 8px 13px;
            font-size: 13px;
        }

        .btn-delete {
            background: #ef4444;
            padding: 8px 13px;
            font-size: 13px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 14px;
        }

        thead {
            background: #0f3f87;
            color: white;
        }

        th {
            padding: 15px 12px;
            text-align: left;
            font-size: 13px;
            text-transform: uppercase;
        }

        td {
            padding: 15px 12px;
            border-bottom: 1px solid #e2e8f0;
            font-size: 14px;
            color: #334155;
        }

        tbody tr:hover {
            background: #eff6ff;
        }

        .id {
            font-weight: bold;
            color: #2563eb;
        }

        .student-code {
            font-weight: bold;
            color: #0f766e;
        }

        .table-actions {
            display: flex;
            gap: 8px;
        }
    </style>
</head>

<body>

<div class="shape top"></div>
<div class="shape bottom"></div>

<div class="icon book">📖</div>
<div class="icon cap">🎓</div>
<div class="icon check">📋</div>

<div class="container">

    <div class="header">
        <h2>Danh sách đăng ký môn học</h2>

        <div class="actions">
            <a class="btn btn-add" href="registrations?action=new">+ Thêm mới</a>
            <a class="btn btn-logout" href="login.jsp">Đăng xuất</a>
        </div>
    </div>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Mã SV</th>
            <th>Họ tên</th>
            <th>Email</th>
            <th>Ngành</th>
            <th>Môn học</th>
            <th>Học kỳ</th>
            <th>Năm học</th>
            <th>Thao tác</th>
        </tr>
        </thead>

        <tbody>
        <%
            List<Registration> list =
                (List<Registration>) request.getAttribute("registrations");

            if (list != null && !list.isEmpty()) {
                for (Registration r : list) {
        %>

        <tr>
            <td class="id">#<%= r.getId() %></td>
            <td class="student-code"><%= r.getStudentCode() %></td>
            <td><%= r.getStudentName() %></td>
            <td><%= r.getEmail() %></td>
            <td><%= r.getMajor() %></td>
            <td><%= r.getCourseName() %></td>
            <td><%= r.getSemester() %></td>
            <td><%= r.getSchoolYear() %></td>
            <td>
                <div class="table-actions">
                    <a class="btn btn-edit"
                       href="registrations?action=edit&id=<%= r.getId() %>">
                        Sửa
                    </a>

                    <a class="btn btn-delete"
                       href="registrations?action=delete&id=<%= r.getId() %>"
                       onclick="return confirm('Bạn có chắc muốn xóa đăng ký này không?');">
                        Xóa
                    </a>
                </div>
            </td>
        </tr>

        <%
                }
            } else {
        %>

        <tr>
            <td colspan="9" style="text-align:center; padding:25px;">
                Chưa có dữ liệu đăng ký môn học
            </td>
        </tr>

        <%
            }
        %>
        </tbody>
    </table>

</div>

</body>
</html>