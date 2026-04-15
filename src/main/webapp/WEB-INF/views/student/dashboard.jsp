<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/studentdashboard.css">

<h2>Welcome, ${student.name}</h2>
<h3>Available Courses</h3>
<table>
    <tr>
        <th>Course Name</th>
        <th>Credits</th>
        <th>Register</th>
    </tr>
    <c:forEach var="course" items="${courses}">
        <tr>
            <td>${course.name}</td>
            <td>${course.credits}</td>
            <td>
                <form action="/student/register-course" method="post">
                    <input type="hidden" name="courseId" value="${course.id}">
                    <button type="submit">Register</button>
                </form>
            </td>
        </tr>
    </c:forEach>
</table>

<h3>Registered Courses</h3>
<table>
    <tr>
        <th>Course Name</th>
    </tr>
    <c:forEach var="registration" items="${registeredCourses}">
        <tr>
            <td>${registration.course.name}</td>
        </tr>
    </c:forEach>
</table>

<a href="${pageContext.request.contextPath}/student/choose-course">Choose a Course</a>
