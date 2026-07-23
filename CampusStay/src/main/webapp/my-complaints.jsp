<%@ page import="java.util.List" %>
<%@ page import="com.campusstay.model.User" %>
<%@ page import="com.campusstay.model.Student" %>
<%@ page import="com.campusstay.model.Complaint" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User loggedInUser = (User) session.getAttribute("user");

    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    Student student =
        (Student) request.getAttribute("student");

    List<Complaint> complaints =
        (List<Complaint>) request.getAttribute("complaints");

    String errorMessage =
        (String) request.getAttribute("errorMessage");

    if (student == null && errorMessage == null) {
        response.sendRedirect(request.getContextPath() + "/my-complaints");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Complaints | CampusStay</title>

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

        <a href="<%= request.getContextPath() %>/complaint-registration.html">Register Complaint</a>

        <a href="<%= request.getContextPath() %>/my-complaints">My Complaints</a>

        <a href="<%= request.getContextPath() %>/logout">Logout</a>

    </nav>

</header>

<section class="complaint-section">

    <h2>My Complaints</h2>

    <% if (errorMessage != null) { %>

        <p class="service-text">
            <%= errorMessage %>
        </p>

    <% } else { %>

        <p class="service-text">
            View your submitted hostel complaints and current status.
        </p>

        <div class="complaint-form">

            <h3>Student Information</h3>

            <label>Student Name</label>
            <input type="text" value="<%= student.getStudentName() %>" readonly>

            <label>Course</label>
            <input type="text" value="<%= student.getCourse() %>" readonly>

            <label>Year of Study</label>
            <input type="text" value="<%= student.getYearOfStudy() %>" readonly>

            <hr>

            <h3>Complaint History</h3>

            <% if (complaints != null && !complaints.isEmpty()) { %>

                <table class="fee-table">

                    <tr>
                        <th>Title</th>
                        <th>Category</th>
                        <th>Description</th>
                        <th>Status</th>
                        <th>Created At</th>
                        <th>Resolved At</th>
                    </tr>

                    <% for (Complaint complaint : complaints) { %>

                        <tr>
                            <td><%= complaint.getComplaintTitle() %></td>

                            <td><%= complaint.getComplaintCategory() %></td>

                            <td><%= complaint.getComplaintDescription() %></td>

                            <td><%= complaint.getComplaintStatus() %></td>

                            <td><%= complaint.getCreatedAt() %></td>

                            <td>
                                <%= complaint.getResolvedAt() == null ? "Not Resolved" : complaint.getResolvedAt() %>
                            </td>
                        </tr>

                    <% } %>

                </table>

            <% } else { %>

                <p class="service-text">
                    No complaints submitted yet.
                </p>

                <br>

                <button onclick="window.location.href='<%= request.getContextPath() %>/complaint-registration.html'">
                    Register Complaint
                </button>

            <% } %>

        </div>

    <% } %>

</section>

<footer>

    <p>© 2026 CampusStay | Student Hostel Management System</p>

</footer>

</body>

</html>
