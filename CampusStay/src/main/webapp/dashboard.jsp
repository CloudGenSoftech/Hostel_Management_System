<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.campusstay.model.User"%>

<%
User user = (User) session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.html");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>CampusStay Dashboard</title>

<link rel="stylesheet" href="css/index.css">

</head>

<body>

<!-- ================= HEADER ================= -->

<header class="header">

    <div class="logo">

        <h2>CampusStay</h2>

    </div>

    <div class="welcome">

        Welcome,
        <strong><%= user.getFullName() %></strong>

    </div>

</header>

<!-- ================= MAIN CONTAINER ================= -->

<div class="container">

    <!-- ============ SIDEBAR ============ -->

    <aside class="sidebar">

        <ul>

           <li><a href="dashboard.jsp">Dashboard</a></li>

<li><a href="student-profile.jsp">Student Profile</a></li>

<li><a href="rooms.jsp">Room Management</a></li>

<li><a href="fees.jsp">Fee Management</a></li>

<li><a href="complaints.jsp">Complaints</a></li>

<li><a href="notice.jsp">Notice Board</a></li>

<li><a href="settings.jsp">Settings</a></li>

<li><a href="logout">Logout</a></li>

        </ul>

    </aside>

    <!-- ============ CONTENT AREA ============ -->

    <main class="content">

        <h1>Dashboard</h1>

        <p>Welcome to CampusStay Hostel Management System.</p>

        <div class="cards">

            <div class="card">

                <h3>Total Students</h3>

                <p>0</p>

            </div>

            <div class="card">

                <h3>Available Rooms</h3>

                <p>0</p>

            </div>

            <div class="card">

                <h3>Pending Fees</h3>

                <p>0</p>

            </div>

            <div class="card">

                <h3>Complaints</h3>

                <p>0</p>

            </div>

        </div>

    </main>

</div>

<!-- ================= FOOTER ================= -->

<footer>

    <p>© 2026 CampusStay Hostel Management System</p>

</footer>

<script src="js/dashboard.js"></script>

</body>

</html>
