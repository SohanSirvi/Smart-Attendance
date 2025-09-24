<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Login</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
body {
	background: linear-gradient(135deg, #e6f0ff, #ffe0e9);
	font-family: 'Segoe UI', sans-serif;
	height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
}

.login-container {
	width: 100%;
	max-width: 450px;
	background: #fff;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.1);
	animation: fadeIn 1s ease-in-out;
}

h2 {
	text-align: center;
	font-weight: 700;
	color: #333;
	margin-bottom: 25px;
}

.form-control:focus {
	border-color: #ff3b3b;
	box-shadow: 0 0 6px rgba(255, 59, 59, 0.5);
}

.btn-login {
	width: 100%;
	background: #ff3b3b;
	color: #fff;
	font-weight: 600;
	border-radius: 8px;
	padding: 10px;
	transition: all 0.3s ease;
}

.btn-login:hover {
	background: #e60023;
	transform: translateY(-2px);
	box-shadow: 0px 5px 15px rgba(255, 0, 0, 0.3);
}

.extra-links {
	text-align: center;
	margin-top: 15px;
}

.extra-links a {
	text-decoration: none;
	color: #ff3b3b;
	font-weight: 500;
}

.extra-links a:hover {
	text-decoration: underline;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(20px);
}

to {
	opacity: 1;
	transform: translateY(0);
}
}
</style>
</head>
<body>

	<div class="login-container">
		<h2>Student Login</h2>
		<form action="#" method="get">
			<div class="mb-3">
				<label class="form-label">Email</label> <input type="email"
					name="stu_email" class="form-control"
					placeholder="Enter your email" required>
			</div>
			<div class="mb-3">
				<label class="form-label">Password</label> <input type="password"
					name="stu_password" class="form-control"
					placeholder="Enter your password" required>
			</div>
			<button type="submit" name="login" class="btn btn-login">Login</button>

			<div class="extra-links">
				<p>
					Don’t have an account? <a href="StudentRegister.jsp">Register
						Here</a>
				</p>
			</div>
		</form>
	</div>

	<%
	try {
		if (request.getParameter("login") != null) {
			String Email = request.getParameter("stu_email");
			String Password = request.getParameter("stu_password");

			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system", "root",
			"root");

			PreparedStatement ps = con.prepareStatement("select * from students_registration where stu_email=? and stu_password=?");
			ps.setString(1, Email);
			ps.setString(2, Password);

			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
		HttpSession ses = request.getSession();
		ses.setAttribute("stu_name", rs.getString("stu_name"));
		ses.setAttribute("stu_email", rs.getString("stu_email"));
		ses.setAttribute("stu_password", rs.getString("stu_password"));
		ses.setAttribute("stu_roll_no", rs.getString("stu_roll_no"));
		ses.setAttribute("course", rs.getString("Course"));
		ses.setAttribute("year", rs.getString("year"));
		ses.setAttribute("semester", rs.getString("semester"));
		ses.setAttribute("stu_department", rs.getString("stu_department"));
		ses.setAttribute("stu_phone_no", rs.getString("stu_phone_no"));
		ses.setAttribute("stu_address", rs.getString("stu_address"));
		ses.setAttribute("stu_dob", rs.getString("stu_dob"));
		ses.setAttribute("stu_gender", rs.getString("stu_gender"));
		ses.setAttribute("stu_profile_pic", rs.getString("stu_profile_pic"));
	%>
		<script>
			alert("Login Successful");
		</script>
	<%
	response.sendRedirect("StudentDashboard.jsp");

	} else {
	response.sendRedirect("StudentRegister.jsp");
	}
	}
	} catch (Exception e) {
	e.getMessage();
	e.printStackTrace();
	}
	%>

</body>
</html>
