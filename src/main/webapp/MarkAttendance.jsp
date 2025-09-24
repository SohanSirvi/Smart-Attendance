<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // Get student roll number from session
    String rollNo = (String) session.getAttribute("stu_roll_no");
    if (rollNo == null) {
        rollNo = "TEMP123"; // fallback for testing
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Mark Attendance</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f8f9fa;
        }
        .card {
            transition: transform 0.2s ease-in-out;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .btn-success {
            width: 100%;
        }
    </style>
</head>
<body class="container py-5">

    <h2 class="text-center mb-5">
        📚 All Lectures
    </h2>

    <div class="row g-4">
        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/student_attendance_system",
                    "root",
                    "root"
                );

                String sql = "SELECT * FROM lectures ORDER BY subject_name";
                ps = con.prepareStatement(sql);
                rs = ps.executeQuery();

                boolean hasLectures = false;

                while(rs.next()){
                    hasLectures = true;
        %>
        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <h5 class="card-title text-primary"><%= rs.getString("subject_name") %></h5>
                    <p class="card-text">
                        <strong>Start Time:</strong> <%= rs.getTime("start_time") %><br>
                        <strong>End Time:</strong> <%= rs.getTime("end_time") %>
                    </p>
                    <form action="SaveAttendance.jsp" method="post">
                        <input type="hidden" name="roll_no" value="<%= rollNo %>">
                        <input type="hidden" name="lecture_id" value="<%= rs.getInt("lecture_id") %>">
                        <button type="submit" class="btn btn-success">✅ Mark Attendance</button>
                    </form>
                </div>
            </div>
        </div>
        <%
                }
                if(!hasLectures){
        %>
            <div class="col-12">
                <div class="alert alert-warning text-center">⚠️ No lectures found in database.</div>
            </div>
        <%
                }
            } catch(Exception e){
        %>
            <div class="col-12">
                <div class="alert alert-danger">❌ Error: <%= e.getMessage() %></div>
            </div>
        <%
            } finally {
                if(rs!=null) rs.close();
                if(ps!=null) ps.close();
                if(con!=null) con.close();
            }
        %>
    </div>


    <div class="text-center mt-5">
        <a href="StudentDashboard.jsp" class="btn btn-warning btn-lg">
            🔙 Back to Dashboard
        </a>
    </div>

</body>
</html>
