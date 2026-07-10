<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng ký tài khoản</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial,sans-serif;
        }

        body{

            min-height:100vh;

            display:flex;
            justify-content:center;
            align-items:center;

            background:linear-gradient(135deg,#f8fbff,#edf5ff,#d9e9ff);

            overflow:hidden;
        }

        .shapeTop{

            position:absolute;

            width:280px;
            height:170px;

            background:#c6dbff;

            top:-40px;
            right:-30px;

            border-radius:0 0 0 120px;

        }

        .shapeBottom{

            position:absolute;

            width:320px;
            height:180px;

            background:#c6dbff;

            left:-40px;
            bottom:-40px;

            border-radius:0 120px 0 0;

        }

        .icon{

            position:absolute;

            font-size:85px;

            opacity:.30;

        }

        .icon1{

            left:120px;
            top:260px;

        }

        .icon2{

            right:180px;
            top:170px;

        }

        .icon3{

            right:160px;
            bottom:170px;

        }

        .card{

            width:520px;

            background:white;

            border-radius:22px;

            padding:45px;

            text-align:center;

            box-shadow:0 20px 60px rgba(0,0,0,.12);

            z-index:10;

        }

        .logo{

            font-size:60px;

            color:#2563eb;

            margin-bottom:15px;

        }

        h1{

            color:#0f3f87;

            font-size:36px;

            margin-bottom:10px;

            line-height:1.3;

        }

        hr{

            border:none;

            height:1px;

            background:#d7e3f7;

            margin:25px 0;

        }

        .input{

            position:relative;

            margin-bottom:20px;

        }

        .input span{

            position:absolute;

            left:18px;

            top:50%;

            transform:translateY(-50%);

            font-size:20px;

        }

        .input input{

            width:100%;

            height:56px;

            border:1px solid #d5dceb;

            border-radius:10px;

            padding-left:55px;

            font-size:17px;

            outline:none;

        }

        .input input:focus{

            border:1px solid #2563eb;

        }

        button{

            width:100%;

            height:56px;

            border:none;

            border-radius:10px;

            background:#2563eb;

            color:white;

            font-size:20px;

            font-weight:bold;

            cursor:pointer;

        }

        button:hover{

            background:#1d4ed8;

        }

        .line{

            display:flex;

            align-items:center;

            margin:25px 0;

            color:#8a8a8a;

        }

        .line::before,
        .line::after{

            content:"";

            flex:1;

            height:1px;

            background:#ddd;

        }

        .line span{

            margin:0 15px;

        }

        .bottom{

            font-size:18px;

        }

        .bottom a{

            text-decoration:none;

            color:#2563eb;

            font-weight:bold;

        }

        .error{

            color:red;

            margin-top:12px;

        }

    </style>

</head>

<body>

<div class="shapeTop"></div>

<div class="shapeBottom"></div>

<div class="icon icon1">📖</div>

<div class="icon icon2">🎓</div>

<div class="icon icon3">📋</div>

<div class="card">

    <div class="logo">📘</div>

    <h1>
        HỆ THỐNG<br>
        QUẢN LÝ ĐĂNG KÝ MÔN HỌC
    </h1>

    <hr>

    <form action="register" method="post">

        <div class="input">

            <span>👤</span>

            <input
                    type="text"
                    name="username"
                    placeholder="Nhập Username"
                    required>

        </div>

        <div class="input">

            <span>🔒</span>

            <input
                    type="password"
                    name="password"
                    placeholder="Nhập mật khẩu"
                    required>

        </div>

        <button type="submit">

            Đăng ký

        </button>

    </form>

    <p class="error">${error}</p>

    <div class="line">

        <span>hoặc</span>

    </div>

    <div class="bottom">

        Đã có tài khoản?

        <a href="login.jsp">

            Đăng nhập

        </a>

    </div>

</div>

</body>

</html>