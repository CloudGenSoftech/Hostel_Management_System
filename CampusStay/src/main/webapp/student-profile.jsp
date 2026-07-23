<%@ page language="java" contentType="text/html;charset=UTF-8"%>

<%@ page import="com.campusstay.model.User"%>
<%@ page import="com.campusstay.model.Student"%>
<%@ page import="com.campusstay.dao.StudentProfileDAO"%>

<%
User user=(User)session.getAttribute("user");

if(user==null){

    response.sendRedirect("login.html");
    return;

}

StudentProfileDAO dao = new StudentProfileDAO();

Student student = dao.getStudentProfile(user.getUserId());
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Student Profile</title>

<link rel="stylesheet" href="css/index.css">

</head>

<body>

<div class="header">

<h2>CampusStay - Student Profile</h2>

<a href="dashboard.jsp">Dashboard</a>

</div>

<div class="content">

<% if(student!=null){ %>

<table border="1" cellpadding="10" cellspacing="0">

<tr>
<td><b>Student Name</b></td>
<td><%= student.getStudentName()%></td>
</tr>

<tr>
<td><b>Father Name</b></td>
<td><%= student.getFatherName()%></td>
</tr>

<tr>
<td><b>Mother Name</b></td>
<td><%= student.getMotherName()%></td>
</tr>

<tr>
<td><b>Gender</b></td>
<td><%= student.getGender()%></td>
</tr>

<tr>
<td><b>Date of Birth</b></td>
<td><%= student.getDateOfBirth()%></td>
</tr>

<tr>
<td><b>Mobile</b></td>
<td><%= student.getMobileNumber()%></td>
</tr>

<tr>
<td><b>Email</b></td>
<td><%= student.getEmail()%></td>
</tr>

<tr>
<td><b>Aadhaar</b></td>
<td><%= student.getAadhaarNumber()%></td>
</tr>

<tr>
<td><b>College</b></td>
<td><%= student.getCollegeName()%></td>
</tr>

<tr>
<td><b>Course</b></td>
<td><%= student.getCourse()%></td>
</tr>

<tr>
<td><b>Year</b></td>
<td><%= student.getYearOfStudy()%></td>
</tr>

<tr>
<td><b>Joining Date</b></td>
<td><%= student.getJoiningDate()%></td>
</tr>

<tr>
<td><b>Guardian</b></td>
<td><%= student.getGuardianName()%></td>
</tr>

<tr>
<td><b>Guardian Mobile</b></td>
<td><%= student.getGuardianMobile()%></td>
</tr>

<tr>
<td><b>Address</b></td>
<td><%= student.getPermanentAddress()%></td>
</tr>

</table>

<% }else{ %>

<h3>Student Profile Not Found.</h3>

<% } %>

<br>

<a href="<%= request.getContextPath() %>/students-services.html" class="back-btn">
    ← Back to Student Services
</a>

</div>

</body>

</html>
