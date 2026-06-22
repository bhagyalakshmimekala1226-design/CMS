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
    font-family:'Segoe UI',sans-serif;
}

body{
    background:linear-gradient(rgba(0,0,0,0.5),rgba(0,0,0,0.5)),
    url("https://images.unsplash.com/photo-1509062522246-3755977927d7?w=1600");
    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;
    min-height:100vh;
    padding-top:140px;
}

/* Welcome Bar */

.welcome-bar{
    position:fixed;
    top:0;
    width:100%;
    text-align:center;
    padding:18px;
    background:rgba(0,0,0,0.3);
    backdrop-filter:blur(10px);
    color:white;
    z-index:1000;
    box-shadow:0 2px 10px rgba(0,0,0,0.3);
}

.welcome-bar h3{
    font-size:28px;
    letter-spacing:2px;
}

/* Navbar */

nav{
    position:fixed;
    top:70px;
    width:100%;
    display:flex;
    justify-content:center;
    gap:25px;
    padding:15px;
    background:rgba(255,255,255,0.1);
    backdrop-filter:blur(10px);
    z-index:999;
}

nav a{
    color:white;
    text-decoration:none;
    font-size:18px;
    font-weight:bold;
    padding:10px 20px;
    border-radius:30px;
    transition:0.3s;
}

nav a:hover{
    background:#00b4d8;
    color:white;
    transform:translateY(-3px);
}

/* Container */

.container{
    width:90%;
    max-width:1200px;
    margin:30px auto;
    padding:30px;
    border-radius:25px;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(15px);
    box-shadow:0 8px 32px rgba(0,0,0,0.3);
}

.container h2{
    text-align:center;
    color:white;
    margin-bottom:25px;
    font-size:30px;
}

/* Table */

table{
    width:100%;
    border-collapse:collapse;
    background:white;
    border-radius:15px;
    overflow:hidden;
}

th{
    background:linear-gradient(45deg,#0077b6,#0096c7);
    color:white;
    padding:15px;
}

td{
    padding:12px;
    text-align:center;
}

tr:nth-child(even){
    background:#f5f5f5;
}

tr:hover{
    background:#caf0f8;
    transition:0.3s;
}

/* Buttons */

.edit-btn{
    background:#2ecc71;
    color:white;
    padding:8px 15px;
    border-radius:20px;
    text-decoration:none;
}

.edit-btn:hover{
    background:#27ae60;
}

.delete-btn{
    background:#e74c3c;
    color:white;
    padding:8px 15px;
    border-radius:20px;
    text-decoration:none;
}

.delete-btn:hover{
    background:#c0392b;
}

/* Responsive */

@media(max-width:768px){

    nav{
        flex-wrap:wrap;
        gap:10px;
    }

    table{
        font-size:12px;
    }

    th,td{
        padding:8px;
    }

    .container h2{
        font-size:22px;
    }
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
    <h3>📚 COURSE MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="admin.jsp">Home</a>
    <a href="findAllCourses">View Courses</a>
    <a href="searchCourse.jsp">Search Course</a>
    <a href="addCourse.jsp">Add Course</a>
    <a href="logout">Logout</a>
</nav>

<div class="container">

```
<h2>🎓 Welcome, <%=session.getAttribute("email")%></h2>

<table border="1">
    <tr>
        <th>Course ID</th>
        <th>Course Name</th>
        <th>Trainer Name</th>
        <th>Duration</th>
        <th>Fees</th>
        <th>Mode</th>
        <th>Description</th>
        <th>Edit</th>
        <th>Delete</th>
    </tr>

    <tr>
        <td>${course.id}</td>
        <td>${course.courseName}</td>
        <td>${course.trainerName}</td>
        <td>${course.duration}</td>
        <td>${course.fees}</td>
        <td>${course.mode}</td>
        <td>${course.description}</td>

        <td>
            <a href="editCourse.jsp?id=${course.id}" class="edit-btn">
                Edit
            </a>
        </td>

        <td>
            <a href="deleteCourse?id=${course.id}" class="delete-btn">
                Delete
            </a>
        </td>
    </tr>

</table>
```

</div>

</body>
</html>
