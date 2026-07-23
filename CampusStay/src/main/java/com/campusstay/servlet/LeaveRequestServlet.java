package com.campusstay.servlet;

import java.io.IOException;
import java.sql.Date;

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

@WebServlet("/submitLeaveRequest")
public class LeaveRequestServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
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
            response.getWriter().println("<h2>Student profile not found.</h2>");
            response.getWriter().println("<a href='students-services.html'>Back</a>");
            return;
        }

        String leaveFrom = request.getParameter("leaveFrom");
        String leaveTo = request.getParameter("leaveTo");
        String reason = request.getParameter("reason");
        String destination = request.getParameter("destination");
        String guardianMobile = request.getParameter("guardianMobile");

        LeaveRequest leaveRequest = new LeaveRequest();

        leaveRequest.setStudentId(student.getStudentId());
        leaveRequest.setLeaveFrom(Date.valueOf(leaveFrom));
        leaveRequest.setLeaveTo(Date.valueOf(leaveTo));
        leaveRequest.setReason(reason);
        leaveRequest.setDestination(destination);
        leaveRequest.setGuardianMobile(guardianMobile);

        LeaveRequestDAO leaveRequestDAO = new LeaveRequestDAO();

        boolean submitted =
                leaveRequestDAO.submitLeaveRequest(leaveRequest);

        if (submitted) {
            response.sendRedirect(
                    request.getContextPath() + "/students-services.html"
            );
        } else {
            response.getWriter().println("<h2>Leave Request Submission Failed.</h2>");
            response.getWriter().println(
                    "<a href='" + request.getContextPath() +
                    "/leave-request.html'>Try Again</a>"
            );
        }
    }
}
