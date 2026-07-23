package com.campusstay.servlet;

import java.io.IOException;

import com.campusstay.model.User;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter({
        "/students-services.html",
        "/student-profile.jsp",
        "/my-room",
        "/my-fee",
        "/my-complaints",
        "/notices",
        "/complaint-registration.html",
        "/leave-request.html",
	"/my-leave-requests",
        "/emergency-contact",
        "/mess-menu"
})
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest =
                (HttpServletRequest) request;

        HttpServletResponse httpResponse =
                (HttpServletResponse) response;

        HttpSession session =
                httpRequest.getSession(false);

        User user = null;

        if (session != null) {
            user = (User) session.getAttribute("user");
        }

        if (user == null) {
            httpResponse.sendRedirect(
                    httpRequest.getContextPath() + "/login.html"
            );
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}
