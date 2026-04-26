<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Hostel Management System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
  body { background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%); min-height: 100vh; }
  .navbar { background: rgba(255,255,255,0.1) !important; backdrop-filter: blur(10px); border-bottom: 1px solid rgba(255,255,255,0.2); }
  .navbar-brand { font-weight: 700; font-size: 1.4rem; color: #fff !important; }
  .hero { padding: 80px 0 50px; text-align: center; color: white; }
  .hero h1 { font-size: 3rem; font-weight: 800; text-shadow: 0 2px 10px rgba(0,0,0,0.3); }
  .hero p { font-size: 1.2rem; opacity: 0.85; }
  .card-module { background: rgba(255,255,255,0.08); border: 1px solid rgba(255,255,255,0.15);
    backdrop-filter: blur(10px); border-radius: 16px; color: white; transition: all 0.3s; cursor: pointer; }
  .card-module:hover { background: rgba(255,255,255,0.18); transform: translateY(-6px);
    box-shadow: 0 20px 40px rgba(0,0,0,0.4); }
  .card-module .icon { font-size: 3rem; margin-bottom: 15px; }
  .card-module h5 { font-weight: 700; font-size: 1.1rem; }
  .card-module p { font-size: 0.85rem; opacity: 0.75; }
  .btn-module { border-radius: 25px; font-weight: 600; padding: 8px 24px; }
  .stat-bar { background: rgba(255,255,255,0.06); border-radius: 12px; padding: 20px; color: white; margin-top: 40px; }
  footer { color: rgba(255,255,255,0.5); text-align: center; padding: 20px; font-size: 0.85rem; }
</style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand" href="index.jsp">
      <i class="bi bi-building me-2"></i>Hostel Management System
    </a>
    <div class="ms-auto">
      <span class="text-white opacity-75"><i class="bi bi-calendar3 me-1"></i>AIET Hostel Admin Portal</span>
    </div>
  </div>
</nav>

<!-- HERO -->
<div class="hero">
  <div class="container">
    <h1><i class="bi bi-house-door-fill me-2"></i>Welcome to ALVA'S</h1>
    <p>Efficiently manage student admissions, room allocations, and fee records</p>
  </div>
</div>

<!-- MODULE CARDS -->
<div class="container pb-5">
  <div class="row g-4 justify-content-center">

    <div class="col-md-4 col-sm-6">
      <div class="card-module p-4 text-center h-100 d-flex flex-column">
        <div class="icon text-success"><i class="bi bi-person-plus-fill"></i></div>
        <h5>Add Student</h5>
        <p class="flex-grow-1">Register a new student with room allocation and fee details</p>
        <a href="studentadd.jsp" class="btn btn-success btn-module mt-2">
          <i class="bi bi-plus-circle me-1"></i>Add New
        </a>
      </div>
    </div>

    <div class="col-md-4 col-sm-6">
      <div class="card-module p-4 text-center h-100 d-flex flex-column">
        <div class="icon text-warning"><i class="bi bi-pencil-square"></i></div>
        <h5>Update Student</h5>
        <p class="flex-grow-1">Modify existing student records including room or fee details</p>
        <a href="studentupdate.jsp" class="btn btn-warning btn-module mt-2 text-dark">
          <i class="bi bi-arrow-repeat me-1"></i>Update
        </a>
      </div>
    </div>

    <div class="col-md-4 col-sm-6">
      <div class="card-module p-4 text-center h-100 d-flex flex-column">
        <div class="icon text-danger"><i class="bi bi-person-dash-fill"></i></div>
        <h5>Delete Student</h5>
        <p class="flex-grow-1">Remove a student record permanently from the system</p>
        <a href="studentdelete.jsp" class="btn btn-danger btn-module mt-2">
          <i class="bi bi-trash3 me-1"></i>Delete
        </a>
      </div>
    </div>

    <div class="col-md-4 col-sm-6">
      <div class="card-module p-4 text-center h-100 d-flex flex-column">
        <div class="icon text-info"><i class="bi bi-table"></i></div>
        <h5>View Students</h5>
        <p class="flex-grow-1">Display all students or search by Student ID</p>
        <a href="DisplayStudentsServlet" class="btn btn-info btn-module mt-2 text-dark">
          <i class="bi bi-eye me-1"></i>View All
        </a>
      </div>
    </div>

    <div class="col-md-4 col-sm-6">
      <div class="card-module p-4 text-center h-100 d-flex flex-column">
        <div class="icon text-primary"><i class="bi bi-file-earmark-bar-graph-fill"></i></div>
        <h5>Reports</h5>
        <p class="flex-grow-1">Generate pending fee reports, room-wise and date-wise reports</p>
        <a href="report_form.jsp" class="btn btn-primary btn-module mt-2">
          <i class="bi bi-graph-up me-1"></i>Reports
        </a>
      </div>
    </div>

  </div>

  <!-- STATS BAR -->
  <div class="stat-bar text-center mt-4">
    <div class="row">
      <div class="col"><i class="bi bi-mortarboard-fill text-success me-2"></i><strong>MVC Architecture</strong></div>
      <div class="col"><i class="bi bi-shield-lock-fill text-info me-2"></i><strong>Prepared Statements</strong></div>
      <div class="col"><i class="bi bi-check-circle-fill text-warning me-2"></i><strong>Input Validation</strong></div>
      <div class="col"><i class="bi bi-database-fill text-danger me-2"></i><strong>MySQL + JDBC</strong></div>
    </div>
  </div>
</div>

<footer>© 2025 Hostel Management System | Alva's Institute of Engineering & Technology</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>