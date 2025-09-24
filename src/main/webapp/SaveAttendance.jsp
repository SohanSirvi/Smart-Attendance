<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
    String rollNo = request.getParameter("roll_no");
    int lectureId = Integer.parseInt(request.getParameter("lecture_id"));

    Connection con = null;
    PreparedStatement ps = null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Attendance Status</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f8f9fa;
        }
        .status-card {
            max-width: 600px;
            margin: 80px auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
            background: #fff;
            text-align: center;
        }
        .btn-custom {
            margin-top: 20px;
            width: 100%;
        }
    </style>
</head>
<body>

    <div class="status-card">
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/student_attendance_system",
                    "root",
                    "root"
                );

                // insert attendance directly (always new row)
                String sql = "INSERT INTO attendance (stu_roll_no, lecture_id) VALUES (?, ?)";
                ps = con.prepareStatement(sql);
                ps.setString(1, rollNo);
                ps.setInt(2, lectureId);
                ps.executeUpdate();
        %>
                <div class="alert alert-success">
                    ✅ Attendance Marked Successfully!
                </div>
        <%
            } catch(Exception e){
        %>
                <div class="alert alert-danger">
                    ❌ Error: <%= e.getMessage() %>
                </div>
        <%
            } finally {
                if(ps!=null) ps.close();
                if(con!=null) con.close();
            }
        %>

        <a href="MarkAttendance.jsp" class="btn btn-primary btn-custom">
            🔙 Back to Lectures
        </a>
        <a href="StudentDashboard.jsp" class="btn btn-secondary btn-custom">
            🏠 Back to Dashboard
        </a>
    </div>

</body>
</html>
