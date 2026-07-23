<%@ page import="java.util.List" %>
<%@ page import="com.campusstay.model.User" %>
<%@ page import="com.campusstay.model.EmergencyContact" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User loggedInUser = (User) session.getAttribute("user");

    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    List<EmergencyContact> contacts =
        (List<EmergencyContact>) request.getAttribute("contacts");

    if (contacts == null) {
        response.sendRedirect(request.getContextPath() + "/emergency-contact");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Emergency Contact | CampusStay</title>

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

        <a href="<%= request.getContextPath() %>/emergency-contact">Emergency Contact</a>

        <a href="<%= request.getContextPath() %>/logout">Logout</a>

    </nav>

</header>

<section class="emergency-section">

    <h2>Emergency Contacts</h2>

    <p class="service-text">
        Contact hostel authorities immediately during emergencies.
    </p>

    <% if (contacts != null && !contacts.isEmpty()) { %>

        <% for (EmergencyContact contact : contacts) { %>

            <div class="contact-card">

                <h3>📞 <%= contact.getContactName() %></h3>

                <p>
                    <strong>Designation:</strong>
                    <%= contact.getDesignation() %>
                </p>

                <p>
                    <strong>Phone:</strong>
                    <%= contact.getPhoneNumber() %>
                </p>

                <p>
                    <strong>Email:</strong>
                    <%= contact.getEmail() == null ? "Not Available" : contact.getEmail() %>
                </p>

                <p>
                    <strong>Availability:</strong>
                    <%= contact.getAvailability() == null ? "Not Available" : contact.getAvailability() %>
                </p>

                <button onclick="window.location.href='tel:<%= contact.getPhoneNumber() %>'">
                    Call
                </button>

            </div>

        <% } %>

    <% } else { %>

        <div class="contact-card">

            <h3>No Emergency Contacts Available</h3>

            <p>Please contact hostel administration directly.</p>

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
