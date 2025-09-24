<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // Get the student ID from request
    String id = request.getParameter("id");
    boolean deleted = false;

    if (id != null && !id.trim().isEmpty()) {
        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/student_attendance_system", "root", "root");

            // Prepare DELETE statement
            String sql = "DELETE FROM students_registration WHERE stu_id=?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setInt(1, Integer.parseInt(id));

            // Execute DELETE
            int rows = pst.executeUpdate();
            if (rows > 0) {
                deleted = true;
            }

            pst.close();
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
/* Success Poster Style */
.success-poster {
    position: fixed;
    top: 0; left: 0;
    width: 100%; height: 100%;
    background: rgba(0,0,0,0.7);
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 1000;
}
.success-box {
    background: white;
    padding: 40px;
    border-radius: 20px;
    text-align: center;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}
.success-box h2 {
    color: #dc3545;
    font-weight: bold;
}
.success-box p {
    margin-top: 10px;
    font-size: 16px;
}
</style>
</head>
<body>
<%
    if (deleted) {
%>
<!-- Success Poster -->
<div class="success-poster">
    <div class="success-box">
        <h2>🗑 Student Deleted Successfully!</h2>
        <p>Redirecting to Dashboard...</p>
    </div>
</div>
<script>
    // Redirect back to Admin Dashboard after 2.5 seconds
    setTimeout(function(){
        window.location.href = "AdminDashboard.jsp";
    }, 2500);
</script>
<%
    } else {
%>
<!-- Error or Direct Access -->
<div class="container text-center mt-5">
    <h3 class="text-danger">⚠ Unable to delete student or no ID provided.</h3>
    <a href="AdminDashboard.jsp" class="btn btn-secondary mt-3">⬅ Back to Dashboard</a>
</div>
<%
    }
%>
</body>
</html>
