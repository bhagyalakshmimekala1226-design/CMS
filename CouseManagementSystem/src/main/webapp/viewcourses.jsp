<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>📚 Course Management System</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background-image: url("https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=1600");
    background-size: cover;
    background-position: center;
    min-height: 100vh;
    padding-top: 150px;
}

.welcome-bar {
    position: fixed;
    top: 0;
    width: 100%;
    text-align: center;
    padding: 15px;
    color: white;
    z-index: 1000;
}

nav {
    position: fixed;
    top: 60px;
    width: 100%;
    display: flex;
    justify-content: center;
    gap: 30px;
    padding: 15px;
    z-index: 999;
}

nav a {
    color: white;
    text-decoration: none;
    font-weight: bold;
    font-size: 18px;
}

nav a:hover {
    color: bisque;
    text-decoration: underline;
}

.container {
    max-width: 1100px;
    margin: 30px auto;
    background: rgba(255,255,255,0.85);
    padding: 30px;
    border-radius: 25px;
    border: 2px solid #333;
    box-shadow: 0 4px 15px rgba(0,0,0,0.3);
    overflow-x: auto;
}

h2 {
    text-align: center;
    margin-bottom: 25px;
    color: darkslategray;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: white;
}

th {
    background-color: #1d3557;
    color: white;
    padding: 12px;
}

td {
    padding: 10px;
    text-align: center;
}

tr:nth-child(even) {
    background-color: #f2f2f2;
}

td a {
    text-decoration: none;
    font-weight: bold;
    color: #0077b6;
}

td a:hover {
    color: red;
}
</style>
</head>

<body>

<%
String email = (String)session.getAttribute("email");
if(email == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<div class="welcome-bar">
    <h3>🎓 WELCOME TO COURSE MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="admin.jsp">Home</a>
    <a href="findAllCourses">View Courses</a>
    <a href="searchcourse.jsp">Search Course</a>
    <a href="register.jsp">Add Course</a>
    <a href="logout">Logout</a>
</nav>

<div class="container">
    <h2>Welcome to <%=session.getAttribute("email")%></h2>

    <table border="1">
        <tr>
            <th>Course Id</th>
            <th>Course Name</th>
            <th>Trainer Name</th>
            <th>Duration</th>
            <th>Fees</th>
            <th>Mode</th>
            <th>Description</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>

        <c:forEach items="${courseList}" var="course">
            <tr>
                <td>${course.id}</td>
                <td>${course.courseName}</td>
                <td>${course.trainerName}</td>
                <td>${course.duration}</td>
                <td>${course.fees}</td>
                <td>${course.mode}</td>
                <td>${course.description}</td>

                <td>
                    <a href="edit.jsp?id=${course.id}&courseName=${course.courseName}&trainerName=${course.trainerName}&duration=${course.duration}&fees=${course.fees}&mode=${course.mode}&description=${course.description}">
                        Edit
                    </a>
                </td>

                <td>
                    <a href="deleteCourse?id=${course.id}">
                        Delete
                    </a>
                </td>
            </tr>
        </c:forEach>
    </table>
</div>

</body>
</html>