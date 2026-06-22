<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Course Management System</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    background: linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)),
    url("https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=1600");
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    min-height: 100vh;
    padding-top: 150px;
}

.welcome-bar {
    position: fixed;
    top: 0;
    width: 100%;
    text-align: center;
    padding: 18px 0;
    font-size: 24px;
    font-weight: bold;
    color: white;
    background: rgba(0,0,0,0.35);
    backdrop-filter: blur(10px);
    z-index: 1000;
}

nav {
    position: fixed;
    top: 65px;
    width: 100%;
    display: flex;
    justify-content: center;
    gap: 30px;
    padding: 15px 0;
    background: rgba(255,255,255,0.12);
    backdrop-filter: blur(10px);
    z-index: 999;
}

nav a {
    color: white;
    text-decoration: none;
    font-weight: bold;
    font-size: 18px;
    padding: 10px 18px;
    border-radius: 25px;
    transition: 0.3s;
}

nav a:hover {
    background: #00b4d8;
    color: white;
    transform: translateY(-3px);
}

.container {
    max-width: 500px;
    margin: 40px auto;
    background: rgba(255,255,255,0.18);
    backdrop-filter: blur(15px);
    padding: 35px;
    border-radius: 25px;
    border: 1px solid rgba(255,255,255,0.3);
    box-shadow: 0 8px 32px rgba(0,0,0,0.35);
}

h2 {
    text-align: center;
    color: white;
    margin-bottom: 20px;
}

form {
    display: flex;
    flex-direction: column;
}

form h1 {
    text-align: center;
    color: white;
    font-size: 26px;
    margin-bottom: 20px;
}

.status {
    color: #ffdd00;
    text-align: center;
    margin-bottom: 15px;
    font-size: 20px;
}

label {
    margin-top: 12px;
    font-weight: bold;
    color: white;
}

input {
    padding: 13px;
    margin-top: 8px;
    border: none;
    outline: none;
    border-radius: 12px;
    font-size: 16px;
}

input:focus {
    border: 2px solid #00b4d8;
}

button {
    margin-top: 25px;
    padding: 13px;
    background: linear-gradient(45deg, #0077b6, #00b4d8);
    color: white;
    border: none;
    border-radius: 25px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: linear-gradient(45deg, #023e8a, #0096c7);
    transform: scale(1.05);
}
</style>
</head>

<body>

<%
String email = (String)session.getAttribute("email");
if(email == null){
    response.sendRedirect("login.jsp");
}
%>

<div class="welcome-bar">
    <h3>📚 WELCOME TO COURSE MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="admin.jsp">Home</a>
    <a href="findAllCourses">View Courses</a>
    <a href="searchCourse.jsp">Search Course</a>
    <a href="logout">Logout</a>
</nav>

<div class="container">
    <h2>Welcome, <%=session.getAttribute("email")%></h2>

    <form action="findCourseByName">
        <h1>Search Course Here</h1>

        <% if(request.getAttribute("status") != null){ %>
            <h3 class="status"><%=request.getAttribute("status")%></h3>
        <% } %>

        <label>Course Name</label>
        <input type="text" name="courseName" placeholder="Enter course name" required>

        <button type="submit">Search Course</button>
    </form>
</div>

</body>
</html>