<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/studentcoursechoose.css">

<h2>Choose a Course</h2>

<c:if test="${empty courses}">
    <p>No courses available at the moment.</p>
</c:if>

<c:if test="${not empty courses}">
    <form action="${pageContext.request.contextPath}/student/register-course" method="post">
        <table>
            <tr>
                <th>Select</th>
                <th>Course Name</th>
                <th>Credits</th>
            </tr>
            <c:forEach var="course" items="${courses}">
                <tr>
                    <td>
                        <input type="radio" name="courseId" value="${course.id}" required />
                    </td>
                    <td>${course.name}</td>
                    <td>${course.credits}</td>
                </tr>
            </c:forEach>
        </table>
        <br/>
        <input type="submit" value="Register" />
    </form>
</c:if>

<br/>
<a href="${pageContext.request.contextPath}/student/dashboard">Back to Dashboard</a>
