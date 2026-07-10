<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #f7fbff, #eef5ff, #dbeafe);
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
        }

        .shape {
            position: absolute;
            background: #bcd7ff;
            opacity: 0.65;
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
            position: absolute;
            color: #a9c8f8;
            font-size: 90px;
            opacity: 0.7;
        }

        .book {
            left: 120px;
            top: 300px;
        }

        .cap {
            right: 170px;
            top: 170px;
        }

        .check {
            right: 160px;
            top: 370px;
        }

        .login-box {
            width: 520px;
            padding: 45px 55px;
            background: rgba(255, 255, 255, 0.92);
            border-radius: 22px;
            box-shadow: 0 25px 60px rgba(37, 99, 235, 0.18);
            text-align: center;
            z-index: 2;
        }

        .main-icon {
            font-size: 58px;
            color: #2563eb;
            margin-bottom: 12px;
        }

        h1 {
            margin: 0;
            color: #123b7a;
            font-size: 34px;
            font-weight: 800;
            line-height: 1.35;
        }

        .line {
            margin: 25px auto 35px;
            width: 100%;
            height: 1px;
            background: #dbe4f3;
            position: relative;
        }

        .line::after {
            content: "";
            width: 8px;
            height: 8px;
            background: #2563eb;
            border-radius: 50%;
            position: absolute;
            left: 50%;
            top: -4px;
            transform: translateX(-50%);
        }

        .input-box {
            position: relative;
            margin-bottom: 22px;
        }

        .input-box span {
            position: absolute;
            top: 50%;
            left: 18px;
            transform: translateY(-50%);
            color: #6b7280;
            font-size: 20px;
        }

        input {
            width: 100%;
            height: 58px;
            border: 1px solid #d4deec;
            border-radius: 10px;
            padding-left: 55px;
            font-size: 17px;
            outline: none;
            color: #374151;
        }

        input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
        }

        button {
            width: 100%;
            height: 58px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(90deg, #2563eb, #1d4ed8);
            color: white;
            font-size: 20px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
        }

        button:hover {
            opacity: 0.92;
        }

        .or {
            display: flex;
            align-items: center;
            gap: 18px;
            color: #8a94a6;
            margin: 28px 0 18px;
            font-size: 20px;
        }

        .or::before,
        .or::after {
            content: "";
            flex: 1;
            height: 1px;
            background: #dbe4f3;
        }

        .link {
            font-size: 18px;
            color: #4b5563;
        }

        .link a {
            color: #2563eb;
            text-decoration: none;
            font-weight: bold;
        }

        .error {
            color: red;
            margin-top: 12px;
        }
    </style>
</head>
<body>

<div class="shape top"></div>
<div class="shape bottom"></div>

<div class="icon book">📖</div>
<div class="icon cap">🎓</div>
<div class="icon check">📋</div>

<div class="login-box">
    <div class="main-icon">📘</div>

    <h1>HỆ THỐNG<br>QUẢN LÝ ĐĂNG KÝ MÔN HỌC</h1>

    <div class="line"></div>

    <form action="login" method="post">
        <div class="input-box">
            <span>👤</span>
            <input type="text" name="username" placeholder="Nhập Username" required>
        </div>

        <div class="input-box">
            <span>🔒</span>
            <input type="password" name="password" placeholder="Nhập mật khẩu" required>
        </div>

        <button type="submit">Đăng nhập</button>
    </form>

    <p class="error">${error}</p>

    <div class="or">hoặc</div>

    <div class="link">
        Chưa có tài khoản?
        <a href="register.jsp">Đăng ký ngay</a>
    </div>
</div>

</body>
</html>