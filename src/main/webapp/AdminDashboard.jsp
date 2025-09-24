<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
    body {
        background-color: #f8f9fa;
    }
    .sidebar {
        height: 100vh;
        background-color: #343a40;
        color: white;
        padding-top: 20px;
        position: fixed;
        width: 220px;
        top: 0;
        left: 0;
    }
    .sidebar a {
        color: white;
        display: block;
        padding: 12px 20px;
        text-decoration: none;
        font-size: 16px;
    }
    .sidebar a:hover {
        background-color: #495057;
        border-radius: 5px;
    }
    .content {
        margin-left: 240px;
        padding: 20px;
    }
    .student-card {
        border-radius: 15px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        transition: transform 0.2s ease-in-out;
    }
    .student-card:hover {
        transform: translateY(-5px);
    }
    .student-card img {
        width: 100px;
        height: 100px;
        border-radius: 50%;
        object-fit: cover;
        border: 3px solid #fff;
        box-shadow: 0 2px 6px rgba(0,0,0,0.2);
    }
    .card-body {
        text-align: center;
    }
    .btn-group {
        display: flex;
        justify-content: center;
        gap: 8px;
        flex-wrap: wrap;
    }
    .logout-btn {
        position: absolute;
        top: 15px;
        right: 25px;
    }
</style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <h4 class="text-center mb-4">📊 Admin Panel</h4>
    <a href="AdminDashboard.jsp"><i class="fas fa-home"></i> Home</a>
    <a href="VisualizeAttendance.jsp"><i class="fas fa-chart-pie"></i> Visualize Attendance</a>
    <a href="AddStudent.jsp"><i class="fas fa-user-plus"></i> Add New Student</a>
    <a href="RemoveAttendance.jsp"><i class="fas fa-calendar-times"></i> Remove Attendance</a>
</div>

<!-- Logout Button -->
<a href="Home.jsp" class="btn btn-danger logout-btn">
    <i class="fas fa-sign-out-alt"></i> Logout
</a>

<!-- Main Content -->
<div class="content">
    <div class="container my-5">
        <h2 class="mb-4 text-primary text-center">👨‍💼 Admin Dashboard</h2>
        <div class="row g-4">

        <%
            // Fetch students from DB
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system", "root", "root");

                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM students_registration");

                while(rs.next()){
                    String id = rs.getString("stu_id");
                    String name = rs.getString("stu_name");
                    String dept = rs.getString("stu_department");
                    String profilePic = rs.getString("stu_profile_pic");

                    if(profilePic == null || profilePic.trim().isEmpty()){
                        profilePic = "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";
                    }
        %>
            <!-- Student Card -->
            <div class="col-md-4">
                <div class="card student-card p-3">
                    <div class="text-center">
                        <img src="<%= profilePic %>" alt="Profile Pic">
                    </div>
                    <div class="card-body">
                        <h5 class="card-title"><%= name %></h5>
                        <p class="text-muted"><%= dept %></p>

                        <!-- CRUD Buttons -->
                        <div class="btn-group">
                            <a href="ViewStudent.jsp?id=<%= id %>" class="btn btn-outline-primary btn-sm">
                                👁 View
                            </a>
                            <a href="EditStudent.jsp?id=<%= id %>" class="btn btn-outline-warning btn-sm">
                                ✏ Edit
                            </a>
                            <a href="DeleteStudent.jsp?id=<%= id %>" class="btn btn-outline-danger btn-sm"
                               onclick="return confirm('Are you sure you want to delete this student?');">
                                🗑 Delete
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        <%
                }
                con.close();
            } catch(Exception e){
                out.println("<p class='text-danger'>Error: " + e.getMessage() + "</p>");
            }
        %>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
