package com.campusstay.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.campusstay.db.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        response.setContentType("text/html");

        if (!newPassword.equals(confirmPassword)) {

            response.getWriter().println("<h2>Password and Confirm Password do not match.</h2>");

            response.getWriter().println(
                    "<a href='" + request.getContextPath() +
                    "/forgot-password.html'>Try Again</a>"
            );

            return;
        }

        if (newPassword.length() < 8) {

            response.getWriter().println("<h2>Password must be at least 8 characters.</h2>");

            response.getWriter().println(
                    "<a href='" + request.getContextPath() +
                    "/forgot-password.html'>Try Again</a>"
            );

            return;
        }

        boolean updated = false;

        String sql =
                "UPDATE users " +
                "SET password=? " +
                "WHERE username=? AND email=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, newPassword);
            ps.setString(2, username);
            ps.setString(3, email);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                updated = true;
            }

            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        if (updated) {

            response.getWriter().println("<h2>Password Reset Successfully.</h2>");

            response.getWriter().println(
                    "<a href='" + request.getContextPath() +
                    "/login.html'>Go to Login</a>"
            );

        } else {

            response.getWriter().println("<h2>Invalid Username or Email.</h2>");

            response.getWriter().println(
                    "<a href='" + request.getContextPath() +
                    "/forgot-password.html'>Try Again</a>"
            );
        }
    }
}
