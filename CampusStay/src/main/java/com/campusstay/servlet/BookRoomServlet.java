package com.campusstay.servlet;

import java.io.IOException;

import com.campusstay.dao.FeeDAO;
import com.campusstay.dao.RoomBookingDAO;
import com.campusstay.dao.StudentDAO;
import com.campusstay.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/bookRoom")
public class BookRoomServlet extends HttpServlet {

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

        int roomId = Integer.parseInt(request.getParameter("roomId"));

        StudentDAO studentDAO = new StudentDAO();

        int studentId =
                studentDAO.getStudentIdByUserId(user.getUserId());

        RoomBookingDAO bookingDAO = new RoomBookingDAO();

        boolean booked =
                bookingDAO.bookRoom(studentId, roomId);

        if (booked) {

            FeeDAO feeDAO = new FeeDAO();
            feeDAO.createInitialFees(studentId, roomId);

            response.sendRedirect(
                    request.getContextPath() + "/my-room"
            );

        } else {

            response.getWriter().println(
                    "<h2>Room Booking Failed.</h2>"
            );

            response.getWriter().println(
                    "<a href='" + request.getContextPath() +
                    "/my-room'>Back</a>"
            );
        }
    }
}
