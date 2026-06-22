//package com.cms.dao;
//
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//import java.sql.SQLException;
//import java.util.ArrayList;
//import java.util.List;
//
//import com.cms.model.Course;
//
//public class CourseDAO {
//
//    Connection connection = null;
//
//    public boolean saveCourse(Course obj) {
//        connection = ConnectionManager.getConnection();
//
//        String query = "insert into course(course_name, course_code, instructor, duration, fee, category, description) values(?,?,?,?,?,?,?)";
//
//        try {
//            PreparedStatement statement = connection.prepareStatement(query);
//
//            statement.setString(1, obj.getCourseName());
//            statement.setString(2, obj.getCourseCode());
//            statement.setString(3, obj.getInstructor());
//            statement.setInt(4, obj.getDuration());
//            statement.setDouble(5, obj.getFee());
//            statement.setString(6, obj.getCategory());
//            statement.setString(7, obj.getDescription());
//
//            int count = statement.executeUpdate();
//            return count != 0;
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return false;
//    }
//
//    public void commit() {
//        try {
//            connection.commit();
//            connection.close();
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//    }
//
//    public void rollback() {
//        try {
//            connection.rollback();
//            connection.close();
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//    }
//
//    public boolean checkLogin(String email, String password) {
//        Connection connection = ConnectionManager.getConnection();
//
//        String query = "select count(*) from admin where email = ? and password = ?";
//        int count = 0;
//
//        try {
//            connection.setAutoCommit(true);
//
//            PreparedStatement ps = connection.prepareStatement(query);
//            ps.setString(1, email);
//            ps.setString(2, password);
//
//            ResultSet set = ps.executeQuery();
//
//            if (set.next()) {
//                count = set.getInt(1);
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return count == 1;
//    }
//
//    public List<Course> getAllData() {
//        Connection connection = ConnectionManager.getConnection();
//
//        List<Course> courseList = new ArrayList<Course>();
//
//        String query = "select * from course";
//
//        try {
//            connection.setAutoCommit(true);
//
//            PreparedStatement ps = connection.prepareStatement(query);
//            ResultSet set = ps.executeQuery();
//
//            while (set.next()) {
//                Course obj = new Course();
//
//                obj.setId(set.getInt("id"));
//                obj.setCourseName(set.getString("course_name"));
//                obj.setCourseCode(set.getString("course_code"));
//                obj.setInstructor(set.getString("instructor"));
//                obj.setDuration(set.getInt("duration"));
//                obj.setFee(set.getDouble("fee"));
//                obj.setCategory(set.getString("category"));
//                obj.setDescription(set.getString("description"));
//
//                courseList.add(obj);
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return courseList;
//    }
//
//    public Course searchCourse(String courseName) {
//        Connection connection = ConnectionManager.getConnection();
//
//        Course obj = new Course();
//
//        String query = "select * from course where course_name = ?";
//
//        try {
//            connection.setAutoCommit(true);
//
//            PreparedStatement ps = connection.prepareStatement(query);
//            ps.setString(1, courseName);
//
//            ResultSet set = ps.executeQuery();
//
//            if (set.next()) {
//                obj.setId(set.getInt("id"));
//                obj.setCourseName(set.getString("course_name"));
//                obj.setCourseCode(set.getString("course_code"));
//                obj.setInstructor(set.getString("instructor"));
//                obj.setDuration(set.getInt("duration"));
//                obj.setFee(set.getDouble("fee"));
//                obj.setCategory(set.getString("category"));
//                obj.setDescription(set.getString("description"));
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return obj;
//    }
//
//    public Course searchCourseById(int id) {
//        Connection connection = ConnectionManager.getConnection();
//
//        Course obj = new Course();
//
//        String query = "select * from course where id = ?";
//
//        try {
//            connection.setAutoCommit(true);
//
//            PreparedStatement ps = connection.prepareStatement(query);
//            ps.setInt(1, id);
//
//            ResultSet set = ps.executeQuery();
//
//            if (set.next()) {
//                obj.setId(set.getInt("id"));
//                obj.setCourseName(set.getString("course_name"));
//                obj.setCourseCode(set.getString("course_code"));
//                obj.setInstructor(set.getString("instructor"));
//                obj.setDuration(set.getInt("duration"));
//                obj.setFee(set.getDouble("fee"));
//                obj.setCategory(set.getString("category"));
//                obj.setDescription(set.getString("description"));
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return obj;
//    }
//
//    public boolean editCourse(Course obj) {
//        connection = ConnectionManager.getConnection();
//
//        String query = "update course set course_name = ?, course_code = ?, instructor = ?, duration = ?, fee = ?, category = ?, description = ? where id = ?";
//
//        try {
//            PreparedStatement statement = connection.prepareStatement(query);
//
//            statement.setString(1, obj.getCourseName());
//            statement.setString(2, obj.getCourseCode());
//            statement.setString(3, obj.getInstructor());
//            statement.setInt(4, obj.getDuration());
//            statement.setDouble(5, obj.getFee());
//            statement.setString(6, obj.getCategory());
//            statement.setString(7, obj.getDescription());
//            statement.setInt(8, obj.getId());
//
//            int count = statement.executeUpdate();
//            return count != 0;
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return false;
//    }
//
//    public boolean deleteCourse(int id) {
//        connection = ConnectionManager.getConnection();
//
//        String query = "delete from course where id = ?";
//
//        try {
//            PreparedStatement statement = connection.prepareStatement(query);
//            statement.setInt(1, id);
//
//            int count = statement.executeUpdate();
//            return count != 0;
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return false;
//    }
//}


//
//package com.cms.dao;
//
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//import java.sql.SQLException;
//import java.util.ArrayList;
//import java.util.List;
//
//import com.cms.model.Course;
//
//public class CourseDAO {
//
//    Connection connection = null;
//
//    // Save Course
//    public boolean saveCourse(Course obj) {
//
//        connection = ConnectionManager.getConnection();
//
//        String query = "insert into course(course_name, trainer_name, duration, fees, mode, description) values(?,?,?,?,?,?)";
//
//        try {
//
//            PreparedStatement ps = connection.prepareStatement(query);
//
//            ps.setString(1, obj.getCourseName());
//            ps.setString(2, obj.getTrainerName());
//            ps.setString(3, obj.getDuration());
//            ps.setDouble(4, obj.getFees());
//            ps.setString(5, obj.getMode());
//            ps.setString(6, obj.getDescription());
//
//            int count = ps.executeUpdate();
//
//            return count != 0;
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return false;
//    }
//
//    // Commit
//    public void commit() {
//
//        try {
//            connection.commit();
//            connection.close();
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//    }
//
//    // Rollback
//    public void rollback() {
//
//        try {
//            connection.rollback();
//            connection.close();
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//    }
//
//    // Admin Login
//    public boolean checkLogin(String email, String password) {
//
//        Connection connection = ConnectionManager.getConnection();
//
//        String query = "select count(*) from admin where email=? and password=?";
//
//        int count = 0;
//
//        try {
//
//            connection.setAutoCommit(true);
//
//            PreparedStatement ps = connection.prepareStatement(query);
//
//            ps.setString(1, email);
//            ps.setString(2, password);
//
//            ResultSet rs = ps.executeQuery();
//
//            if (rs.next()) {
//                count = rs.getInt(1);
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return count == 1;
//    }
//
//    // Get All Courses
//    public List<Course> getAllData() {
//
//        Connection connection = ConnectionManager.getConnection();
//
//        List<Course> courseList = new ArrayList<>();
//
//        String query = "select * from course";
//
//        try {
//
//            connection.setAutoCommit(true);
//
//            PreparedStatement ps = connection.prepareStatement(query);
//
//            ResultSet rs = ps.executeQuery();
//
//            while (rs.next()) {
//
//                Course obj = new Course();
//
//                obj.setId(rs.getInt("id"));
//                obj.setCourseName(rs.getString("course_name"));
//                obj.setTrainerName(rs.getString("trainer_name"));
//                obj.setDuration(rs.getString("duration"));
//                obj.setFees(rs.getDouble("fees"));
//                obj.setMode(rs.getString("mode"));
//                obj.setDescription(rs.getString("description"));
//
//                courseList.add(obj);
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return courseList;
//    }
//
//    // Search Course By Name
//    public Course searchCourse(String courseName) {
//
//        Connection connection = ConnectionManager.getConnection();
//
//        Course obj = new Course();
//
//        String query = "select * from course where course_name=?";
//
//        try {
//
//            connection.setAutoCommit(true);
//
//            PreparedStatement ps = connection.prepareStatement(query);
//
//            ps.setString(1, courseName);
//
//            ResultSet rs = ps.executeQuery();
//
//            if (rs.next()) {
//
//                obj.setId(rs.getInt("id"));
//                obj.setCourseName(rs.getString("course_name"));
//                obj.setTrainerName(rs.getString("trainer_name"));
//                obj.setDuration(rs.getString("duration"));
//                obj.setFees(rs.getDouble("fees"));
//                obj.setMode(rs.getString("mode"));
//                obj.setDescription(rs.getString("description"));
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return obj;
//    }
//
//    // Search Course By ID
//    public Course searchCourseById(int id) {
//
//        Connection connection = ConnectionManager.getConnection();
//
//        Course obj = new Course();
//
//        String query = "select * from course where id=?";
//
//        try {
//
//            connection.setAutoCommit(true);
//
//            PreparedStatement ps = connection.prepareStatement(query);
//
//            ps.setInt(1, id);
//
//            ResultSet rs = ps.executeQuery();
//
//            if (rs.next()) {
//
//                obj.setId(rs.getInt("id"));
//                obj.setCourseName(rs.getString("course_name"));
//                obj.setTrainerName(rs.getString("trainer_name"));
//                obj.setDuration(rs.getString("duration"));
//                obj.setFees(rs.getDouble("fees"));
//                obj.setMode(rs.getString("mode"));
//                obj.setDescription(rs.getString("description"));
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return obj;
//    }
//
//    // Edit Course
//    public boolean editCourse(Course obj) {
//
//        connection = ConnectionManager.getConnection();
//
//        String query = "update course set course_name=?, trainer_name=?, duration=?, fees=?, mode=?, description=? where id=?";
//
//        try {
//
//            PreparedStatement ps = connection.prepareStatement(query);
//
//            ps.setString(1, obj.getCourseName());
//            ps.setString(2, obj.getTrainerName());
//            ps.setString(3, obj.getDuration());
//            ps.setDouble(4, obj.getFees());
//            ps.setString(5, obj.getMode());
//            ps.setString(6, obj.getDescription());
//            ps.setInt(7, obj.getId());
//
//            int count = ps.executeUpdate();
//
//            return count != 0;
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return false;
//    }
//
//    // Delete Course
//    public boolean deleteCourse(int id) {
//
//        connection = ConnectionManager.getConnection();
//
//        String query = "delete from course where id=?";
//
//        try {
//
//            PreparedStatement ps = connection.prepareStatement(query);
//
//            ps.setInt(1, id);
//
//            int count = ps.executeUpdate();
//
//            return count != 0;
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return false;
//    }
//}

package com.cms.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.cms.model.Course;

public class CourseDAO {

    Connection connection = null;

    public boolean saveCourse(Course obj) {
        connection = ConnectionManager.getConnection();

        String query = "insert into course(course_name, trainer_name, duration, fees, mode, description) values(?,?,?,?,?,?)";

        try {
            PreparedStatement ps = connection.prepareStatement(query);

            ps.setString(1, obj.getCourseName());
            ps.setString(2, obj.getTrainerName());
            ps.setString(3, obj.getDuration());
            ps.setDouble(4, obj.getFees());
            ps.setString(5, obj.getMode());
            ps.setString(6, obj.getDescription());

            int count = ps.executeUpdate();
            return count != 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public void commit() {
        try {
            connection.commit();
            connection.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void rollback() {
        try {
            connection.rollback();
            connection.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean checkLogin(String email, String password) {
        Connection connection = ConnectionManager.getConnection();

        String query = "select count(*) from admin where email=? and password=?";
        int count = 0;

        try {
            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return count == 1;
    }

    public List<Course> getAllData() {
        Connection connection = ConnectionManager.getConnection();

        List<Course> courseList = new ArrayList<Course>();

        String query = "select * from course";

        try {
            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Course obj = new Course();

                obj.setId(rs.getInt("id"));
                obj.setCourseName(rs.getString("course_name"));
                obj.setTrainerName(rs.getString("trainer_name"));
                obj.setDuration(rs.getString("duration"));
                obj.setFees(rs.getDouble("fees"));
                obj.setMode(rs.getString("mode"));
                obj.setDescription(rs.getString("description"));

                courseList.add(obj);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return courseList;
    }

    public Course searchCourse(String courseName) {
        Connection connection = ConnectionManager.getConnection();

        Course obj = new Course();

        String query = "select * from course where course_name=?";

        try {
            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);
            ps.setString(1, courseName);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                obj.setId(rs.getInt("id"));
                obj.setCourseName(rs.getString("course_name"));
                obj.setTrainerName(rs.getString("trainer_name"));
                obj.setDuration(rs.getString("duration"));
                obj.setFees(rs.getDouble("fees"));
                obj.setMode(rs.getString("mode"));
                obj.setDescription(rs.getString("description"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return obj;
    }

    public Course searchCourseById(int id) {
        Connection connection = ConnectionManager.getConnection();

        Course obj = new Course();

        String query = "select * from course where id=?";

        try {
            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                obj.setId(rs.getInt("id"));
                obj.setCourseName(rs.getString("course_name"));
                obj.setTrainerName(rs.getString("trainer_name"));
                obj.setDuration(rs.getString("duration"));
                obj.setFees(rs.getDouble("fees"));
                obj.setMode(rs.getString("mode"));
                obj.setDescription(rs.getString("description"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return obj;
    }

    public boolean editCourse(Course obj) {
        connection = ConnectionManager.getConnection();

        String query = "update course set course_name=?, trainer_name=?, duration=?, fees=?, mode=?, description=? where id=?";

        try {
            PreparedStatement ps = connection.prepareStatement(query);

            ps.setString(1, obj.getCourseName());
            ps.setString(2, obj.getTrainerName());
            ps.setString(3, obj.getDuration());
            ps.setDouble(4, obj.getFees());
            ps.setString(5, obj.getMode());
            ps.setString(6, obj.getDescription());
            ps.setInt(7, obj.getId());

            int count = ps.executeUpdate();
            return count != 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean deleteCourse(int id) {
        connection = ConnectionManager.getConnection();

        String query = "delete from course where id=?";

        try {
            PreparedStatement ps = connection.prepareStatement(query);
            ps.setInt(1, id);

            int count = ps.executeUpdate();
            return count != 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
}