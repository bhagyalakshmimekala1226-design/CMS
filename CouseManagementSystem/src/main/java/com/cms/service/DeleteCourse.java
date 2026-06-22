package com.cms.service;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cms.dao.CourseDAO;

@WebServlet("/deleteCourse")
public class DeleteCourse extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        CourseDAO dao = new CourseDAO();

        boolean status = dao.deleteCourse(id);

        RequestDispatcher rd = request.getRequestDispatcher("findAllCourses");

        if (status) {
            dao.commit();
            rd.forward(request, response);
        } else {
            dao.rollback();
            request.setAttribute("status", "Error in deleting course...");
            rd.forward(request, response);
        }
    }
}
