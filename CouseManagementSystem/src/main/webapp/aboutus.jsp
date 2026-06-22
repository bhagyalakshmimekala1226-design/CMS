<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Course Management System - About Us</title>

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
    max-width:750px;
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
    line-height:1.8;
}

.cards{
    display:flex;
    justify-content:center;
    gap:20px;
    margin-top:30px;
    flex-wrap:wrap;
}

.card{
    width:190px;
    padding:20px;
    background:rgba(255,255,255,0.20);
    border-radius:20px;
    transition:0.3s;
}

.card:hover{
    transform:scale(1.08);
    background:rgba(255,255,255,0.30);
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
    <h1>📖 About Us</h1>

    <p>
        The Course Management System is a simple and efficient web-based platform
        designed to manage courses, trainers, course duration, fees, and learning modes.
        It helps institutions organize course information in a clean and user-friendly way.
    </p>

    <div class="cards">
        <div class="card">
            <h3>📘 Courses</h3>
            <p>Manage all course details easily.</p>
        </div>

        <div class="card">
            <h3>👨‍🏫 Trainers</h3>
            <p>Maintain trainer information.</p>
        </div>

        <div class="card">
            <h3>🎓 Learning</h3>
            <p>Support online, offline, and hybrid modes.</p>
        </div>
    </div>
</div>

</body>
</html>