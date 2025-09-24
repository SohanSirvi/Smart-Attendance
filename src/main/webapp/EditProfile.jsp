<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<%
    // Fetch current details from session
    String Name = (String) session.getAttribute("stu_name");
    String Email = (String) session.getAttribute("stu_email");
    String Roll_No = (String) session.getAttribute("stu_roll_no");
    String Course = (String) session.getAttribute("course");
    String Year = (String) session.getAttribute("year");
    String Semester = (String) session.getAttribute("semester");
    String Department = (String) session.getAttribute("stu_department");
    String Phone_No = (String) session.getAttribute("stu_phone_no");
    String Address = (String) session.getAttribute("stu_address");
    String Dob = (String) session.getAttribute("stu_dob");
    String Gender = (String) session.getAttribute("stu_gender");
    String Profile_Pic = (String) session.getAttribute("stu_profile_pic");

    String message = null;
    String alertType = null;

    // Handle update request
    if(request.getParameter("update") != null){
        String newName = request.getParameter("name");
        String newEmail = request.getParameter("email");
        String newPhone = request.getParameter("phone");
        String newDob = request.getParameter("dob");
        String newGender = request.getParameter("gender");
        String newAddress = request.getParameter("address");
        String newProfilePic = request.getParameter("profile_pic");
        String rollno = request.getParameter("rollno");

        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system","root","root");

            String sql = "UPDATE students_registration SET stu_name=?, stu_email=?, stu_phone_no=?, stu_dob=?, stu_gender=?, stu_address=?, stu_profile_pic=? WHERE stu_roll_no=?";
            ps = con.prepareStatement(sql);
            ps.setString(1, newName);
            ps.setString(2, newEmail);
            ps.setString(3, newPhone);
            ps.setString(4, newDob);
            ps.setString(5, newGender);
            ps.setString(6, newAddress);
            ps.setString(7, newProfilePic);
            ps.setString(8, rollno);

            int i = ps.executeUpdate();
            if(i > 0){
                // update session values
                session.setAttribute("stu_name", newName);
                session.setAttribute("stu_email", newEmail);
                session.setAttribute("stu_phone_no", newPhone);
                session.setAttribute("stu_dob", newDob);
                session.setAttribute("stu_gender", newGender);
                session.setAttribute("stu_address", newAddress);
                session.setAttribute("stu_profile_pic", newProfilePic);

                message = "✅ Profile Updated Successfully!";
                alertType = "success";
            } else {
                message = "❌ Update Failed! Please try again.";
                alertType = "danger";
            }
        } catch(Exception e){
            message = "⚠️ Error: " + e.getMessage();
            alertType = "warning";
        } finally {
            if(ps != null) ps.close();
            if(con != null) con.close();
        }
    }
%>

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h3>Edit Profile</h3>
        </div>

        <!-- Banner Section -->
        <%
            if(message != null){
        %>
            <div class="alert alert-<%= alertType %> text-center m-3 p-2 rounded">
                <%= message %>
                <% if("success".equals(alertType)) { %>
                    <a href="StudentProfile.jsp" class="btn btn-sm btn-light ms-3">Go to Profile</a>
                <% } %>
            </div>
        <%
            }
        %>

        <div class="card-body">
            <form method="post">
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label>Name</label>
                        <input type="text" name="name" class="form-control" value="<%= Name %>">
                    </div>
                    <div class="col-md-6">
                        <label>Email</label>
                        <input type="email" name="email" class="form-control" value="<%= Email %>">
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label>Phone</label>
                        <input type="text" name="phone" class="form-control" value="<%= Phone_No %>">
                    </div>
                    <div class="col-md-6">
                        <label>Date of Birth</label>
                        <input type="date" name="dob" class="form-control" value="<%= Dob %>">
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label>Gender</label>
                        <select name="gender" class="form-control">
                            <option value="Male" <%= "Male".equals(Gender) ? "selected" : "" %>>Male</option>
                            <option value="Female" <%= "Female".equals(Gender) ? "selected" : "" %>>Female</option>
                            <option value="Other" <%= "Other".equals(Gender) ? "selected" : "" %>>Other</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label>Address</label>
                        <input type="text" name="address" class="form-control" value="<%= Address %>">
                    </div>
                </div>

                <div class="mb-3">
                    <label>Profile Picture (URL)</label><br>
                    <img src="<%= Profile_Pic != null ? Profile_Pic : "https://via.placeholder.com/150" %>" 
                         class="rounded-circle shadow mb-2" width="120" height="120"><br>
                    <input type="url" name="profile_pic" class="form-control" value="<%= Profile_Pic %>" placeholder="Enter Image URL">
                </div>
                
                <input type="hidden" name="rollno" value="<%= Roll_No %>">
                
                <div class="text-center">
                    <button type="submit" name="update" class="btn btn-success">Update Profile</button>
                    <a href="StudentProfile.jsp" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</div>

</body>
</html>
