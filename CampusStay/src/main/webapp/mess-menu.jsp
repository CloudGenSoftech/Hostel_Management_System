<%@ page import="java.util.List" %>
<%@ page import="com.campusstay.model.User" %>
<%@ page import="com.campusstay.model.MessMenu" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User loggedInUser = (User) session.getAttribute("user");

    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    List<MessMenu> menuList =
        (List<MessMenu>) request.getAttribute("menuList");

    if (menuList == null) {
        response.sendRedirect(request.getContextPath() + "/mess-menu");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Mess Menu | CampusStay</title>

    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/index.css">

</head>

<body>

<a href="<%= request.getContextPath() %>/students-services.html" class="back-btn">
    ← Back to Student Services
</a>

<header>

    <h1>CampusStay</h1>

    <p class="tagline">
        Student Hostel Management System
    </p>

    <nav>

        <a href="<%= request.getContextPath() %>/index.html">Home</a>

        <a href="<%= request.getContextPath() %>/students-services.html">Student Services</a>

        <a href="<%= request.getContextPath() %>/mess-menu">Mess Menu</a>

        <a href="<%= request.getContextPath() %>/logout">Logout</a>

    </nav>

</header>

<section class="mess-section">

    <h2>Weekly Mess Menu</h2>

    <p class="service-text">
        View the weekly breakfast, lunch, snacks and dinner menu.
    </p>

    <% if (menuList != null && !menuList.isEmpty()) { %>

        <table class="mess-table">

            <tr>
                <th>Day</th>
                <th>Breakfast</th>
                <th>Lunch</th>
                <th>Snacks</th>
                <th>Dinner</th>
            </tr>

            <% for (MessMenu menu : menuList) { %>

                <tr>
                    <td><%= menu.getDayOfWeek() %></td>
                    <td><%= menu.getBreakfast() %></td>
                    <td><%= menu.getLunch() %></td>
                    <td><%= menu.getSnacks() %></td>
                    <td><%= menu.getDinner() %></td>
                </tr>

            <% } %>

        </table>

    <% } else { %>

        <p class="service-text">
            Mess menu is not available right now.
        </p>

    <% } %>

</section>

<footer>

    <p>
        © 2026 CampusStay | Student Hostel Management System
    </p>

</footer>

</body>

</html>
