package com.cms.service;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cms.dao.CourseDAO;
import com.cms.model.Course;

@WebServlet("/findAllCourses")
public class GetAllCourses extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        CourseDAO dao = new CourseDAO();

        List<Course> courseList = dao.getAllData();

        RequestDispatcher rd = request.getRequestDispatcher("viewcourses.jsp");

        request.setAttribute("courseList", courseList);

        rd.forward(request, response);
    }
}
