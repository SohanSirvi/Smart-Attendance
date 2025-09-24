<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(to right, #2E5799, #4a90e2);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .login-container {
        background: #fff;
        padding: 35px;
        border-radius: 12px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.2);
        width: 100%;
        max-width: 420px;
        text-align: center;
        animation: fadeIn 0.6s ease-in-out;
    }

    .login-container h2 {
        margin-bottom: 25px;
        font-weight: bold;
        color: #2E5799;
    }

    .form-label {
        font-weight: 500;
        color: #333;
        text-align: left;
        display: block;
    }

    .form-control {
        border-radius: 8px;
        padding: 10px;
    }

    .btn-login {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        background: #2E5799;
        color: white;
        font-size: 16px;
        font-weight: 600;
        border: none;
        transition: 0.3s;
    }

    .btn-login:hover {
        background: #24497a;
        transform: scale(1.02);
    }

    .error-msg {
        margin-top: 15px;
        color: #d9534f;
        font-weight: 500;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }
</style>
</head>
<body>

    <div class="login-container">
        <h2><i class="fas fa-user-shield"></i> Admin Login</h2>
        <form action="#" method="get">
            <div class="mb-3">
                <label class="form-label">Email</label> 
                <input type="email" name="admin_email" class="form-control"
                       placeholder="Enter your email" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label> 
                <input type="password" name="admin_password" class="form-control"
                       placeholder="Enter your password" required>
            </div>
            <button type="submit" name="adminlogin" class="btn btn-login">
                <i class="fas fa-sign-in-alt"></i> Login
            </button>
        </form>

        <% if(request.getParameter("error") != null) { %>
            <div class="error-msg"><%= request.getParameter("error") %></div>
        <% } %>
    </div>

    <%
        if(request.getParameter("adminlogin") != null){
            String Email = request.getParameter("admin_email");
            String Password = request.getParameter("admin_password");
            
            if(Email.equals("sohan.admin@sohansirvi.com") && Password.equals("Sohan2003")){
                response.sendRedirect("AdminDashboard.jsp");
            }
            else{
                response.sendRedirect("AdminLogin.jsp?error=Invalid Email or Password");
            }
        }
    %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
