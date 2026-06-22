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
    max-width:500px;
    margin:30px auto;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(15px);
    padding:35px;
    border-radius:25px;
    box-shadow:0 8px 32px rgba(0,0,0,0.3);
}

form{
    display:flex;
    flex-direction:column;
}

h1{
    text-align:center;
    color:white;
    margin-bottom:20px;
}

label{
    color:white;
    margin-top:12px;
    font-weight:bold;
}

input{
    padding:12px;
    margin-top:5px;
    border:none;
    border-radius:10px;
    outline:none;
}

button{
    margin-top:20px;
    padding:12px;
    border:none;
    border-radius:25px;
    background:linear-gradient(45deg,#0077b6,#00b4d8);
    color:white;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform:scale(1.05);
}

.section-content{
    max-width:700px;
    margin:30px auto;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(15px);
    padding:30px;
    border-radius:25px;
    color:white;
    display:none;
}

.status{
    text-align:center;
    color:#ffd60a;
    margin-bottom:10px;
}
</style>
</head>

<body>

<div class="welcome-bar">
    <h3>📚 COURSE MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="index.jsp">Home</a>
    <a href="register.jsp">Add Course</a>
    <a href="login.jsp">Login</a>
    <a href="aboutus.jsp">About Us</a>
    <a href="contactus.jsp">Contact Us</a>
</nav>

<div id="home" class="container">

    <form action="login">

        <h1>🎓 Course Management Login</h1>

        <% if(request.getAttribute("status") != null){ %>
            <h3 class="status">
                <%=request.getAttribute("status")%>
            </h3>
        <% } %>

        <label>Email</label>
        <input type="email" name="email"
               placeholder="Enter Email" required>

        <label>Password</label>
        <input type="password" name="password"
               placeholder="Enter Password" required>

        <button type="submit">Login</button>

    </form>

</div>

<div id="about" class="section-content">
    <h2>About Us</h2>
    <br>
    <p>
        Course Management System helps educational institutions
        manage courses, trainers, schedules and student enrollments
        efficiently through a user-friendly web platform.
    </p>
</div>

<div id="contact" class="section-content">
    <h2>Contact Us</h2>
    <br>
    <p>
        Email : support@cms.com <br><br>
        Phone : +91 9876543210 <br><br>
        Address : Vijayawada, Andhra Pradesh, India
    </p>
</div>

</body>
</html>