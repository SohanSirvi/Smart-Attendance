<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background-color: #f8f9fa;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}
.container {
    max-width: 800px;
    margin-top: 40px;
}
.card {
    border-radius: 15px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
}
.card-header {
    background: linear-gradient(135deg, #007bff, #00c6ff);
    color: white;
    text-align: center;
    font-size: 20px;
    font-weight: bold;
    border-radius: 15px 15px 0 0;
}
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
    color: #28a745;
    font-weight: bold;
}
.success-box p {
    margin-top: 10px;
    font-size: 16px;
}
</style>
</head>
<body>

<div class="container">
    <div class="card">
        <div class="card-header">✏️ Edit Student</div>
        <div class="card-body">

        <%
            String stuId = request.getParameter("id");
            boolean updated = false;

            String name="", email="", rollNo="", dept="", course="", year="", semester="", phone="", address="", dob="", gender="", profilePic="";

            // ✅ Update Logic
            if(request.getParameter("updateStudent") != null){
                name = request.getParameter("stu_name");
                email = request.getParameter("stu_email");
                rollNo = request.getParameter("stu_roll_no");
                dept = request.getParameter("stu_department");
                course = request.getParameter("course");
                year = request.getParameter("year");
                semester = request.getParameter("semester");
                phone = request.getParameter("stu_phone_no");
                address = request.getParameter("stu_address");
                dob = request.getParameter("stu_dob");
                gender = request.getParameter("stu_gender");
                profilePic = request.getParameter("stu_profile_pic");

                try{
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system","root","root");

                    String sql = "UPDATE students_registration SET stu_name=?, stu_email=?, stu_roll_no=?, stu_department=?, course=?, year=?, semester=?, stu_phone_no=?, stu_address=?, stu_dob=?, stu_gender=?, stu_profile_pic=? WHERE stu_id=?";
                    PreparedStatement pst = con.prepareStatement(sql);

                    pst.setString(1, name);
                    pst.setString(2, email);
                    pst.setString(3, rollNo);
                    pst.setString(4, dept);
                    pst.setString(5, course);
                    pst.setString(6, year);
                    pst.setString(7, semester);
                    pst.setString(8, phone);
                    pst.setString(9, address);
                    pst.setString(10, dob);
                    pst.setString(11, gender);
                    pst.setString(12, profilePic);
                    pst.setInt(13, Integer.parseInt(stuId));

                    int rows = pst.executeUpdate();
                    if(rows>0){
                        updated = true;   // ✅ trigger success poster
                    }
                    con.close();
                }catch(Exception e){
                    out.println("<p style='color:red'>Error: "+e.getMessage()+"</p>");
                }
            }

            // ✅ Fetch existing student details
            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system","root","root");

                String sql = "SELECT * FROM students_registration WHERE stu_id=?";
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setInt(1, Integer.parseInt(stuId));
                ResultSet rs = pst.executeQuery();

                if(rs.next()){
                    if(name.equals("")) name = rs.getString("stu_name");
                    if(email.equals("")) email = rs.getString("stu_email");
                    if(rollNo.equals("")) rollNo = rs.getString("stu_roll_no");
                    if(dept.equals("")) dept = rs.getString("stu_department");
                    if(course.equals("")) course = rs.getString("course");
                    if(year.equals("")) year = rs.getString("year");
                    if(semester.equals("")) semester = rs.getString("semester");
                    if(phone.equals("")) phone = rs.getString("stu_phone_no");
                    if(address.equals("")) address = rs.getString("stu_address");
                    if(dob.equals("")) dob = rs.getString("stu_dob");
                    if(gender.equals("")) gender = rs.getString("stu_gender");
                    if(profilePic.equals("")) profilePic = rs.getString("stu_profile_pic");
                }
                con.close();
            }catch(Exception e){
                out.println("<p style='color:red'>Error: "+e.getMessage()+"</p>");
            }
        %>

        <!-- Edit Student Form -->
        <form method="post" action="EditStudent.jsp">
            <input type="hidden" name="id" value="<%=stuId%>">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="stu_name" class="form-control" value="<%=name%>" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="stu_email" class="form-control" value="<%=email%>" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Roll No</label>
                <input type="text" name="stu_roll_no" class="form-control" value="<%=rollNo%>" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Department</label>
                <input type="text" name="stu_department" class="form-control" value="<%=dept%>">
            </div>
            <div class="mb-3">
                <label class="form-label">Course</label>
                <input type="text" name="course" class="form-control" value="<%=course%>">
            </div>
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Year</label>
                    <input type="text" name="year" class="form-control" value="<%=year%>">
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Semester</label>
                    <input type="text" name="semester" class="form-control" value="<%=semester%>">
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label">Phone</label>
                <input type="text" name="stu_phone_no" class="form-control" value="<%=phone%>">
            </div>
            <div class="mb-3">
                <label class="form-label">Address</label>
                <textarea name="stu_address" class="form-control"><%=address%></textarea>
            </div>
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Date of Birth</label>
                    <input type="date" name="stu_dob" class="form-control" value="<%=dob%>">
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Gender</label>
                    <select name="stu_gender" class="form-control">
                        <option value="Male" <%= "Male".equals(gender)?"selected":"" %>>Male</option>
                        <option value="Female" <%= "Female".equals(gender)?"selected":"" %>>Female</option>
                        <option value="Other" <%= "Other".equals(gender)?"selected":"" %>>Other</option>
                    </select>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label">Profile Picture URL</label>
                <input type="text" name="stu_profile_pic" class="form-control" value="<%=profilePic%>">
            </div>

            <div class="text-center">
            	<button type="submit" name="updateStudent" class="btn btn-primary">💾 Save Changes</button>
            	<a href="AdminDashboard.jsp" class="btn btn-secondary">⬅ Back to Dashboard</a>
            </div>
        </form>

        </div>
    </div>
</div>

<!-- ✅ Success Poster with Redirect -->
<% if(updated) { %>
<div class="success-poster">
    <div class="success-box">
        <h2>✅ Student Updated!</h2>
        <p>You will be redirected to AdminDashboard page...</p>
    </div>
</div>

<script>
    setTimeout(function(){
        window.location.href = "AdminDashboard.jsp";
    }, 2500); // redirect in 2.5 seconds
</script>
<% } %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
