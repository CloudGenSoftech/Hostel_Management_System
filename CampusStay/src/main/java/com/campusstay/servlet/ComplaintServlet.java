package com.campusstay.servlet;

import java.io.IOException;

import com.campusstay.dao.ComplaintDAO;
import com.campusstay.dao.StudentProfileDAO;
import com.campusstay.model.Complaint;
import com.campusstay.model.Student;
import com.campusstay.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/registerComplaint")
public class ComplaintServlet extends HttpServlet {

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

        StudentProfileDAO studentProfileDAO =
                new StudentProfileDAO();

        Student student =
                studentProfileDAO.getStudentProfile(user.getUserId());

        if (student == null) {
            response.getWriter().println("<h2>Student profile not found.</h2>");
            response.getWriter().println("<a href='students-services.html'>Back</a>");
            return;
        }

        String complaintTitle =
                request.getParameter("complaintTitle");

        String complaintCategory =
                request.getParameter("complaintCategory");

        String complaintDescription =
                request.getParameter("complaintDescription");

        Complaint complaint = new Complaint();

        complaint.setStudentId(student.getStudentId());
        complaint.setComplaintTitle(complaintTitle);
        complaint.setComplaintCategory(complaintCategory);
        complaint.setComplaintDescription(complaintDescription);
        complaint.setImagePath(null);

        ComplaintDAO complaintDAO = new ComplaintDAO();

        boolean registered =
                complaintDAO.registerComplaint(complaint);

        if (registered) {
            response.sendRedirect(
                    request.getContextPath() + "/my-complaints"
            );
        } else {
            response.getWriter().println("<h2>Complaint Registration Failed.</h2>");
            response.getWriter().println(
                    "<a href='" + request.getContextPath() +
                    "/complaint-registration.html'>Try Again</a>"
            );
        }
    }
}
