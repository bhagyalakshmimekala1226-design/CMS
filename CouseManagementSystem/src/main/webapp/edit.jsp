<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Course Management System</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI', sans-serif;
}

body{
    background:linear-gradient(rgba(0,0,0,0.55),rgba(0,0,0,0.55)),
    url("https://images.unsplash.com/photo-1523240795612-9a054b0db644?w=1600");
    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;
    min-height:100vh;
    padding-top:150px;
}

.welcome-bar{
    position:fixed;
    top:0;
    width:100%;
    text-align:center;
    padding:18px;
    background:rgba(0,0,0,0.35);
    backdrop-filter:blur(10px);
    color:white;
    z-index:1000;
}

nav{
    position:fixed;
    top:70px;
    width:100%;
    display:flex;
    justify-content:center;
    gap:30px;
    padding:15px;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(10px);
    z-index:999;
}

nav a{
    color:white;
    text-decoration:none;
    font-weight:bold;
    font-size:18px;
    padding:10px 20px;
    border-radius:25px;
    transition:0.3s;
}

nav a:hover{
    background:#00b4d8;
    color:white;
}

.container{
    max-width:550px;
    margin:40px auto;
    background:rgba(255,255,255,0.18);
    backdrop-filter:blur(15px);
    padding:35px;
    border-radius:25px;
    color:white;
    box-shadow:0 8px 32px rgba(0,0,0,0.35);
}

h2,h1{
    text-align:center;
    margin-bottom:20px;
}

form{
    display:flex;
    flex-direction:column;
}

label{
    margin-top:12px;
    font-weight:bold;
}

input,
select,
textarea{
    padding:12px;
    margin-top:6px;
    border:none;
    border-radius:12px;
    outline:none;
    font-size:15px;
}

button{
    margin-top:25px;
    padding:13px;
    background:linear-gradient(45deg,#0077b6,#00b4d8);
    color:white;
    border:none;
    border-radius:25px;
    font-size:17px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform:scale(1.05);
    background:linear-gradient(45deg,#023e8a,#0096c7);
}

.status{
    color:#ffd60a;
    text-align:center;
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
    <h3>📚 WELCOME TO COURSE MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="admin.jsp">Home</a>
    <a href="findAllCourses">View Courses</a>
    <a href="searchcourse.jsp">Search Course</a>
    <a href="logout">Logout</a>
</nav>

<div class="container">
    <h2>Welcome, <%=session.getAttribute("email")%></h2>

    <form action="editCourse" method="post">

        <h1>✏️ Edit Course Here</h1>

        <% if(request.getAttribute("status") != null){ %>
            <h2 class="status"><%=request.getAttribute("status")%></h2>
        <% } %>

        <label>Course Id</label>
        <input type="text" name="id"
               value="<%=request.getParameter("id")%>" readonly required>

        <label>Course Name</label>
        <input type="text" name="courseName"
               value="<%=request.getParameter("courseName")%>" required>

        <label>Trainer Name</label>
        <input type="text" name="trainerName"
               value="<%=request.getParameter("trainerName")%>" required>

        <label>Duration</label>
        <input type="text" name="duration"
               value="<%=request.getParameter("duration")%>" required>

        <label>Fees</label>
        <input type="number" step="0.01" name="fees"
               value="<%=request.getParameter("fees")%>" required>

        <label>Mode</label>
        <select name="mode" required>
            <option value="<%=request.getParameter("mode")%>">
                <%=request.getParameter("mode")%>
            </option>
            <option value="Online">Online</option>
            <option value="Offline">Offline</option>
            <option value="Hybrid">Hybrid</option>
        </select>

        <label>Description</label>
        <textarea name="description" rows="3" required><%=request.getParameter("description")%></textarea>

        <button type="submit">Update Course</button>
    </form>
</div>

</body>
</html>