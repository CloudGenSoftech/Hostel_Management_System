package com.campusstay.servlet;

import java.io.IOException;
import java.util.List;

import com.campusstay.dao.LeaveRequestDAO;
import com.campusstay.dao.StudentProfileDAO;
import com.campusstay.model.LeaveRequest;
import com.campusstay.model.Student;
import com.campusstay.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/my-leave-requests")
public class MyLeaveRequestsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("login.html");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.html");
            return;
        }

        StudentProfileDAO studentProfileDAO = new StudentProfileDAO();

        Student student =
                studentProfileDAO.getStudentProfile(user.getUserId());

        if (student == null) {

            request.setAttribute(
                    "errorMessage",
                    "Student profile was not found."
            );

            request.getRequestDispatcher("/my-leave-requests.jsp")
                   .forward(request, response);

            return;
        }

        LeaveRequestDAO leaveRequestDAO = new LeaveRequestDAO();

        List<LeaveRequest> leaveRequests =
                leaveRequestDAO.getLeaveRequestsByStudentId(
                        student.getStudentId()
                );

        request.setAttribute("student", student);
        request.setAttribute("leaveRequests", leaveRequests);

        request.getRequestDispatcher("/my-leave-requests.jsp")
               .forward(request, response);
    }
}
