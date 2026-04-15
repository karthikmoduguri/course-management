<h2>Student Registration</h2>
<head>
    <title>Student Registration</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/studentregister.css">
</head>
<form action="/student/register" method="post">
    <label>Name:</label><input type="text" name="name" required><br>
    <label>Email:</label><input type="email" name="email" required><br>
    <label>Password:</label><input type="password" name="password" required><br>
    <button type="submit">Register</button>
</form>
