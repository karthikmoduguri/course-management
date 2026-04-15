<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<head>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
</head>

<h2>All Courses</h2>

<table border="1">
    <tr>
        <th>Name of the Course</th>
        <th>Credits</th>
        <th>Actions</th>
    </tr>

    <!-- Check if courses list is not empty -->
    <c:if test="${not empty courses}">
        <c:forEach var="course" items="${courses}">
            <tr>
                <td>${course.name}</td>
                <td>${course.credits}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/admin/edit-course/${course.id}">Edit</a> |
                    <a href="${pageContext.request.contextPath}/admin/delete-course/${course.id}"
                       onclick="return confirm('Are you sure you want to delete this course?');">
                       Delete
                    </a>
                </td>
            </tr>
        </c:forEach>
    </c:if>

    <!-- If no courses found, show a message -->
    <c:if test="${empty courses}">
        <tr>
            <td colspan="3">No courses available.</td>
        </tr>
    </c:if>
</table>

<br>
<a href="${pageContext.request.contextPath}/admin/dashboard">Back to Dashboard</a>
