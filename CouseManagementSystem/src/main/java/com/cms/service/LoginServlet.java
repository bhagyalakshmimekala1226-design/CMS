package com.cms.service;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.cms.dao.CourseDAO;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        HttpSession session = request.getSession(true);

        CourseDAO dao = new CourseDAO();

        // Admin Login
        if (email.equals("admin@gmail.com")
                && password.equals("admin123")) {

            session.setAttribute("email", email);
            response.sendRedirect("admin.jsp");

        } else {

            boolean status = dao.checkLogin(email, password);

            if (status) {

                session.setAttribute("email", email);
                response.sendRedirect("course.jsp");

            } else {

                RequestDispatcher rd =
                        request.getRequestDispatcher("login.jsp");

                request.setAttribute(
                        "status",
                        "Invalid Credentials");

                rd.forward(request, response);
            }
        }
    }
}


//
//create database datacms;
//
//use datacms;
//
//create table course(
//    id int primary key auto_increment,
//    course_name varchar(100),
//    trainer_name varchar(100),
//    duration varchar(50),
//    fees double,
//    mode varchar(50),
//    description varchar(500)
//);
//
//create table admin(
//    id int primary key auto_increment,
//    email varchar(100),
//    password varchar(100)
//);
//
//insert into admin(email,password)
//values('admin@gmail.com','admin123');