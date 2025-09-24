<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Visualize Attendance</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
body {
    background-color: #f0f2f5;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}
.container {
    max-width: 1400px;
    margin-top: 40px;
}
.summary-card {
    border-radius: 15px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
    padding: 20px;
    text-align: center;
    background: white;
    margin-bottom: 30px;
}
.summary-card h3 {
    margin: 0;
    font-size: 28px;
    font-weight: bold;
    color: #007bff;
}
.summary-card p {
    margin: 5px 0 0;
    color: #6c757d;
    font-size: 16px;
}
.card {
    border-radius: 15px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
    margin-bottom: 30px;
    height: 100%;
}
.card-header {
    background: linear-gradient(135deg, #007bff, #00c6ff);
    color: white;
    font-size: 18px;
    font-weight: bold;
    text-align: center;
    border-radius: 15px 15px 0 0;
}
.chart-container {
    position: relative;
    height: 300px;
    width: 100%;
}
@media (max-width: 768px) {
    .chart-container {
        height: 250px;
    }
}
</style>
</head>
<body>

<div class="container">
    <h2 class="text-center mb-4">📊 Attendance Dashboard</h2>

    <%
        StringBuilder studentNames = new StringBuilder();
        StringBuilder attendanceCounts = new StringBuilder();
        StringBuilder lectureIds = new StringBuilder();
        StringBuilder lectureCounts = new StringBuilder();

        int totalStudents = 0;
        int totalLectures = 0;
        int totalAttendanceRecords = 0;

        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/student_attendance_system","root","root");

            // --- Total Students ---
            PreparedStatement pstS = con.prepareStatement("SELECT COUNT(*) AS cnt FROM students_registration");
            ResultSet rsS = pstS.executeQuery();
            if(rsS.next()) totalStudents = rsS.getInt("cnt");
            rsS.close(); pstS.close();

            // --- Total Lectures ---
            PreparedStatement pstL = con.prepareStatement("SELECT COUNT(DISTINCT lecture_id) AS cnt FROM attendance");
            ResultSet rsL = pstL.executeQuery();
            if(rsL.next()) totalLectures = rsL.getInt("cnt");
            rsL.close(); pstL.close();

            // --- Total Attendance Records ---
            PreparedStatement pstA = con.prepareStatement("SELECT COUNT(*) AS cnt FROM attendance");
            ResultSet rsA = pstA.executeQuery();
            if(rsA.next()) totalAttendanceRecords = rsA.getInt("cnt");
            rsA.close(); pstA.close();

            // Attendance per student
            String sqlStudents = "SELECT s.stu_name, s.stu_roll_no, COUNT(a.id) AS total_present " +
                                 "FROM students_registration s " +
                                 "LEFT JOIN attendance a ON s.stu_roll_no = a.stu_roll_no " +
                                 "GROUP BY s.stu_name, s.stu_roll_no";
            PreparedStatement pst1 = con.prepareStatement(sqlStudents);
            ResultSet rs1 = pst1.executeQuery();
            while(rs1.next()) {
                String name = rs1.getString("stu_name");
                int count = rs1.getInt("total_present");
                studentNames.append("'").append(name).append("',");
                attendanceCounts.append(count).append(",");
            }
            rs1.close();
            pst1.close();

            // Attendance per lecture
            String sqlLectures = "SELECT lecture_id, COUNT(*) AS total_attendance FROM attendance GROUP BY lecture_id";
            PreparedStatement pst2 = con.prepareStatement(sqlLectures);
            ResultSet rs2 = pst2.executeQuery();
            while(rs2.next()) {
                String lectureId = rs2.getString("lecture_id");
                int count = rs2.getInt("total_attendance");
                lectureIds.append("'Lecture ").append(lectureId).append("',");
                lectureCounts.append(count).append(",");
            }
            rs2.close();
            pst2.close();
        } catch(Exception e) {
            out.println("<p class='text-danger'>Error: "+e.getMessage()+"</p>");
        } finally {
            if(con!=null) try{con.close();}catch(Exception e){}
        }
    %>

    <!-- Summary Cards -->
    <div class="row text-center">
        <div class="col-md-4 col-12">
            <div class="summary-card">
                <h3><%=totalStudents%></h3>
                <p>Total Students</p>
            </div>
        </div>
        <div class="col-md-4 col-12">
            <div class="summary-card">
                <h3><%=totalLectures%></h3>
                <p>Total Lectures</p>
            </div>
        </div>
        <div class="col-md-4 col-12">
            <div class="summary-card">
                <h3><%=totalAttendanceRecords%></h3>
                <p>Total Attendance Records</p>
            </div>
        </div>
    </div>

    <!-- Row 1: Full-width bar chart per student -->
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">Attendance per Student (Bar Chart)</div>
                <div class="card-body">
                    <div class="chart-container">
                        <canvas id="studentChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Row 2: Two side-by-side charts -->
    <div class="row">
        <div class="col-md-6 col-12">
            <div class="card">
                <div class="card-header">Combined Attendance per Lecture (Bar Chart)</div>
                <div class="card-body">
                    <div class="chart-container">
                        <canvas id="lectureChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-12">
            <div class="card">
                <div class="card-header">Attendance Distribution by Student (Pie Chart)</div>
                <div class="card-body">
                    <div class="chart-container">
                        <canvas id="pieChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="text-center my-4">
        <a href="AdminDashboard.jsp" class="btn btn-secondary btn-lg">⬅ Back to Dashboard</a>
    </div>
</div>

<script>
    // Chart 1: Per Student Attendance (Bar)
    new Chart(document.getElementById('studentChart').getContext('2d'), {
        type: 'bar',
        data: {
            labels: [<%=studentNames.toString()%>],
            datasets: [{
                label: 'Classes Attended',
                data: [<%=attendanceCounts.toString()%>],
                backgroundColor: '#28a745'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {title:{display:true,text:'Number of Classes Attended by Each Student'}},
            scales:{y:{beginAtZero:true,stepSize:1}}
        }
    });

    // Chart 2: Combined Attendance Per Lecture (Bar)
    new Chart(document.getElementById('lectureChart').getContext('2d'), {
        type: 'bar',
        data: {
            labels: [<%=lectureIds.toString()%>],
            datasets: [{
                label: 'Total Students Present',
                data: [<%=lectureCounts.toString()%>],
                backgroundColor: '#007bff'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {title:{display:true,text:'Total Attendance per Lecture'}},
            scales:{y:{beginAtZero:true,stepSize:1}}
        }
    });

    // Chart 3: Attendance Distribution by Student (Pie)
    new Chart(document.getElementById('pieChart').getContext('2d'), {
        type: 'pie',
        data: {
            labels: [<%=studentNames.toString()%>],
            datasets: [{
                label: 'Attendance Share',
                data: [<%=attendanceCounts.toString()%>],
                backgroundColor: [
                    '#007bff','#28a745','#ffc107','#dc3545','#6f42c1','#20c997','#17a2b8','#fd7e14'
                ]
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {title:{display:true,text:'Share of Total Attendance by Student'}}
        }
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
