<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Registration" %>

<%
    Registration registration = (Registration) request.getAttribute("registration");
    boolean edit = (registration != null);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= edit ? "Sửa đăng ký môn học" : "Thêm đăng ký môn học" %></title>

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
            max-width: 760px;
            margin: 0 auto;
            padding: 35px;
            border-radius: 22px;
            background: rgba(255, 255, 255, 0.9);
            box-shadow: 0 25px 60px rgba(37, 99, 235, 0.16);
            border: 1px solid rgba(255, 255, 255, 0.8);
        }

        h2 {
            margin: 0 0 25px;
            color: #123b7a;
            font-size: 28px;
            font-weight: 800;
            text-align: center;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .full {
            grid-column: span 2;
        }

        label {
            margin-bottom: 8px;
            font-weight: bold;
            color: #334155;
        }

        input {
            height: 48px;
            border: 1px solid #d4deec;
            border-radius: 10px;
            padding: 0 14px;
            font-size: 15px;
            outline: none;
        }

        input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
        }

        .buttons {
            margin-top: 28px;
            display: flex;
            gap: 12px;
            justify-content: center;
        }

        .btn {
            padding: 13px 22px;
            border-radius: 10px;
            text-decoration: none;
            border: none;
            color: white;
            font-weight: bold;
            font-size: 15px;
            cursor: pointer;
            display: inline-block;
        }

        .btn-save {
            background: linear-gradient(90deg, #2563eb, #1d4ed8);
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.3);
        }

        .btn-back {
            background: #64748b;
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

    <h2><%= edit ? "Sửa đăng ký môn học" : "Thêm đăng ký môn học" %></h2>

    <form action="registrations" method="post">

        <input type="hidden" name="action" value="<%= edit ? "update" : "insert" %>">

        <% if (edit) { %>
            <input type="hidden" name="id" value="<%= registration.getId() %>">
        <% } %>

        <div class="form-grid">

            <div class="form-group">
                <label>Mã sinh viên</label>
                <input type="text"
                       name="studentCode"
                       required
                       value="<%= edit ? registration.getStudentCode() : "" %>">
            </div>

            <div class="form-group">
                <label>Họ tên</label>
                <input type="text"
                       name="studentName"
                       required
                       value="<%= edit ? registration.getStudentName() : "" %>">
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email"
                       name="email"
                       value="<%= edit ? registration.getEmail() : "" %>">
            </div>

            <div class="form-group">
                <label>Ngành</label>
                <input type="text"
                       name="major"
                       value="<%= edit ? registration.getMajor() : "" %>">
            </div>

            <div class="form-group">
                <label>Môn học</label>
                <input type="text"
                       name="courseName"
                       required
                       value="<%= edit ? registration.getCourseName() : "" %>">
            </div>

            <div class="form-group">
                <label>Học kỳ</label>
                <input type="text"
                       name="semester"
                       value="<%= edit ? registration.getSemester() : "" %>">
            </div>

            <div class="form-group full">
                <label>Năm học</label>
                <input type="text"
                       name="schoolYear"
                       value="<%= edit ? registration.getSchoolYear() : "" %>">
            </div>

        </div>

        <div class="buttons">
            <button class="btn btn-save" type="submit">
                <%= edit ? "Cập nhật" : "Thêm mới" %>
            </button>

            <a class="btn btn-back" href="registrations">Quay lại</a>
        </div>

    </form>

</div>

</body>
</html>