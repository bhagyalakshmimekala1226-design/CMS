<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Course Management System - Contact Us</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:linear-gradient(rgba(0,0,0,0.5),rgba(0,0,0,0.5)),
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
    background:rgba(0,0,0,0.3);
    backdrop-filter:blur(10px);
    color:white;
    z-index:1000;
}

.welcome-bar h3{
    font-size:28px;
}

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
    border-radius:25px;
    transition:0.3s;
}

nav a:hover{
    background:#00b4d8;
    color:white;
}

.container{
    max-width:650px;
    margin:40px auto;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(15px);
    padding:40px;
    border-radius:25px;
    text-align:center;
    color:white;
    box-shadow:0 8px 32px rgba(0,0,0,0.3);
}

.container h1{
    margin-bottom:25px;
    font-size:35px;
}

.contact-card{
    background:rgba(255,255,255,0.2);
    padding:25px;
    border-radius:20px;
    margin-top:20px;
}

.contact-card p{
    font-size:18px;
    line-height:2;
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

    <h1>📞 Contact Us</h1>

    <div class="contact-card">

        <p>
            📧 <strong>Email:</strong> support@cms.com
        </p>

        <p>
            📱 <strong>Phone:</strong> +91 9876543210
        </p>

        <p>
            📍 <strong>Address:</strong><br>
            Course Management System<br>
            MG Road, Vijayawada<br>
            Andhra Pradesh, India
        </p>

        <p>
            🌐 <strong>Website:</strong> www.cmsportal.com
        </p>

    </div>

</div>

</body>
</html>