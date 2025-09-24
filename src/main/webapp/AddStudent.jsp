<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    boolean isSuccess = false;

    if(request.getParameter("add_student") != null){
        try{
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
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/student_attendance_system","root","root");

            String sql = "INSERT INTO students_registration(stu_name, stu_email, stu_password, stu_roll_no, course, year, semester, stu_department, stu_phone_no, stu_address, stu_dob, stu_gender, stu_profile_pic) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, Name);
            ps.setString(2, Email);
            ps.setString(3, Password);
            ps.setString(4, Roll_No);
            ps.setString(5, Course);
            ps.setString(6, Year);
            ps.setString(7, Semester);
            ps.setString(8, Department);
            ps.setString(9, Phone_No);
            ps.setString(10, Address);
            ps.setString(11, Dob);
            ps.setString(12, Gender);
            ps.setString(13, Profile_Pic);

            ps.executeUpdate();
            con.close();
            isSuccess = true;
        } catch(Exception e){
            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Student</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #d4fc79, #96e6a1);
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
            border-color: #28a745;
            box-shadow: 0 0 6px rgba(40, 167, 69, 0.5);
        }
        .btn-register {
            background: #28a745;
            color: white;
            font-weight: 600;
            border-radius: 8px;
            padding: 10px 25px;
            transition: all 0.3s ease;
        }
        .btn-register:hover {
            background: #218838;
            transform: translateY(-2px);
            box-shadow: 0px 5px 15px rgba(40, 167, 69, 0.3);
        }
        .btn-back {
            background: #6c757d;
            color: white;
            font-weight: 600;
            border-radius: 8px;
            padding: 10px 25px;
            transition: all 0.3s ease;
        }
        .btn-back:hover {
            background: #5a6268;
            transform: translateY(-2px);
            box-shadow: 0px 5px 15px rgba(108,117,125,0.3);
        }
        .poster {
            background: #fff;
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
            margin: 100px auto;
            max-width: 600px;
            animation: fadeIn 1s ease-in-out;
        }
        .poster h1 {
            font-size: 2rem;
            color: #28a745;
            font-weight: bold;
        }
        .poster p {
            margin-top: 15px;
            color: #555;
            font-size: 1.1rem;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
<%
    if(isSuccess){
%>
    <!-- Success Poster -->
    <div class="poster">
        <h1>✅ Student Added Successfully!</h1>
        <p>Redirecting to Dashboard...</p>
    </div>
    <script>
        setTimeout(function(){
            window.location.href = "AdminDashboard.jsp";
        }, 3000);
    </script>
<%
    } else {
%>
    <!-- Add Student Form -->
    <div class="container register-container">
        <h2>Add Student</h2>
        <form action="AddStudent.jsp" method="post">
            <!-- Row 1 -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="stu_name" class="form-control" placeholder="Enter Name" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Email</label>
                    <input type="email" name="stu_email" class="form-control" placeholder="Enter Email" required>
                </div>
            </div>
            <!-- Row 2 -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <label class="form-label">Password</label>
                    <input type="password" name="stu_password" class="form-control" placeholder="Enter Password" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Roll Number</label>
                    <input type="text" name="stu_roll_no" class="form-control" placeholder="Enter Roll Number" required>
                </div>
            </div>
            <!-- Row 3 -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <label class="form-label">Course</label>
                    <input type="text" name="course" class="form-control" placeholder="Enter Course">
                </div>
                <div class="col-md-3">
                    <label class="form-label">Year</label>
                    <input type="number" name="year" class="form-control" min="1" max="10" placeholder="Year">
                </div>
                <div class="col-md-3">
                    <label class="form-label">Semester</label>
                    <input type="number" name="semester" class="form-control" min="1" max="12" placeholder="Semester">
                </div>
            </div>
            <!-- Row 4 -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <label class="form-label">Department</label>
                    <input type="text" name="stu_department" class="form-control" placeholder="Enter Department">
                </div>
                <div class="col-md-6">
                    <label class="form-label">Phone Number</label>
                    <input type="text" name="stu_phone_no" value="+91" class="form-control" placeholder="Enter Phone No" required>
                </div>
            </div>
            <!-- Row 5 -->
            <div class="mb-3">
                <label class="form-label">Address</label>
                <textarea name="stu_address" class="form-control" rows="2" placeholder="Enter Address"></textarea>
            </div>
            <!-- Row 6 -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <label class="form-label">Date of Birth</label>
                    <input type="date" name="stu_dob" class="form-control">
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
                <label class="form-label">Profile Picture (URL)</label>
                <input type="url" name="stu_profile_pic" class="form-control" placeholder="Enter Image URL">
            </div>
            <!-- Buttons -->
            <div class="text-center d-flex justify-content-center gap-3">
                <button type="submit" name="add_student" class="btn btn-register">Add Student</button>
                <a href="AdminDashboard.jsp" class="btn btn-back">⬅ Back to Dashboard</a>
            </div>
        </form>
    </div>
<%
    }
%>
</body>
</html>
