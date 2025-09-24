<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Smart Attendance</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  
  <!-- Updated CSS -->
  <style>
  /* RESET & BASE */
  * {margin:0;padding:0;box-sizing:border-box;}
  html {scroll-behavior:smooth;}
  body {
    font-family:'Poppins',sans-serif;
    color:#333;
    background:linear-gradient(135deg,#ffe0e9,#e6f0ff);
    min-height:100vh;
    display:flex;
    flex-direction:column;
    line-height:1.6;
  }

  /* NAVBAR */
  nav {
    display:flex;justify-content:space-between;align-items:center;
    background:linear-gradient(90deg,#000,#1a1a1a);
    padding:20px 40px;flex-wrap:wrap;position:sticky;top:0;z-index:10;
    box-shadow:0 4px 12px rgba(255,0,0,0.4);
  }
  .logo img {height:50px;transition:transform 0.3s ease;}
  .logo img:hover {transform:scale(1.1);}
  
  /* MENU */
  .menu {display:flex;gap:30px;}
  .menu a {
    color:#fff;text-decoration:none;font-size:17px;font-weight:500;
    position:relative;transition:color 0.3s ease;
  }
  .menu a::after {
    content:"";position:absolute;left:0;bottom:-5px;width:0%;height:2px;
    background:#ff0000;transition:0.3s;
  }
  .menu a:hover {color:#ff0000;text-shadow:0 0 6px #ff3333;}
  .menu a:hover::after {width:100%;}

  /* BUTTONS */
  .buttons {display:flex;gap:12px;}
  .buttons a {
    padding:10px 18px;border-radius:25px;font-size:14px;font-weight:bold;
    text-decoration:none;transition:all 0.3s ease;
  }
  .student-btn {
    background:#ff0000;color:#fff;box-shadow:0 3px 6px rgba(255,0,0,0.3);
  }
  .student-btn:hover {
    background:#fff;color:black;transform:translateY(-3px);
    box-shadow:0 6px 12px rgba(255,0,0,0.5);
  }
  .admin-btn {
    background:#fff;color:#000;box-shadow:0 3px 6px rgba(255,0,0,0.2);
  }
  .admin-btn:hover {
    background:#ff0000;color:#fff;transform:translateY(-3px);
    box-shadow:0 6px 12px rgba(255,0,0,0.5);
  }

  /* HAMBURGER */
  .hamburger {display:none;flex-direction:column;cursor:pointer;}
  .hamburger span {
    height:3px;width:28px;background:#fff;margin:5px;border-radius:5px;transition:0.3s;
  }

  /* HERO SECTION */
  .hero-section {
    flex:1;display:flex;align-items:center;justify-content:center;padding:40px 20px;
  }
  .hero-section .row {
    border-radius:20px;overflow:hidden;background:#fff;animation:fadeIn 1s ease-in-out;
  }
  .hero-image img {
    width:100%;height:100%;object-fit:cover;animation:floatImg 3s ease-in-out infinite;
  }
  .hero-card {
    border-radius:15px;background:#fff;transition:transform 0.3s ease,box-shadow 0.3s ease;
  }
  .hero-card:hover {
    transform:translateY(-5px);box-shadow:0px 10px 25px rgba(0,0,0,0.15);
  }
  .hero-card h2 {
    font-size:28px;font-weight:700;color:#ff0000;
  }
  .hero-card p {font-size:18px;color:#555;}
  .hero-card a {
    font-size:18px;font-weight:600;border-radius:8px;transition:all 0.3s ease;
  }
  .hero-card a:hover {
    transform:translateY(-3px);box-shadow:0px 6px 15px rgba(0,0,0,0.3);
  }

  /* SECTIONS */
  section {padding:60px 20px;color:#333;text-align:center;}
  section h2 {font-weight:700;margin-bottom:40px;color:#ff0000;}
  .icon-box {
    background:#fff;border-radius:15px;padding:30px 20px;
    box-shadow:0 6px 15px rgba(0,0,0,0.1);transition:transform 0.3s ease;height:100%;
  }
  .icon-box:hover {transform:translateY(-5px);}
  .icon-box i {font-size:40px;color:#ff0000;margin-bottom:20px;}
  .icon-box h5 {font-weight:bold;margin-bottom:10px;}
  .icon-box p {color:#555;}

  /* FOOTER */
  footer {
    background:#000;color:#ccc;padding:25px 10px;text-align:center;
  }
  footer a {color:#ff0000;text-decoration:none;}

  /* RESPONSIVE */
  @media (max-width:900px){
    .menu,.buttons{
      display:none;width:100%;flex-direction:column;text-align:center;background:#000;
      padding:20px 0;animation:slideDown 0.4s ease forwards;
    }
    .menu.active,.buttons.active{display:flex;}
    nav{flex-direction:column;align-items:flex-start;padding:18px 25px;}
    .hamburger{display:flex;position:absolute;top:22px;right:25px;}
    .menu a{padding:10px 0;font-size:18px;}
    .buttons a{margin-top:8px;width:85%;margin-left:auto;margin-right:auto;}
  }
  @keyframes fadeIn {from{opacity:0;transform:translateY(20px);}to{opacity:1;transform:translateY(0);}}
  @keyframes floatImg {0%,100%{transform:translateY(0);}50%{transform:translateY(-10px);}}
  @keyframes slideDown {from{opacity:0;transform:translateY(-10px);}to{opacity:1;transform:translateY(0);}}
  </style>
</head>
<body>
	
  <nav>
    <!-- Logo -->
    <div class="logo">
    	<img src="Images/Logo.PNG" height="50px"/>
    </div>

    <!-- Center Menu -->
    <div class="menu">
      <a href="#home">Home</a>
      <a href="#about">About</a>
      <a href="#contact">Contact</a>
    </div>

    <!-- Right Login Links -->
    <div class="buttons">
      <a href="StudentLogin.jsp" class="student-btn">Student Login</a>
      <a href="AdminLogin.jsp" class="admin-btn">Admin Login</a>
    </div>

    <!-- Hamburger -->
    <div class="hamburger" onclick="toggleMenu()">
      <span></span>
      <span></span>
      <span></span>
    </div>
  </nav>
  
   <!-- Hero Section -->
    <div id="home" class="container-fluid hero-section">
        <div class="row w-100 shadow-lg" style="border-radius: 20px; overflow: hidden;">

            <!-- Left Side Image -->
            <div class="col-lg-6 col-md-5 d-none d-md-block hero-image">
            	<img src="Images/Hero.jpeg" class="img-fluid"/>
            </div>

            <!-- Right Side Card -->
            <div class="col-lg-6 col-md-7 d-flex justify-content-center align-items-center bg-white">
                <div class="card p-5 text-center hero-card w-75 shadow-sm">
                    <h2 class="mb-4 fw-bold">Welcome to Smart Student Attendance System</h2>
                    <p class="mb-4 fs-5">If you are a new student, please register below.</p>
                    <a href="StudentRegister.jsp" class="btn btn-success btn-lg px-5">✨ Register Now</a>
                </div>
            </div>

        </div>
    </div>

    <!-- About Section -->
<section id="about">
  <h2>About Us</h2>
  <div class="container">
    <div class="row g-4">
      <div class="col-md-4">
        <div class="icon-box">
          <i class="fas fa-graduation-cap"></i>
          <h5>Our Mission</h5>
          <p>We simplify attendance tracking for students and institutions through a smart, digital platform.</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="icon-box">
          <i class="fas fa-laptop-code"></i>
          <h5>Our Technology</h5>
          <p>Modern, secure and cloud-ready system built with JSP, Bootstrap, and MySQL for reliability and speed.</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="icon-box">
          <i class="fas fa-user-check"></i>
          <h5>My Contribution</h5>
          <p>This project was fully designed and developed by <strong>Sohan Sirvi</strong> — from concept to deployment.</p>
        </div>
      </div>
    </div>
  </div>
</section>

    <!-- Contact Section -->
    <section id="contact" style="background:#f8f9fa;">
      <h2>Contact Us</h2>
      <div class="container">
        <div class="row g-4">
          <div class="col-md-4">
            <div class="icon-box">
              <i class="fas fa-envelope"></i>
              <h5>Email</h5>
              <p>sirvisohan667@gmail.com</p>
            </div>
          </div>
          <div class="col-md-4">
            <div class="icon-box">
              <i class="fas fa-phone"></i>
              <h5>Phone</h5>
              <p>+91-9156188424</p>
            </div>
          </div>
          <div class="col-md-4">
            <div class="icon-box">
              <i class="fas fa-map-marker-alt"></i>
              <h5>Address</h5>
              <p>Upper Indiranagar, Bibwewadi, Pune-37</p>
            </div>
          </div>
        </div>
        <div class="mt-4">
          <a href="mailto:sirvisohan667@gmail.com" class="btn btn-danger px-4">Send Email</a>
        </div>
      </div>
    </section>

    <!-- Footer -->
    <footer>
      &copy; <%= new java.util.Date().getYear()+1900 %> Smart Attendance. All Rights Reserved.
      <br>
      <small>Designed by <b>Sohan Sirvi</b> | <a href="#home">Back to top ↑</a></small>
    </footer>

  <script>
    function toggleMenu() {
      document.querySelector(".menu").classList.toggle("active");
      document.querySelector(".buttons").classList.toggle("active");
    }
  </script>

</body>
</html>
