<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome (Icons) -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
    body {
        background-color: #f8f9fa;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
    }
    /* Sidebar */
    .sidebar {
        height: 100vh;
        background: #0d6efd;
        color: white;
        position: fixed;
        top: 0;
        left: 0;
        width: 250px;
        padding-top: 20px;
        box-shadow: 2px 0 8px rgba(0,0,0,0.1);
        transition: transform 0.3s ease-in-out;
        z-index: 1000;
    }
    .sidebar.collapsed {
        transform: translateX(-100%);
    }
    .profile-section {
        text-align: center;
        margin-bottom: 30px;
    }
    .profile-section img {
        width: 90px;
        height: 90px;
        border-radius: 50%;
        border: 3px solid #fff;
        object-fit: cover;
    }
    .profile-section h5 {
        margin-top: 10px;
        margin-bottom: 2px;
        font-weight: bold;
        font-size: 18px;
    }
    .profile-section small {
        font-size: 13px;
        color: #dfe6f7;
    }
    .sidebar a {
        color: white;
        text-decoration: none;
        padding: 12px 20px;
        display: flex;
        align-items: center;
        gap: 12px;
        font-size: 16px;
        transition: background 0.3s;
    }
    .sidebar a:hover, .sidebar a.active {
        background: rgba(255, 255, 255, 0.2);
        border-radius: 6px;
    }
    /* Top navbar */
    .topbar {
        height: 60px;
        background: #fff;
        border-bottom: 1px solid #ddd;
        padding: 0 20px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-left: 250px;
        transition: margin-left 0.3s ease-in-out;
    }
    .topbar.collapsed {
        margin-left: 0;
    }
    .toggle-btn {
        background: none;
        border: none;
        font-size: 24px;
        cursor: pointer;
        color: #0d6efd;
    }
    /* Content */
    .content {
        margin-left: 250px;
        padding: 30px;
        transition: margin-left 0.3s ease-in-out;
    }
    .content.collapsed {
        margin-left: 0;
    }
    .card {
        border-radius: 15px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        transition: transform 0.2s ease-in-out;
    }
    .card:hover {
        transform: translateY(-5px);
    }

    /* Mobile Responsive */
    @media (max-width: 768px) {
        .sidebar {
            transform: translateX(-100%);
        }
        .sidebar.show {
            transform: translateX(0);
        }
        .topbar {
            margin-left: 0;
        }
        .content {
            margin-left: 0;
        }
    }
</style>
</head>
<body>

<%
    // Handle logout action
    String action = request.getParameter("action");
    if ("logout".equals(action)) {
        session.invalidate(); // clear session
        response.sendRedirect("Home.jsp"); // redirect to login page
        return; // stop further execution
    }

    // Get student info from session
    String Name = (String) session.getAttribute("stu_name");
    String Email = (String) session.getAttribute("stu_email");
    String Profile_Pic = (String) session.getAttribute("stu_profile_pic");
    if(Profile_Pic == null || Profile_Pic.trim().isEmpty()){
        Profile_Pic = "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"; // default avatar
    }
%>

<!-- Sidebar -->
<div class="sidebar" id="sidebar">
    <div class="profile-section">
        <img src="<%= Profile_Pic %>" alt="Profile Picture">
        <h5><%= Name %></h5>
        <small><%= Email %></small>
    </div>

    <a href="StudentDashboard.jsp"><i class="fas fa-home"></i> Home</a>
    <a href="StudentProfile.jsp"><i class="fas fa-user"></i> Profile</a>
    <a href="MarkAttendance.jsp"><i class="fas fa-calendar-check"></i>Mark Attendance</a>
</div>

<!-- Topbar -->
<div class="topbar" id="topbar">
    <button class="toggle-btn" id="toggleBtn"><i class="fas fa-bars"></i></button>
    <h5 class="mb-0">Student Dashboard</h5>

    <!-- Logout button at top right -->
    <a href="StudentDashboard.jsp?action=logout" class="btn btn-danger btn-sm">
        🚪 Logout
    </a>
</div>

<!-- Main Content -->
<div class="content" id="content">
    <h2 class="mb-4">Welcome, <%= Name %> 👋</h2>

    <div class="row g-4">
        <div class="col-md-6">
            <div class="card text-center p-3">
                <h5 class="card-title"><i class="fas fa-calendar-check text-primary"></i> View Attendance</h5>
                <p class="card-text">Check your subject-wise attendance records.</p>
                <a href="ViewAttendance.jsp" class="btn btn-outline-primary">View</a>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card text-center p-3">
                <h5 class="card-title"><i class="fas fa-user-cog text-info"></i> Profile Settings</h5>
                <p class="card-text">Update your personal and academic details.</p>
                <a href="StudentProfile.jsp" class="btn btn-outline-info">Edit</a>
            </div>
        </div>
    </div>

    <%
        // ---- Fetch Attendance Summary for the logged-in student ----
        String rollNo = (String) session.getAttribute("stu_roll_no");
        if(rollNo == null){
            rollNo = "TEMP123"; // fallback for testing
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        java.util.List<String> subjects = new java.util.ArrayList<>();
        java.util.List<Integer> counts = new java.util.ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/student_attendance_system","root","root");

            String sql = "SELECT l.subject_name, COUNT(a.id) AS attendance_count " +
                         "FROM attendance a " +
                         "JOIN lectures l ON a.lecture_id = l.lecture_id " +
                         "WHERE a.stu_roll_no = ? " +
                         "GROUP BY l.subject_name";
            ps = con.prepareStatement(sql);
            ps.setString(1, rollNo);
            rs = ps.executeQuery();

            while(rs.next()){
                subjects.add(rs.getString("subject_name"));
                counts.add(rs.getInt("attendance_count"));
            }

        } catch(Exception e){
            out.println("<div class='alert alert-danger mt-4'>Error loading attendance summary: "+e.getMessage()+"</div>");
        } finally {
            if(rs!=null) rs.close();
            if(ps!=null) ps.close();
            if(con!=null) con.close();
        }
    %>

    <!-- ===== Attendance Summary Table ===== -->
    <div class="mt-5">
        <h4 class="mb-3">📊 Your Attendance Summary</h4>
        <div class="table-responsive">
            <table class="table table-bordered table-striped">
                <thead class="table-primary">
                    <tr>
                        <th>Subject</th>
                        <th>Lectures Attended</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    if(subjects.size() > 0){
                        for(int i=0; i<subjects.size(); i++){
                %>
                    <tr>
                        <td><%= subjects.get(i) %></td>
                        <td><%= counts.get(i) %></td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="2" class="text-center text-muted">No attendance records found.</td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    const toggleBtn = document.getElementById("toggleBtn");
    const sidebar = document.getElementById("sidebar");

    toggleBtn.addEventListener("click", () => {
        if (window.innerWidth <= 768) {
            sidebar.classList.toggle("show");
        } else {
            sidebar.classList.toggle("collapsed");
            document.getElementById("content").classList.toggle("collapsed");
            document.getElementById("topbar").classList.toggle("collapsed");
        }
    });
</script>

</body>
</html>
