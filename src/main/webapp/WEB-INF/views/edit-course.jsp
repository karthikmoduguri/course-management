<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Edit Course</h2>
<head>
    <title>Edit Course</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/edit-course.css">
</head>
<form action="${pageContext.request.contextPath}/admin/edit-course/${course.id}" method="post">
    <label>Course Name:</label>
    <input type="text" name="name" value="${course.name}" required><br><br>

    <button type="submit">Update</button>
</form>

<br>
<a href="${pageContext.request.contextPath}/admin/view-courses">Back to Courses</a>
