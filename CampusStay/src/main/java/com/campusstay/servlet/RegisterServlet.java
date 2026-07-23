package com.campusstay.servlet;

import java.io.IOException;
import java.sql.Date;

import com.campusstay.dao.StudentDAO;
import com.campusstay.dao.UserDAO;
import com.campusstay.model.Student;
import com.campusstay.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        String studentName = request.getParameter("studentName");
        String fatherName = request.getParameter("fatherName");
        String motherName = request.getParameter("motherName");
        String gender = request.getParameter("gender");
        String dateOfBirth = request.getParameter("dateOfBirth");
        String mobileNumber = request.getParameter("mobileNumber");
        String email = request.getParameter("email");
        String aadhaarNumber = request.getParameter("aadhaarNumber");
        String collegeName = request.getParameter("collegeName");
        String course = request.getParameter("course");
        String yearOfStudy = request.getParameter("yearOfStudy");
        String joiningDate = request.getParameter("joiningDate");
        String guardianName = request.getParameter("guardianName");
        String guardianMobile = request.getParameter("guardianMobile");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = new User();

        user.setUsername(username);
        user.setPassword(password);
        user.setFullName(studentName);
        user.setEmail(email);
        user.setMobileNumber(mobileNumber);
        user.setRole("STUDENT");
        user.setAccountStatus("ACTIVE");

        UserDAO userDAO = new UserDAO();

        int userId = userDAO.registerUser(user);

        if (userId > 0) {
            Student student = new Student();

            student.setUserId(userId);
            student.setStudentName(studentName);
            student.setFatherName(fatherName);
            student.setMotherName(motherName);
            student.setGender(gender);

            student.setDateOfBirth(Date.valueOf(dateOfBirth));

            student.setMobileNumber(mobileNumber);
            student.setEmail(email);
            student.setAadhaarNumber(aadhaarNumber);

            student.setCollegeName(collegeName);
            student.setCourse(course);
            student.setYearOfStudy(yearOfStudy);

            student.setJoiningDate(Date.valueOf(joiningDate));

            student.setGuardianName(guardianName);
            student.setGuardianMobile(guardianMobile);

            student.setPermanentAddress("Not Provided");

            student.setStudentPhoto("default.png");

            StudentDAO studentDAO = new StudentDAO();

            boolean status = studentDAO.registerStudent(student);

            if (status) {

                response.getWriter().println(
                        "<html>" +
                        "<head><title>Registration Success</title></head>" +
                        "<body style='font-family:Arial;text-align:center;margin-top:80px;'>" +
                        "<h2 style='color:green;'>Registration Successful!</h2>" +
                        "<h3>Welcome to CampusStay</h3>" +
                        "<p>User ID : " + userId + "</p>" +
                        "<a href='login.html'>Go To Login</a>" +
                        "</body>" +
                        "</html>"
                );

            } else {

                response.getWriter().println(
                        "<h2>Student Registration Failed!</h2>"
                );

            }

        } else {

            response.getWriter().println(
                    "<h2>User Registration Failed!</h2>"
            );

        }

    }

}
