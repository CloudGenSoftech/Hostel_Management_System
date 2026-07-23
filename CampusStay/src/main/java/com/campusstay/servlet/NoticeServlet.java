package com.campusstay.servlet;

import java.io.IOException;
import java.util.List;

import com.campusstay.dao.NoticeDAO;
import com.campusstay.model.Notice;
import com.campusstay.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/notices")
public class NoticeServlet extends HttpServlet {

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

        NoticeDAO noticeDAO = new NoticeDAO();

        List<Notice> notices = noticeDAO.getAllNotices();

        request.setAttribute("notices", notices);

        request.getRequestDispatcher("/notices.jsp")
               .forward(request, response);
    }
}
