<%@ page import="java.util.List" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="com.campusstay.model.User" %>
<%@ page import="com.campusstay.model.Student" %>
<%@ page import="com.campusstay.model.Room" %>
<%@ page import="com.campusstay.model.RoomBooking" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User loggedInUser = (User) session.getAttribute("user");

    if (loggedInUser == null) {
        response.sendRedirect(
            request.getContextPath() + "/login.html"
        );
        return;
    }

    Student student =
        (Student) request.getAttribute("student");

    RoomBooking activeBooking =
        (RoomBooking) request.getAttribute("activeBooking");

    List<Room> availableRooms =
        (List<Room>) request.getAttribute("availableRooms");

    String errorMessage =
        (String) request.getAttribute("errorMessage");

    /*
     * When the student directly opens my-room.jsp,
     * send the request through MyRoomServlet.
     */
    if (student == null && errorMessage == null) {
        response.sendRedirect(
            request.getContextPath() + "/my-room"
        );
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Room | CampusStay</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/index.css">

</head>

<body>

<a href="<%= request.getContextPath() %>/dashboard.jsp"
   class="back-btn">

    ← Back

</a>

<header>

    <h1>CampusStay</h1>

    <p class="tagline">
        Student Hostel Management System
    </p>

    <nav>

        <a href="<%= request.getContextPath() %>/index.html">
            Home
        </a>

         <a href="<%= request.getContextPath() %>/students-services.html">
           Student Services
        </a>
        <a href="<%= request.getContextPath() %>/student-profile.jsp">
            Profile
        </a>

        <a href="<%= request.getContextPath() %>/my-room">
            My Room
        </a>

        <a href="<%= request.getContextPath() %>/logout">
            Logout
        </a>

    </nav>

</header>
<a href="<%= request.getContextPath() %>/students-services.html"
   class="back-btn">
    ← Back to Student Services
</a>

<section class="booking-section">

    <h2>Room Booking</h2>

    <% if (errorMessage != null) { %>

        <p class="service-text">
            <%= errorMessage %>
        </p>

    <% } else if (activeBooking != null) { %>

        <p class="service-text">
            Your hostel room has already been allocated.
        </p>

        <div class="booking-form">

            <h3>Student Information</h3>

            <label>Student Name</label>

            <input type="text"
                   value="<%= student.getStudentName() %>"
                   readonly>

            <label>Course</label>

            <input type="text"
                   value="<%= student.getCourse() %>"
                   readonly>

            <label>Year of Study</label>

            <input type="text"
                   value="<%= student.getYearOfStudy() %>"
                   readonly>

            <hr>

            <h3>Allocated Room</h3>

            <label>Room Number</label>

            <input type="text"
                   value="<%= activeBooking.getRoomNumber() %>"
                   readonly>

            <label>Room Type</label>

            <input type="text"
                   value="<%= activeBooking.getRoomType() %>"
                   readonly>

            <label>Booking Date</label>

            <input type="text"
                   value="<%= activeBooking.getBookingDate() %>"
                   readonly>

            <label>Booking Status</label>

            <input type="text"
                   value="<%= activeBooking.getBookingStatus() %>"
                   readonly>

        </div>

    <% } else { %>

        <p class="service-text">
            Select an available hostel room and complete your booking.
        </p>

        <form class="booking-form"
              action="<%= request.getContextPath() %>/bookRoom"
              method="post">

            <h3>Student Information</h3>

            <label>Student Name</label>

            <input type="text"
                   value="<%= student.getStudentName() %>"
                   readonly>

            <label>Course</label>

            <input type="text"
                   value="<%= student.getCourse() %>"
                   readonly>

            <label>Year of Study</label>

            <input type="text"
                   value="<%= student.getYearOfStudy() %>"
                   readonly>

            <hr>

            <h3>Select Room</h3>

            <% if (availableRooms != null &&
                   !availableRooms.isEmpty()) { %>

                <label>Available Room</label>

                <select name="roomId" required>

                    <option value="">
                        Select Available Room
                    </option>

                    <% for (Room room : availableRooms) { %>

                        <option value="<%= room.getRoomId() %>">

                            <%= room.getRoomNumber() %>
                            -
                            <%= room.getRoomType() %>
                            -
                            Available Beds:
                            <%= room.getAvailableBeds() %>

                        </option>

                    <% } %>

                </select>

                <label>Booking Date</label>

                <input type="date"
                       value="<%= LocalDate.now() %>"
                       readonly>

                <div class="button-group">

                    <button type="submit"
                            onclick="return confirm('Are you sure you want to book this room?');">

                        Book Room

                    </button>

                    <button type="reset">
                        Reset
                    </button>

                </div>

            <% } else { %>

                <p class="service-text">
                    No hostel rooms are currently available.
                    Please contact the hostel administration.
                </p>

            <% } %>

        </form>

    <% } %>

</section>

<footer>

    <p>
        © 2026 CampusStay | Student Hostel Management System
    </p>

</footer>

</body>

</html>
