<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Student Login</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/studentlogin.css">
</head>
<body>
    <h2>Student Login</h2>
    <form action="/student/login" method="post">
        <label>Email:</label><input type="email" name="email" required><br>
        <label>Password:</label><input type="password" name="password" required><br>
        <button type="submit">Login</button>
    </form>

    <% if (request.getParameter("error") != null) { %>
        <p>Invalid credentials. Please try again.</p>
    <% } %>
</body>
</html>
