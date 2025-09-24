<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Info</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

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
</style>
</head>
<body>

<%
    String id = request.getParameter("id"); 
    String Name="", Email="", Roll_No="", Course="", Year="", Semester="", Department="", Phone_No="", Address="", Dob="", Gender="", Profile_Pic="";
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system", "root", "root");
        PreparedStatement pst = con.prepareStatement("SELECT * FROM students_registration WHERE stu_id=?");
        pst.setString(1, id);
        ResultSet rs = pst.executeQuery();
        
        if(rs.next()){
            Name = rs.getString("stu_name");
            Email = rs.getString("stu_email");
            Roll_No = rs.getString("stu_roll_no");
            Course = rs.getString("course");
            Year = rs.getString("year");
            Semester = rs.getString("semester");
            Department = rs.getString("stu_department");
            Phone_No = rs.getString("stu_phone_no");
            Address = rs.getString("stu_address");
            Dob = rs.getString("stu_dob");
            Gender = rs.getString("stu_gender");
            Profile_Pic = rs.getString("stu_profile_pic");
        }
        con.close();
    } catch(Exception e) {
        out.println("<p class='text-danger'>Error: "+e.getMessage()+"</p>");
    }
%>

<div class="container">
    <div class="profile-card">
        <!-- Header -->
        <div class="profile-header">
            <h2 class="mb-0 text-start"><%=Name%></h2>
            <p class="mb-0 text-start"><%=Department%> - <%=Course%></p>
        </div>

        <!-- Profile Picture -->
        <div class="text-center">
            <img src="<%= (Profile_Pic != null && !Profile_Pic.trim().isEmpty()) ? Profile_Pic : "https://via.placeholder.com/150" %>"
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

        <!-- Back Button -->
        <div class="text-center my-4">
            <a href="AdminDashboard.jsp" class="btn btn-secondary btn-lg">⬅ Back to Dashboard</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
