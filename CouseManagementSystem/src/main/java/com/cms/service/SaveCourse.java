//package com.cms.service;
//
//import java.io.IOException;
//
//import javax.servlet.RequestDispatcher;
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//
//import com.cms.dao.CourseDAO;
//import com.cms.model.Course;
//
//@WebServlet("/saveCourse")
//public class SaveCourse extends HttpServlet {
//
//    protected void doGet(HttpServletRequest request,
//            HttpServletResponse response)
//            throws ServletException, IOException {
//
//        Course obj = new Course();
//
//        obj.setCourseName(request.getParameter("courseName"));
//        obj.setTrainerName(request.getParameter("trainerName"));
//        obj.setDuration(request.getParameter("duration"));
//        obj.setFees(Double.parseDouble(request.getParameter("fees")));
//        obj.setMode(request.getParameter("mode"));
//        obj.setDescription(request.getParameter("description"));
//
//        CourseDAO dao = new CourseDAO();
//
//        boolean status = dao.saveCourse(obj);
//
//        RequestDispatcher rd =
//                request.getRequestDispatcher("register.jsp");
//
//        if (status) {
//
//            dao.commit();
//
//            request.setAttribute(
//                    "status",
//                    "Course Added Successfully...");
//
//            rd.forward(request, response);
//
//        } else {
//
//            dao.rollback();
//
//            request.setAttribute(
//                    "status",
//                    "Error in Adding Course...");
//
//            rd.forward(request, response);
//        }
//    }
//}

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

@WebServlet("/saveCourse")
public class SaveCourse extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Course obj = new Course();

        obj.setCourseName(request.getParameter("courseName"));
        obj.setTrainerName(request.getParameter("trainerName"));
        obj.setDuration(request.getParameter("duration"));
        obj.setFees(Double.parseDouble(request.getParameter("fees")));
        obj.setMode(request.getParameter("mode"));
        obj.setDescription(request.getParameter("description"));

        CourseDAO dao = new CourseDAO();

        boolean status = dao.saveCourse(obj);

        RequestDispatcher rd = request.getRequestDispatcher("register.jsp");

        if (status) {
            dao.commit();
            request.setAttribute("status", "Course Added Successfully...");
        } else {
            dao.rollback();
            request.setAttribute("status", "Error in Adding Course...");
        }

        rd.forward(request, response);
    }

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doPost(request, response);
    }
}
