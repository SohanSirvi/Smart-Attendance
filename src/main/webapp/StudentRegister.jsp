<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #ffe0e9, #e6f0ff);
            font-family: 'Segoe UI', sans-serif;
        }
        .register-container {
            max-width: 900px;
            margin: 50px auto;
            background: #fff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            animation: fadeIn 1s ease-in-out;
        }
        h2 {
            font-weight: 700;
            color: #333;
            margin-bottom: 25px;
            text-align: center;
        }
        .form-control:focus {
            border-color: #ff3b3b;
            box-shadow: 0 0 6px rgba(255, 59, 59, 0.5);
        }
        .btn-register {
            background: #ff3b3b;
            color: white;
            font-weight: 600;
            border-radius: 8px;
            padding: 10px 25px;
            transition: all 0.3s ease;
        }
        .btn-register:hover {
            background: #e60023;
            transform: translateY(-2px);
            box-shadow: 0px 5px 15px rgba(255, 0, 0, 0.3);
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="container register-container">
    <h2>Student Registration</h2>
    <form action="#" method="get">

        <!-- Row 1 -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label class="form-label">Full Name</label>
                <input type="text" name="stu_name" class="form-control" placeholder="Enter Your Name" required>
            </div>
            <div class="col-md-6">
                <label class="form-label">Email</label>
                <input type="email" name="stu_email" class="form-control" placeholder="Enter Your Email" required>
            </div>
        </div>

        <!-- Row 2 -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label class="form-label">Password</label>
                <input type="password" name="stu_password" class="form-control" placeholder="Enter Your Password" required>
            </div>
            <div class="col-md-6">
                <label class="form-label">Roll Number</label>
                <input type="text" name="stu_roll_no" class="form-control" placeholder="Enter Your Roll_No" required>
            </div>
        </div>

        <!-- Row 3 -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label class="form-label">Course</label>
                <input type="text" name="course" class="form-control" placeholder="Enter Your Course Name">
            </div>
            <div class="col-md-3">
                <label class="form-label">Year</label>
                <input type="number" name="year" class="form-control" min="1" max="10" placeholder="Enter Pursuing Year">
            </div>
            <div class="col-md-3">
                <label class="form-label">Semester</label>
                <input type="number" name="semester" class="form-control" min="1" max="12" placeholder="Enter Current Semester">
            </div>
        </div>

        <!-- Row 4 -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label class="form-label">Department</label>
                <input type="text" name="stu_department" class="form-control" placeholder="Enter Your Department Name">
            </div>
            <div class="col-md-6">
                <label class="form-label">Phone Number</label>
                <input type="text" name="stu_phone_no" value="+91" class="form-control" placeholder="Enter Your Phone_No" required>
            </div>
        </div>

        <!-- Row 5 -->
        <div class="mb-3">
            <label class="form-label">Address</label>
            <textarea name="stu_address" class="form-control" rows="2" placeholder="Enter Your Address"></textarea>
        </div>

        <!-- Row 6 -->
        <div class="row mb-3">
            <div class="col-md-6">
                <label class="form-label">Date of Birth</label>
                <input type="date" name="stu_dob" class="form-control" placeholder="Enter Your DOB">
            </div>
            <div class="col-md-6">
                <label class="form-label">Gender</label>
                <select name="stu_gender" class="form-select">
                    <option value="" selected disabled>-- Select Gender --</option>
                    <option>Male</option>
                    <option>Female</option>
                    <option>Other</option>
                </select>
            </div>
        </div>

        <!-- Row 7 -->
        <div class="mb-3">
            <label class="form-label">Profile Picture</label>
            <input type="url" name="stu_profile_pic" class="form-control" placeholder="Enter URL">
        </div>

        <!-- Submit -->
        <div class="text-center">
            <button type="submit" name="register" class="btn btn-register">Register</button>
        </div>
    </form>
</div>

<%
	try{
		if(request.getParameter("register") != null){
			String Name = request.getParameter("stu_name");
			String Email = request.getParameter("stu_email");
			String Password = request.getParameter("stu_password");
			String Roll_No = request.getParameter("stu_roll_no");
			String Course = request.getParameter("course");
			String Year = request.getParameter("year");
			String Semester = request.getParameter("semester");
			String Department = request.getParameter("stu_department");
			String Phone_No = request.getParameter("stu_phone_no");
			String Address = request.getParameter("stu_address");
			String Dob = request.getParameter("stu_dob");
			String Gender = request.getParameter("stu_gender");
			String Profile_Pic = request.getParameter("stu_profile_pic");
			
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system","root","root");
			
			Statement st = con.createStatement();
			st.executeUpdate("insert into students_registration(stu_name, stu_email, stu_password, stu_roll_no, course, year, semester, stu_department, stu_phone_no, stu_address, stu_dob, stu_gender, stu_profile_pic) values('"+Name+"','"+Email+"','"+Password+"','"+Roll_No+"','"+Course+"','"+Year+"','"+Semester+"','"+Department+"','"+Phone_No+"','"+Address+"','"+Dob+"','"+Gender+"','"+Profile_Pic+"')");
			
			%>
			
			<script>
				alert("Registered Succussfully");
				window.location="StudentLogin.jsp";
			</script>
			
			<%			
		}
	}
	catch(Exception e){
		e.getMessage();
		e.printStackTrace();
	}
%>

</body>
</html>
