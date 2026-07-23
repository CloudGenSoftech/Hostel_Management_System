package com.campusstay.servlet;

import java.io.IOException;
import java.util.List;

import com.campusstay.dao.RoomBookingDAO;
import com.campusstay.dao.RoomDAO;
import com.campusstay.dao.StudentProfileDAO;
import com.campusstay.model.Room;
import com.campusstay.model.RoomBooking;
import com.campusstay.model.Student;
import com.campusstay.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/my-room")
public class MyRoomServlet extends HttpServlet {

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

        /*
         * Get the complete student information
         * using the logged-in user's user_id.
         */
        StudentProfileDAO studentProfileDAO =
                new StudentProfileDAO();

        Student student =
                studentProfileDAO.getStudentProfile(
                        user.getUserId()
                );

        if (student == null) {

            request.setAttribute(
                    "errorMessage",
                    "Student profile was not found."
            );

            request.getRequestDispatcher("/my-room.jsp")
                   .forward(request, response);

            return;
        }

        /*
         * Send student information to my-room.jsp.
         */
        request.setAttribute("student", student);

        RoomBookingDAO bookingDAO =
                new RoomBookingDAO();

        /*
         * Check whether this student already
         * has an active room booking.
         */
        RoomBooking activeBooking =
                bookingDAO.getActiveBooking(
                        student.getStudentId()
                );

        request.setAttribute(
                "activeBooking",
                activeBooking
        );

        /*
         * Load available rooms only when the
         * student does not already have a room.
         */
        if (activeBooking == null) {

            RoomDAO roomDAO = new RoomDAO();

            List<Room> availableRooms =
                    roomDAO.getAvailableRooms();

            request.setAttribute(
                    "availableRooms",
                    availableRooms
            );
        }

        request.getRequestDispatcher("/my-room.jsp")
               .forward(request, response);
    }
}
