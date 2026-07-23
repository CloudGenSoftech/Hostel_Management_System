<%@ page import="java.util.List" %>
<%@ page import="com.campusstay.model.User" %>
<%@ page import="com.campusstay.model.Student" %>
<%@ page import="com.campusstay.model.LeaveRequest" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User loggedInUser = (User) session.getAttribute("user");

    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    Student student =
        (Student) request.getAttribute("student");

    List<LeaveRequest> leaveRequests =
        (List<LeaveRequest>) request.getAttribute("leaveRequests");

    String errorMessage =
        (String) request.getAttribute("errorMessage");

    if (student == null && errorMessage == null) {
        response.sendRedirect(request.getContextPath() + "/my-leave-requests");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Leave Requests | CampusStay</title>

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

        <a href="<%= request.getContextPath() %>/leave-request.html">Apply Leave</a>

        <a href="<%= request.getContextPath() %>/my-leave-requests">My Leave Requests</a>

        <a href="<%= request.getContextPath() %>/logout">Logout</a>

    </nav>

</header>

<section class="leave-section">

    <h2>My Leave Requests</h2>

    <% if (errorMessage != null) { %>

        <p class="service-text">
            <%= errorMessage %>
        </p>

    <% } else { %>

        <p class="service-text">
            View your submitted hostel leave requests and approval status.
        </p>

        <div class="leave-form">

            <h3>Student Information</h3>

            <label>Student Name</label>
            <input type="text" value="<%= student.getStudentName() %>" readonly>

            <label>Course</label>
            <input type="text" value="<%= student.getCourse() %>" readonly>

            <label>Year of Study</label>
            <input type="text" value="<%= student.getYearOfStudy() %>" readonly>

            <hr>

            <h3>Leave Request History</h3>

            <% if (leaveRequests != null && !leaveRequests.isEmpty()) { %>

                <table class="fee-table">

                    <tr>
                        <th>Leave From</th>
                        <th>Leave To</th>
                        <th>Destination</th>
                        <th>Reason</th>
                        <th>Guardian Mobile</th>
                        <th>Request Date</th>
                        <th>Status</th>
                    </tr>

                    <% for (LeaveRequest leave : leaveRequests) { %>

                        <tr>
                            <td><%= leave.getLeaveFrom() %></td>

                            <td><%= leave.getLeaveTo() %></td>

                            <td><%= leave.getDestination() %></td>

                            <td><%= leave.getReason() %></td>

                            <td><%= leave.getGuardianMobile() %></td>

                            <td><%= leave.getRequestDate() %></td>

                            <td><%= leave.getApprovalStatus() %></td>
                        </tr>

                    <% } %>

                </table>

            <% } else { %>

                <p class="service-text">
                    No leave requests submitted yet.
                </p>

                <br>

                <button onclick="window.location.href='<%= request.getContextPath() %>/leave-request.html'">
                    Apply Leave
                </button>

            <% } %>

        </div>

    <% } %>

</section>

<footer>

    <p>
        © 2026 CampusStay | Student Hostel Management System
    </p>

</footer>

</body>

</html>
