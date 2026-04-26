<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Student" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Delete Student | HMS</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
  body { background:linear-gradient(135deg,#1a1a2e,#16213e,#0f3460); min-height:100vh; }
  .navbar { background:rgba(255,255,255,0.1)!important; backdrop-filter:blur(10px); border-bottom:1px solid rgba(255,255,255,0.2); }
  .navbar-brand,.nav-link { color:#fff!important; font-weight:600; }
  .form-card { background:rgba(255,255,255,0.95); border-radius:20px; padding:35px; box-shadow:0 20px 60px rgba(0,0,0,0.4); }
  .page-title { color:white; font-weight:800; font-size:2rem; margin:40px 0 30px; text-align:center; }
  .form-label { font-weight:600; color:#333; }
  .form-control { border-radius:10px; border:2px solid #e0e0e0; padding:10px 15px; }
  .btn-search { background:linear-gradient(135deg,#0f3460,#16213e); color:white; border:none; border-radius:25px; padding:10px 30px; font-weight:600; }
  .btn-delete { background:linear-gradient(135deg,#dc3545,#a71d2a); color:white; border:none; border-radius:25px; padding:12px 40px; font-weight:700; }
  .btn-delete:hover { transform:translateY(-2px); box-shadow:0 8px 25px rgba(220,53,69,0.4); color:white; }
  .search-box { background:rgba(255,255,255,0.08); border:1px solid rgba(255,255,255,0.2); border-radius:15px; padding:25px; margin-bottom:20px; }
  .student-info td { padding:8px 12px; }
  .student-info tr:nth-child(even) { background:#f8f9fa; }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand" href="index.jsp"><i class="bi bi-building me-2"></i>HMS</a>
    <div class="ms-auto d-flex gap-3">
      <a class="nav-link" href="index.jsp"><i class="bi bi-house me-1"></i>Home</a>
      <a class="nav-link" href="DisplayStudentsServlet"><i class="bi bi-table me-1"></i>View All</a>
    </div>
  </div>
</nav>

<div class="container" style="max-width:600px;">
  <div class="page-title"><i class="bi bi-person-dash-fill me-2"></i>Delete Student</div>

  <%
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
    Student student = (Student) request.getAttribute("student");
  %>

  <% if (error != null) { %>
    <div class="alert alert-danger rounded-3"><i class="bi bi-exclamation-triangle-fill me-2"></i><%= error %></div>
  <% } %>
  <% if (success != null) { %>
    <div class="alert alert-success rounded-3"><i class="bi bi-check-circle-fill me-2"></i><%= success %></div>
  <% } %>

  <!-- SEARCH -->
  <div class="search-box">
    <form action="DeleteStudentServlet" method="get" class="d-flex gap-3 align-items-end">
      <div class="flex-grow-1">
        <label class="form-label text-white fw-600"><i class="bi bi-search me-1"></i>Search Student by ID</label>
        <input type="number" name="studentID" class="form-control" placeholder="Enter Student ID" min="1" required>
      </div>
      <button type="submit" class="btn btn-search"><i class="bi bi-search me-1"></i>Find</button>
    </form>
  </div>

  <!-- CONFIRM DELETE -->
  <% if (student != null) { %>
  <div class="form-card">
    <div class="text-center mb-3">
      <div style="width:70px;height:70px;background:linear-gradient(135deg,#dc3545,#a71d2a);border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 15px;">
        <i class="bi bi-trash3-fill text-white fs-3"></i>
      </div>
      <h5 class="fw-700 text-danger">Confirm Deletion</h5>
      <p class="text-muted small">This action cannot be undone.</p>
    </div>

    <table class="table student-info rounded-3 overflow-hidden">
      <tr><td class="fw-600 text-muted">Student ID</td><td class="fw-700"><%= student.getStudentID() %></td></tr>
      <tr><td class="fw-600 text-muted">Name</td><td><%= student.getStudentName() %></td></tr>
      <tr><td class="fw-600 text-muted">Room No.</td><td><span class="badge bg-primary"><%= student.getRoomNumber() %></span></td></tr>
      <tr><td class="fw-600 text-muted">Admission Date</td><td><%= student.getAdmissionDate() %></td></tr>
      <tr><td class="fw-600 text-muted">Fees Paid</td><td class="text-success fw-600">₹<%= student.getFeesPaid() %></td></tr>
      <tr><td class="fw-600 text-muted">Pending Fees</td><td class="text-danger fw-600">₹<%= student.getPendingFees() %></td></tr>
    </table>

    <form action="DeleteStudentServlet" method="post" onsubmit="return confirm('Are you sure you want to permanently delete this student record?');">
      <input type="hidden" name="studentID" value="<%= student.getStudentID() %>">
      <div class="d-flex gap-3 mt-3">
        <button type="submit" class="btn btn-delete flex-grow-1">
          <i class="bi bi-trash3 me-2"></i>Confirm Delete
        </button>
        <a href="index.jsp" class="btn btn-outline-secondary flex-grow-1" style="border-radius:25px;">
          <i class="bi bi-x-circle me-2"></i>Cancel
        </a>
      </div>
    </form>
  </div>
  <% } %>

  <div class="text-center mt-3 mb-4">
    <a href="index.jsp" class="text-white text-decoration-none opacity-75"><i class="bi bi-arrow-left me-1"></i>Back to Home</a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>