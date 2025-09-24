<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Remove Attendance</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background: #f4f6f9;
    }

    header {
        background: #2E5799;
        color: white;
        padding: 15px;
        text-align: center;
        font-size: 22px;
        font-weight: bold;
        box-shadow: 0 2px 6px rgba(0,0,0,0.2);
    }

    .container {
        width: 90%;
        max-width: 1100px;
        margin: 30px auto;
        background: white;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
    }

    table {
        border-collapse: collapse;
        width: 100%;
        margin-top: 20px;
    }

    th, td {
        border: 1px solid #ddd;
        padding: 12px;
        text-align: center;
    }

    th {
        background: #2E5799;
        color: white;
    }

    tr:nth-child(even) {
        background: #f9f9f9;
    }

    tr:hover {
        background: #eef3ff;
        transition: 0.3s;
    }

    button {
        background-color: red;
        color: white;
        border: none; 
        padding: 8px 14px;
        cursor: pointer;
        border-radius: 6px;
        font-size: 14px;
        transition: 0.3s;
    }

    button:hover {
        background-color: darkred;
        transform: scale(1.05);
    }

    .back-btn {
        background: #2E5799;
        margin-top: 20px;
        display: inline-block;
        text-decoration: none;
        padding: 10px 18px;
        border-radius: 6px;
        color: white;
        font-size: 15px;
        transition: 0.3s;
    }

    .back-btn:hover {
        background: #24497a;
    }

    /* Success/Error Banner */
    .banner {
        padding: 12px;
        border-radius: 6px;
        margin-bottom: 15px;
        font-weight: bold;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .success {
        background: #d4edda;
        color: #155724;
        border: 1px solid #c3e6cb;
    }

    .error {
        background: #f8d7da;
        color: #721c24;
        border: 1px solid #f5c6cb;
    }

    .close-btn {
        background: transparent;
        color: inherit;
        font-size: 18px;
        font-weight: bold;
        border: none;
        cursor: pointer;
    }

</style>
</head>
<body>

<header>Manage Attendance</header>

<div class="container">

<%
    String message = "";
    String messageType = "";

    // If admin clicked "Remove Attendance" button
    if(request.getParameter("attendance_id") != null){
        int attendanceId = Integer.parseInt(request.getParameter("attendance_id"));
        Connection con = null;
        PreparedStatement pst = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system", "root", "root");
            String query = "DELETE FROM attendance WHERE id=?";
            pst = con.prepareStatement(query);
            pst.setInt(1, attendanceId);
            pst.executeUpdate();

            message = "✅ Attendance removed successfully!";
            messageType = "success";
        } catch(Exception e){
            message = "❌ Error: " + e.getMessage();
            messageType = "error";
        } finally {
            if(pst!=null) pst.close();
            if(con!=null) con.close();
        }
    }
%>

<% if(!message.equals("")) { %>
    <div class="banner <%=messageType%>">
        <span><%=message%></span>
        <button class="close-btn" onclick="this.parentElement.style.display='none';">&times;</button>
    </div>
<% } %>

<%
    // Display updated attendance records
    Connection con = null;
    Statement st = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system", "root", "root");
        st = con.createStatement();

        String query = "SELECT a.id, s.stu_name, s.stu_roll_no, l.subject_name, a.marked_at " +
                       "FROM attendance a " +
                       "JOIN students_registration s ON a.stu_roll_no = s.stu_roll_no " +
                       "JOIN lectures l ON a.lecture_id = l.lecture_id";
        rs = st.executeQuery(query);
%>

<table>
    <tr>
        <th>Roll No</th>
        <th>Name</th>
        <th>Subject</th>
        <th>Marked At</th>
        <th>Action</th>
    </tr>
<%
        while(rs.next()){
%>
    <tr>
        <td><%=rs.getInt("stu_roll_no")%></td>
        <td><%=rs.getString("stu_name")%></td>
        <td><%=rs.getString("subject_name")%></td>
        <td><%=rs.getTimestamp("marked_at")%></td>
        <td>
            <form method="get" action="#">
                <input type="hidden" name="attendance_id" value="<%=rs.getInt("id")%>">
                <button type="submit">Remove</button>
            </form>
        </td>
    </tr>
<%
        }
%>
</table>

<%
    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    } finally {
        if(rs!=null) rs.close();
        if(st!=null) st.close();
        if(con!=null) con.close();
    }
%>

    <!-- Back button at bottom -->
    <div style="text-align: center;">
        <a href="AdminDashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>
    </div>

</div>
</body>
</html>
