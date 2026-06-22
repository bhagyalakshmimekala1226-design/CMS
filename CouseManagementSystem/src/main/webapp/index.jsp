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
    max-width:700px;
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
    margin-bottom:20px;
}

.container p{
    font-size:18px;
    line-height:1.6;
}

.btn-box{
    margin-top:25px;
}

.btn-box a{
    display:inline-block;
    margin:10px;
    padding:12px 25px;
    background:linear-gradient(45deg,#0077b6,#00b4d8);
    color:white;
    text-decoration:none;
    border-radius:25px;
    font-weight:bold;
    transition:0.3s;
}

.btn-box a:hover{
    transform:scale(1.08);
    background:linear-gradient(45deg,#023e8a,#0096c7);
}
</style>
</head>

<body>

<div class="welcome-bar">
    <h3>📚 WELCOME TO COURSE MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="index.jsp">Home</a>
    <a href="register.jsp">Add Course</a>
    <a href="login.jsp">Login</a>
    <a href="aboutus.jsp">About Us</a>
    <a href="contactus.jsp">Contact Us</a>
</nav>

<div class="container">
    <h1>🎓 Course Management System</h1>

    <p>
        Welcome to the Course Management System.  
        This platform helps manage courses, trainers, course duration,
        fees, and learning modes in an easy and organized way.
    </p>

    <div class="btn-box">
        <a href="register.jsp">Add Course</a>
        <a href="login.jsp">Login</a>
    </div>
</div>

</body>
</html>