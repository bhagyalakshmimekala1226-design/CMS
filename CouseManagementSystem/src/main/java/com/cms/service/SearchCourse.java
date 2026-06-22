package com.cms.service;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cms.dao.CourseDAO;
import com.cms.model.Course;

@WebServlet("/findCourseByName")
public class SearchCourse extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String courseName =
                request.getParameter("courseName");

        CourseDAO dao = new CourseDAO();

        Course course =
                dao.searchCourse(courseName);

        if (course.getId() != 0) {

            RequestDispatcher rd =
                    request.getRequestDispatcher("viewcourse.jsp");

            request.setAttribute("course", course);

            rd.forward(request, response);

        } else {

            RequestDispatcher rd =
                    request.getRequestDispatcher("searchcourse.jsp");

            request.setAttribute(
                    "status",
                    "Course Not Found...");

            rd.forward(request, response);
        }
    }
}