<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Profile</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background-color: #f0f2f5;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.profile-card {
	max-width: 1000px;
	margin: 40px auto;
	background: #fff;
	border-radius: 20px;
	overflow: hidden;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
}

.profile-header {
	background: linear-gradient(135deg, #007bff, #00c6ff);
	color: #fff;
	padding: 40px 20px;
	text-align: center;
}

.profile-pic {
	width: 150px;
	height: 150px;
	object-fit: cover;
	border-radius: 50%;
	border: 5px solid #fff;
	margin-top: -75px;
	background: #fff;
}

.info-section {
	padding: 30px;
}

.info-title {
	font-weight: 600;
	font-size: 14px;
	color: #6c757d;
	margin-bottom: 5px;
}

.info-value {
	font-size: 16px;
	margin-bottom: 20px;
}

.edit-btn {
	margin: 20px auto 30px;
	display: block;
	width: 200px;
}
</style>
</head>
<body>

	<%
	String Name = (String) session.getAttribute("stu_name");
	String Email = (String) session.getAttribute("stu_email");
	String Roll_No = (String) session.getAttribute("stu_roll_no");
	String Course = (String) session.getAttribute("course");
	String Year = (String) session.getAttribute("year");
	String Semester = (String) session.getAttribute("semester");
	String Department = (String) session.getAttribute("stu_department");
	String Phone_No = (String) session.getAttribute("stu_phone_no");
	String Address = (String) session.getAttribute("stu_address");
	String Dob = (String) session.getAttribute("stu_dob");
	String Gender = (String) session.getAttribute("stu_gender");
	String Profile_Pic = (String) session.getAttribute("stu_profile_pic");
	%>

	<div class="container">
		<div class="profile-card">
			<!-- Header -->
			<div class="profile-header">
				<h2 class="mb-0 text-start"><%=Name%></h2>
				<p class="mb-0 text-start"><%=Department%>
					-
					<%=Course%></p>
			</div>

			<!-- Profile Picture -->
			<div class="text-center">
				<img
					src="<%=Profile_Pic != null ? Profile_Pic : "https://via.placeholder.com/150"%>"
					alt="Profile Picture" class="profile-pic shadow">
			</div>

			<!-- Info Section -->
			<div class="info-section">
				<div class="row">
					<div class="col-md-6">
						<div class="info-title">Roll No</div>
						<div class="info-value"><%=Roll_No%></div>
					</div>
					<div class="col-md-6">
						<div class="info-title">Email</div>
						<div class="info-value"><%=Email%></div>
					</div>
					<div class="col-md-6">
						<div class="info-title">Phone</div>
						<div class="info-value"><%=Phone_No%></div>
					</div>
					<div class="col-md-6">
						<div class="info-title">Date of Birth</div>
						<div class="info-value"><%=Dob%></div>
					</div>
					<div class="col-md-6">
						<div class="info-title">Gender</div>
						<div class="info-value"><%=Gender%></div>
					</div>
					<div class="col-md-6">
						<div class="info-title">Year</div>
						<div class="info-value"><%=Year%></div>
					</div>
					<div class="col-md-6">
						<div class="info-title">Semester</div>
						<div class="info-value"><%=Semester%></div>
					</div>
					<div class="col-md-12">
						<div class="info-title">Address</div>
						<div class="info-value"><%=Address%></div>
					</div>
				</div>
			</div>

			<!-- Edit Profile & Back Buttons -->
			<div class="text-center my-4">
				<a href="EditProfile.jsp" class="btn btn-primary btn-lg me-3">
					✏️ Edit Profile </a> <a href="StudentDashboard.jsp"
					class="btn btn-secondary btn-lg"> 🏠 Back to Dashboard </a>
			</div>


		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
