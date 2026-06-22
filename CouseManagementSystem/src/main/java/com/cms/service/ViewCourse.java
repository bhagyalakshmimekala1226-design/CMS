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
import com.cms.model.Course;

@WebServlet("/viewCourse")
public class ViewCourse extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(true);

        String courseName =
                (String) session.getAttribute("courseName");

        CourseDAO dao = new CourseDAO();

        Course course =
                dao.searchCourse(courseName);

        RequestDispatcher rd =
                request.getRequestDispatcher("viewCourse.jsp");

        request.setAttribute("course", course);

        rd.forward(request, response);
    }
}