<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Admin Login</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/adminlogin.css">
</head>
<body>
    <h2>Admin Login</h2>
    <form method="post" action="/admin/login">
        <div>
            <label for="username">Username:</label>
            <input type="text" name="username" required id="username" /><br/>

            <label for="password">Password:</label>
            <input type="password" name="password" required id="password" /><br/>

            <button type="submit">Login</button>
        </div>
    </form>
</body>
</html>
