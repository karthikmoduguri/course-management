<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
...

<head>

 <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/addcoursecss.css">
</head>
<form:form method="POST" modelAttribute="course" action="/admin/add-course">
    <label>Course Name:</label>
    <form:input path="name" />
    <br/>

    <label>Credits:</label>
    <form:input path="credits" />
    <br/>

    <input type="submit" value="Add Course"/>
</form:form>
