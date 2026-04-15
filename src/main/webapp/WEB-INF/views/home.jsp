<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Student Course Registration</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            background: linear-gradient(to right, #00c6ff, #0072ff);
        }
        .container {
            text-align: center;
            color: white;
        }
        h1 {
            margin-bottom: 40px;
            font-size: 36px;
        }
        .options {
            display: flex;
            justify-content: center;
            gap: 30px;
        }
        .box {
            width: 200px;
            height: 150px;
            background-color: white;
            color: #0072ff;
            font-weight: bold;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            text-decoration: none;
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
            transition: transform 0.3s;
        }
        .box:hover {
            transform: scale(1.05);
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Student Course Registration System</h1>
        <div class="options">
            <a href="${pageContext.request.contextPath}/admin/login" class="box">Admin Login</a>
            <a href="${pageContext.request.contextPath}/student/login" class="box">Student Login / Register</a>
            <a href="${pageContext.request.contextPath}/student/register" class="box"> Register</a>
        </div>
    </div>
</body>
</html>
