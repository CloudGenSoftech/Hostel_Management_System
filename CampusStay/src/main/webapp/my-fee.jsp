<%@ page import="java.util.List" %>
<%@ page import="com.campusstay.model.User" %>
<%@ page import="com.campusstay.model.Student" %>
<%@ page import="com.campusstay.model.Fee" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User loggedInUser = (User) session.getAttribute("user");

    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    Student student =
        (Student) request.getAttribute("student");

    List<Fee> fees =
        (List<Fee>) request.getAttribute("fees");

    if (student == null || fees == null) {
        response.sendRedirect(request.getContextPath() + "/my-fee");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Fee Details | CampusStay</title>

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

        <a href="<%= request.getContextPath() %>/my-room">My Room</a>

        <a href="<%= request.getContextPath() %>/my-fee">Fee Details</a>

        <a href="<%= request.getContextPath() %>/logout">Logout</a>

    </nav>

</header>

<section class="fee-section">

    <h2>My Fee Details</h2>

    <p class="service-text">
        View your assigned hostel fee details and payment status.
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

        <h3>Fee Details</h3>

        <% if (fees != null && !fees.isEmpty()) { %>

            <table class="fee-table">

                <tr>
                    <th>Fee Type</th>
                    <th>Amount</th>
                    <th>Payment Method</th>
                    <th>Payment Date</th>
                    <th>Status</th>
                    <th>Transaction ID</th>
                </tr>

                <% for (Fee fee : fees) { %>

                    <tr class="fee-data-row">

                        <td>
                            <%= fee.getFeeType() %>
                        </td>

                        <td class="fee-amount" data-amount="<%= fee.getAmount() %>">
                            ₹<%= fee.getAmount() %>
                        </td>

                        <td>
                            <%= fee.getPaymentMethod() %>
                        </td>

                        <td>
                            <%= fee.getPaymentDate() == null ? "Not Paid" : fee.getPaymentDate() %>
                        </td>

                        <td class="fee-status">
                            <%= fee.getPaymentStatus() %>
                        </td>

                        <td>
                            <%= fee.getTransactionId() == null ? "Not Generated" : fee.getTransactionId() %>
                        </td>

                    </tr>

                <% } %>

            </table>

            <div class="fee-summary">

                <p>
                    Total Assigned Fee:
                    <span id="totalAmount">₹0.00</span>
                </p>

                <p>
                    Pending Amount:
                    <span id="pendingAmount">₹0.00</span>
                </p>

            </div>

            <p class="fee-note">
                Note: This page is for viewing assigned hostel fees only.
                Payment updates will be handled by hostel administration.
            </p>

        <% } else { %>

            <p class="service-text">
                No fee details found. Please book a room first.
            </p>

            <br>

            <button onclick="window.location.href='<%= request.getContextPath() %>/my-room'">
                Book Room
            </button>

        <% } %>

    </div>

</section>

<footer>

    <p>
        © 2026 CampusStay | Student Hostel Management System
    </p>

</footer>

<script src="<%= request.getContextPath() %>/js/my-fee.js"></script>

</body>

</html>
