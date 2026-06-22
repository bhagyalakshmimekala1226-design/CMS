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
//@WebServlet("/editCourse")
//public class EditCourse extends HttpServlet {
//
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        Course obj = new Course();
//
//        obj.setId(Integer.parseInt(request.getParameter("id")));
//        obj.setCourseName(request.getParameter("courseName"));
//        obj.setTrainerName(request.getParameter("trainerName"));
//        obj.setDuration(request.getParameter("duration"));
//        obj.setFees(Double.parseDouble(request.getParameter("fees")));
//        obj.setMode(request.getParameter("mode"));
//        obj.setDescription(request.getParameter("description"));
//
//        CourseDAO dao = new CourseDAO();
//
//        boolean status = dao.editCourse(obj);
//
//        RequestDispatcher rd = request.getRequestDispatcher("findAllCourses");
//
//        if (status) {
//            dao.commit();
//            rd.forward(request, response);
//        } else {
//            dao.rollback();
//            rd = request.getRequestDispatcher("edit.jsp");
//            request.setAttribute("status", "Error in updating course...");
//            rd.forward(request, response);
//        }
//    }
//}
//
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
//@WebServlet("/editCourse")
//public class EditCourse extends HttpServlet {
//
//    protected void doPost(HttpServletRequest request,
//            HttpServletResponse response)
//            throws ServletException, IOException {
//
//        Course obj = new Course();
//
//        obj.setId(Integer.parseInt(request.getParameter("id")));
//        obj.setCourseName(request.getParameter("courseName"));
//        obj.setTrainerName(request.getParameter("trainerName"));
//        obj.setDuration(request.getParameter("duration"));
//        obj.setFees(Double.parseDouble(request.getParameter("fees")));
//        obj.setMode(request.getParameter("mode"));
//        obj.setDescription(request.getParameter("description"));
//
//        CourseDAO dao = new CourseDAO();
//
//        boolean status = dao.editCourse(obj);
//
//        RequestDispatcher rd = request.getRequestDispatcher("findAllCourses");
//
//        if (status) {
//            dao.commit();
//            rd.forward(request, response);
//        } else {
//            dao.rollback();
//            rd = request.getRequestDispatcher("edit.jsp");
//            request.setAttribute("status", "Error in updating course...");
//            rd.forward(request, response);
//        }
//    }
//
//    protected void doGet(HttpServletRequest request,
//            HttpServletResponse response)
//            throws ServletException, IOException {
//
//        doPost(request, response);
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

@WebServlet("/editCourse")
public class EditCourse extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Course obj = new Course();

        obj.setId(Integer.parseInt(request.getParameter("id")));
        obj.setCourseName(request.getParameter("courseName"));
        obj.setTrainerName(request.getParameter("trainerName"));
        obj.setDuration(request.getParameter("duration"));
        obj.setFees(Double.parseDouble(request.getParameter("fees")));
        obj.setMode(request.getParameter("mode"));
        obj.setDescription(request.getParameter("description"));

        CourseDAO dao = new CourseDAO();

        boolean status = dao.editCourse(obj);

        if (status) {
            dao.commit();
            response.sendRedirect("findAllCourses");
        } else {
            dao.rollback();
            request.setAttribute("status", "Error in updating course...");
            RequestDispatcher rd = request.getRequestDispatcher("edit.jsp");
            rd.forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doPost(request, response);
    }
}