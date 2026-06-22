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
    transform:translateY(-3px);
}

.container{
    max-width:800px;
    margin:40px auto;
    background:rgba(255,255,255,0.18);
    backdrop-filter:blur(15px);
    padding:40px;
    border-radius:25px;
    color:white;
    text-align:center;
    box-shadow:0 8px 32px rgba(0,0,0,0.35);
}

.container h1{
    font-size:36px;
    margin-bottom:15px;
}

.container h2{
    font-size:23px;
    margin-bottom:25px;
}

.card-box{
    display:flex;
    justify-content:center;
    gap:20px;
    flex-wrap:wrap;
    margin-top:30px;
}

.card{
    width:220px;
    padding:25px;
    background:rgba(255,255,255,0.20);
    border-radius:20px;
    transition:0.3s;
}

.card:hover{
    transform:scale(1.08);
    background:rgba(255,255,255,0.30);
}

.card h3{
    margin-bottom:10px;
}

.card a{
    color:white;
    text-decoration:none;
    font-weight:bold;
}

@media(max-width:768px){
    nav{
        flex-wrap:wrap;
        gap:10px;
    }

    .container{
        width:90%;
    }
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
    <a href="register.jsp">Add Course</a>
    <a href="logout">Logout</a>
</nav>

<div class="container">

    <h1>🛠️ Admin Dashboard</h1>

    <h2>
        Welcome,
        <%= session.getAttribute("email") %>
    </h2>

    <p>
        Manage course details, trainer information,
        course duration, fees, mode, and course records
        from this dashboard.
    </p>

    <div class="card-box">

        <div class="card">
            <h3>📘 Courses</h3>
            <a href="findAllCourses">View Courses</a>
        </div>

        <div class="card">
            <h3>➕ Add Course</h3>
            <a href="register.jsp">Add New</a>
        </div>

        <div class="card">
            <h3>🔍 Search</h3>
            <a href="searchcourse.jsp">Search Course</a>
        </div>

    </div>

</div>

</body>
</html>


