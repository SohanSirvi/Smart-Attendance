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
    <title>View Attendance</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f8f9fa;
        }
        .table-container {
            max-width: 1000px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>

    <div class="table-container">
        <h2 class="text-center mb-4">📑 Your Attendance Records</h2>
        <table class="table table-bordered table-striped text-center">
            <thead class="table-primary">
                <tr>
                    <th>#</th>
                    <th>Subject Name</th>
                    <th>Lecture ID</th>
                    <th>Marked At</th>
                </tr>
            </thead>
            <tbody>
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

                        String sql = "SELECT a.id, a.lecture_id, a.marked_at, l.subject_name " +
                                     "FROM attendance a " +
                                     "JOIN lectures l ON a.lecture_id = l.lecture_id " +
                                     "WHERE a.stu_roll_no=? " +
                                     "ORDER BY a.marked_at DESC";
                        ps = con.prepareStatement(sql);
                        ps.setString(1, rollNo);
                        rs = ps.executeQuery();

                        int count = 1;
                        boolean hasData = false;
                        while(rs.next()){
                            hasData = true;
                %>
                            <tr>
                                <td><%= count++ %></td>
                                <td><%= rs.getString("subject_name") %></td>
                                <td><%= rs.getInt("lecture_id") %></td>
                                <td><%= rs.getTimestamp("marked_at") %></td>
                            </tr>
                <%
                        }
                        if(!hasData){
                %>
                            <tr>
                                <td colspan="4" class="text-center text-muted">
                                    ⚠️ No attendance records found.
                                </td>
                            </tr>
                <%
                        }
                    } catch(Exception e){
                %>
                        <tr>
                            <td colspan="4" class="text-center text-danger">
                                ❌ Error: <%= e.getMessage() %>
                            </td>
                        </tr>
                <%
                    } finally {
                        if(rs!=null) rs.close();
                        if(ps!=null) ps.close();
                        if(con!=null) con.close();
                    }
                %>
            </tbody>
        </table>

        <div class="text-center mt-4">
            <a href="StudentDashboard.jsp" class="btn btn-secondary">
                🏠 Back to Dashboard
            </a>
        </div>
    </div>

</body>
</html>
