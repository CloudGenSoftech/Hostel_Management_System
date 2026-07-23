<%@ page import="java.util.List" %>
<%@ page import="com.campusstay.model.User" %>
<%@ page import="com.campusstay.model.Notice" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User loggedInUser = (User) session.getAttribute("user");

    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    List<Notice> notices =
        (List<Notice>) request.getAttribute("notices");

    if (notices == null) {
        response.sendRedirect(request.getContextPath() + "/notices");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Notices | CampusStay</title>

    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/index.css">

</head>

<body>

<a href="<%= request.getContextPath() %>/students-services.html" class="back-btn">
    ← Back to Student Services
</a>

<header>

    <h1>CampusStay</h1>

    <p class="tagline">Student Hostel Management System</p>

    <nav>

        <a href="<%= request.getContextPath() %>/index.html">Home</a>

        <a href="<%= request.getContextPath() %>/students-services.html">Student Services</a>

        <a href="<%= request.getContextPath() %>/notices">Notices</a>

        <a href="<%= request.getContextPath() %>/logout">Logout</a>

    </nav>

</header>

<section>

    <h2>Hostel Notices</h2>

    <p class="service-text">
        View latest hostel announcements and important updates.
    </p>

    <div class="service-container">

        <% if (notices != null && !notices.isEmpty()) { %>

            <% for (Notice notice : notices) { %>

                <div class="service-card">

                    <h3>📢 <%= notice.getNoticeTitle() %></h3>

                    <p>
                        <%= notice.getNoticeDescription() %>
                    </p>

                    <p>
                        <strong>Notice Date:</strong>
                        <%= notice.getNoticeDate() %>
                    </p>

                    <p>
                        <strong>Posted At:</strong>
                        <%= notice.getCreatedAt() %>
                    </p>

                </div>

            <% } %>

        <% } else { %>

            <div class="service-card">

                <h3>No Notices Available</h3>

                <p>
                    There are no hostel notices available right now.
                </p>

            </div>

        <% } %>

    </div>

</section>

<footer>

    <p>© 2026 CampusStay | Student Hostel Management System</p>

</footer>

</body>

</html>
