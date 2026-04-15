<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><title>Admin Dashboard</title>
   <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style2.css">
</head>
<body>
    <h2>Welcome, Admin!</h2>
    <ul>
        <li><a href="add-course">Add Course</a></li>
        <li><a href="view-courses">View All Courses</a></li>
        <li><a href="/admin/logout">Logout</a></li>
    </ul>
</body>
</html>
