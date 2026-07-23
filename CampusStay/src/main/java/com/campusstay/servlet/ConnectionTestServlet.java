package com.campusstay.servlet;

import com.campusstay.db.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;

@WebServlet("/test")
public class ConnectionTestServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        try {

            Connection con = DBConnection.getConnection();

            out.println("<h2>Database Connected Successfully!</h2>");
            out.println("<h3>" + con + "</h3>");

            con.close();

        } catch (Exception e) {

            out.println("<h2>ERROR</h2>");
            out.println("<pre>");
            e.printStackTrace(out);
            out.println("</pre>");

        }

    }

}
