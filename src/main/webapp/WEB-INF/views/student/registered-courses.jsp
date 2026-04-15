<h2>Your Registered Courses</h2>
<table border="1">
    <tr>
        <th>Course Name</th>
    </tr>
    <c:forEach var="registration" items="${registeredCourses}">
        <tr>
            <td>${registration.course.name}</td>
        </tr>
    </c:forEach>
</table>
