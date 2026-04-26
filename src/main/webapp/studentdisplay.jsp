<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Student, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>View Students | HMS</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
  body { background:linear-gradient(135deg,#1a1a2e,#16213e,#0f3460); min-height:100vh; }
  .navbar { background:rgba(255,255,255,0.1)!important; backdrop-filter:blur(10px); border-bottom:1px solid rgba(255,255,255,0.2); }
  .navbar-brand,.nav-link { color:#fff!important; font-weight:600; }
  .page-title { color:white; font-weight:800; font-size:2rem; margin:40px 0 20px; text-align:center; }
  .table-card { background:rgba(255,255,255,0.95); border-radius:20px; padding:30px; box-shadow:0 20px 60px rgba(0,0,0,0.4); }
  .table thead th { background:linear-gradient(135deg,#0f3460,#16213e); color:white; border:none; font-weight:600; padding:14px 12px; }
  .table tbody tr:hover { background:#f0f4ff; transition:0.2s; }
  .badge-room { background:#0f3460; color:white; border-radius:8px; padding:4px 10px; font-size:0.82rem; }
  .badge-pending { background:#dc3545; color:white; border-radius:8px; padding:4px 10px; font-size:0.82rem; }
  .badge-paid { background:#198754; color:white; border-radius:8px; padding:4px 10px; font-size:0.82rem; }
  .search-bar { background:rgba(255,255,255,0.08); border:1px solid rgba(255,255,255,0.2); border-radius:15px; padding:20px; margin-bottom:20px; }
  .btn-search { background:linear-gradient(135deg,#0f3460,#16213e); color:white; border:none; border-radius:25px; padding:10px 25px; font-weight:600; }
  .action-btn { border-radius:20px; padding:4px 14px; font-size:0.8rem; font-weight:600; }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand" href="index.jsp"><i class="bi bi-building me-2"></i>HMS</a>
    <div class="ms-auto d-flex gap-3">
      <a class="nav-link" href="index.jsp"><i class="bi bi-house me-1"></i>Home</a>
      <a class="nav-link" href="studentadd.jsp"><i class="bi bi-person-plus me-1"></i>Add Student</a>
    </div>
  </div>
</nav>

<div class="container-fluid px-4">
  <div class="page-title"><i class="bi bi-table me-2"></i>Student Records</div>

  <% String error = (String) request.getAttribute("error"); %>
  <% if (error != null) { %>
    <div class="alert alert-danger rounded-3 mx-auto" style="max-width:900px;"><i class="bi bi-exclamation-triangle-fill me-2"></i><%= error %></div>
  <% } %>

  <!-- SEARCH BAR -->
  <div class="search-bar mx-auto mb-3" style="max-width:700px;">
    <form action="DisplayStudentsServlet" method="get" class="d-flex gap-3 align-items-end">
      <div class="flex-grow-1">
        <label class="form-label text-white fw-600 mb-1"><i class="bi bi-search me-1"></i>Search by Student ID</label>
        <input type="number" name="studentID" class="form-control" placeholder="Enter Student ID (leave empty for all)" min="1">
      </div>
      <button type="submit" class="btn btn-search"><i class="bi bi-search me-1"></i>Search</button>
      <a href="DisplayStudentsServlet" class="btn btn-outline-light" style="border-radius:25px;padding:10px 20px;">
        <i class="bi bi-arrow-clockwise me-1"></i>All
      </a>
    </form>
  </div>

  <%
    Student singleStudent = (Student) request.getAttribute("singleStudent");
    List<Student> students = (List<Student>) request.getAttribute("students");
  %>

  <!-- SINGLE STUDENT DISPLAY -->
  <% if (singleStudent != null) { %>
  <div class="table-card mx-auto" style="max-width:700px;">
    <h5 class="fw-700 mb-4"><i class="bi bi-person-badge me-2 text-primary"></i>Student Detail</h5>
    <table class="table table-bordered">
      <tr><th>Student ID</th><td><%= singleStudent.getStudentID() %></td></tr>
      <tr><th>Name</th><td><%= singleStudent.getStudentName() %></td></tr>
      <tr><th>Room No.</th><td><span class="badge-room"><%= singleStudent.getRoomNumber() %></span></td></tr>
      <tr><th>Admission Date</th><td><%= singleStudent.getAdmissionDate() %></td></tr>
      <tr><th>Fees Paid</th><td><span class="badge-paid">₹<%= singleStudent.getFeesPaid() %></span></td></tr>
      <tr><th>Pending Fees</th><td><span class="<%= singleStudent.getPendingFees() > 0 ? "badge-pending" : "badge-paid" %>">₹<%= singleStudent.getPendingFees() %></span></td></tr>
    </table>
    <div class="d-flex gap-2 mt-3">
      <a href="UpdateStudentServlet?studentID=<%= singleStudent.getStudentID() %>" class="btn btn-warning action-btn"><i class="bi bi-pencil me-1"></i>Edit</a>
      <a href="DeleteStudentServlet?studentID=<%= singleStudent.getStudentID() %>" class="btn btn-danger action-btn"><i class="bi bi-trash3 me-1"></i>Delete</a>
    </div>
  </div>

  <!-- ALL STUDENTS TABLE -->
  <% } else if (students != null) { %>
  <div class="table-card">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h5 class="fw-700 mb-0"><i class="bi bi-people-fill me-2 text-primary"></i>All Students</h5>
      <span class="badge bg-primary rounded-pill"><%= students.size() %> records</span>
    </div>
    <% if (students.isEmpty()) { %>
      <div class="text-center py-5 text-muted">
        <i class="bi bi-inbox fs-1"></i><br>No students found in the database.
      </div>
    <% } else { %>
    <div class="table-responsive">
      <table class="table table-hover align-middle mb-0">
        <thead>
          <tr>
            <th>ID</th><th>Name</th><th>Room</th>
            <th>Admission Date</th><th>Fees Paid (₹)</th>
            <th>Pending (₹)</th><th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <% for (Student s : students) { %>
          <tr>
            <td class="fw-600">#<%= s.getStudentID() %></td>
            <td><i class="bi bi-person-circle me-1 text-primary"></i><%= s.getStudentName() %></td>
            <td><span class="badge-room"><%= s.getRoomNumber() %></span></td>
            <td><%= s.getAdmissionDate() %></td>
            <td><span class="badge-paid">₹<%= s.getFeesPaid() %></span></td>
            <td><span class="<%= s.getPendingFees() > 0 ? "badge-pending" : "badge-paid" %>">₹<%= s.getPendingFees() %></span></td>
            <td>
              <a href="UpdateStudentServlet?studentID=<%= s.getStudentID() %>" class="btn btn-warning action-btn me-1"><i class="bi bi-pencil"></i></a>
              <a href="DeleteStudentServlet?studentID=<%= s.getStudentID() %>" class="btn btn-danger action-btn"><i class="bi bi-trash3"></i></a>
            </td>
          </tr>
          <% } %>
        </tbody>
      </table>
    </div>
    <% } %>
  </div>
  <% } %>

  <div class="text-center mt-4 mb-4">
    <a href="index.jsp" class="text-white text-decoration-none opacity-75"><i class="bi bi-arrow-left me-1"></i>Back to Home</a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>