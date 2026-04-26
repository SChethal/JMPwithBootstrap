<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Student, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Report Result | HMS</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
  body { background:linear-gradient(135deg,#1a1a2e,#16213e,#0f3460); min-height:100vh; }
  .navbar { background:rgba(255,255,255,0.1)!important; backdrop-filter:blur(10px); border-bottom:1px solid rgba(255,255,255,0.2); }
  .navbar-brand,.nav-link { color:#fff!important; font-weight:600; }
  .page-title { color:white; font-weight:800; font-size:2rem; margin:40px 0 20px; text-align:center; }
  .result-card { background:rgba(255,255,255,0.95); border-radius:20px; padding:30px; box-shadow:0 20px 60px rgba(0,0,0,0.4); }
  .table thead th { background:linear-gradient(135deg,#0f3460,#16213e); color:white; border:none; padding:14px 12px; font-weight:600; }
  .table tbody tr:hover { background:#f0f4ff; }
  .badge-room { background:#0f3460; color:white; border-radius:8px; padding:4px 10px; font-size:0.82rem; }
  .badge-pending { background:#dc3545; color:white; border-radius:8px; padding:4px 10px; }
  .badge-paid { background:#198754; color:white; border-radius:8px; padding:4px 10px; }
  .summary-box { background:linear-gradient(135deg,#0f3460,#16213e); color:white; border-radius:12px; padding:15px 25px; margin-bottom:20px; }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg">
  <div class="container">
    <a class="navbar-brand" href="index.jsp"><i class="bi bi-building me-2"></i>HMS</a>
    <div class="ms-auto d-flex gap-3">
      <a class="nav-link" href="report_form.jsp"><i class="bi bi-graph-up me-1"></i>New Report</a>
      <a class="nav-link" href="index.jsp"><i class="bi bi-house me-1"></i>Home</a>
    </div>
  </div>
</nav>

<div class="container-fluid px-4">
  <div class="page-title"><i class="bi bi-file-earmark-bar-graph me-2"></i>Report Results</div>

  <%
    String reportTitle = (String) request.getAttribute("reportTitle");
    String error = (String) request.getAttribute("error");
    List<Student> results = (List<Student>) request.getAttribute("results");
  %>

  <% if (error != null) { %>
    <div class="alert alert-danger rounded-3 mx-auto" style="max-width:900px;"><i class="bi bi-exclamation-triangle-fill me-2"></i><%= error %></div>
  <% } %>

  <% if (results != null) { %>
  <div class="result-card">
    <div class="summary-box d-flex justify-content-between align-items-center">
      <div>
        <h5 class="mb-0 fw-700"><i class="bi bi-file-earmark-text me-2"></i><%= reportTitle %></h5>
        <small class="opacity-75">Generated on <%= new java.util.Date() %></small>
      </div>
      <span class="badge bg-light text-dark fs-6 rounded-pill px-4"><%= results.size() %> records</span>
    </div>

    <% if (results.isEmpty()) { %>
      <div class="text-center py-5 text-muted">
        <i class="bi bi-inbox fs-1"></i><br>
        <p class="mt-2">No records found for this report criteria.</p>
      </div>
    <% } else { %>
    <div class="table-responsive">
      <table class="table table-hover align-middle mb-0">
        <thead>
          <tr>
            <th>ID</th><th>Student Name</th><th>Room</th>
            <th>Admission Date</th><th>Fees Paid (₹)</th><th>Pending Fees (₹)</th>
            <% String rType = (String) request.getAttribute("reportType");
               if ("pending".equals(rType)) { %><th>Status</th><% } %>
          </tr>
        </thead>
        <tbody>
          <%
            double totalPending = 0;
            for (Student s : results) {
              totalPending += s.getPendingFees();
          %>
          <tr>
            <td class="fw-600">#<%= s.getStudentID() %></td>
            <td><i class="bi bi-person-circle me-1 text-primary"></i><%= s.getStudentName() %></td>
            <td><span class="badge-room"><%= s.getRoomNumber() %></span></td>
            <td><%= s.getAdmissionDate() %></td>
            <td><span class="badge-paid">₹<%= String.format("%.2f", s.getFeesPaid()) %></span></td>
            <td><span class="<%= s.getPendingFees() > 0 ? "badge-pending" : "badge-paid" %>">₹<%= String.format("%.2f", s.getPendingFees()) %></span></td>
            <% if ("pending".equals(rType)) { %>
            <td>
              <% if (s.getPendingFees() > 10000) { %>
                <span class="badge bg-danger">High Due</span>
              <% } else { %>
                <span class="badge bg-warning text-dark">Low Due</span>
              <% } %>
            </td>
            <% } %>
          </tr>
          <% } %>
        </tbody>
        <% if ("pending".equals(rType)) { %>
        <tfoot>
          <tr class="table-dark">
            <td colspan="5" class="text-end fw-700">Total Pending Amount:</td>
            <td colspan="2" class="fw-700 text-warning fs-6">₹<%= String.format("%.2f", totalPending) %></td>
          </tr>
        </tfoot>
        <% } %>
      </table>
    </div>
    <% } %>
  </div>
  <% } %>

  <div class="text-center mt-4 mb-4 d-flex justify-content-center gap-3">
    <a href="report_form.jsp" class="btn btn-outline-light" style="border-radius:25px;padding:10px 30px;">
      <i class="bi bi-arrow-repeat me-1"></i>New Report
    </a>
    <a href="index.jsp" class="btn btn-outline-light" style="border-radius:25px;padding:10px 30px;">
      <i class="bi bi-house me-1"></i>Home
    </a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>