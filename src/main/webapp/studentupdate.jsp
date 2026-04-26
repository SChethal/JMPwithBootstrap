<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Student" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Update Student | HMS</title>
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
  .form-control:focus { border-color:#e6a817; box-shadow:0 0 0 3px rgba(230,168,23,0.2); }
  .btn-search { background:linear-gradient(135deg,#0f3460,#16213e); color:white; border:none; border-radius:25px; padding:10px 30px; font-weight:600; }
  .btn-update { background:linear-gradient(135deg,#e6a817,#c8860a); color:white; border:none; border-radius:25px; padding:12px 40px; font-weight:700; }
  .btn-update:hover { transform:translateY(-2px); box-shadow:0 8px 25px rgba(230,168,23,0.4); color:white; }
  .search-box { background:rgba(255,255,255,0.08); border:1px solid rgba(255,255,255,0.2); border-radius:15px; padding:25px; margin-bottom:20px; }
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

<div class="container" style="max-width:650px;">
  <div class="page-title"><i class="bi bi-pencil-square me-2"></i>Update Student</div>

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

  <!-- SEARCH BOX -->
  <div class="search-box">
    <form action="UpdateStudentServlet" method="get" class="d-flex gap-3 align-items-end">
      <div class="flex-grow-1">
        <label class="form-label text-white fw-600"><i class="bi bi-search me-1"></i>Search by Student ID</label>
        <input type="number" name="studentID" class="form-control" placeholder="Enter Student ID to load record" min="1" required>
      </div>
      <button type="submit" class="btn btn-search"><i class="bi bi-search me-1"></i>Load</button>
    </form>
  </div>

  <!-- UPDATE FORM -->
  <% if (student != null) { %>
  <div class="form-card">
    <h5 class="fw-700 mb-4 text-center text-dark"><i class="bi bi-pencil-fill me-2 text-warning"></i>Edit Record</h5>
    <form action="UpdateStudentServlet" method="post" id="updateForm" novalidate>

      <div class="mb-3">
        <label class="form-label">Student ID</label>
        <input type="number" name="studentID" class="form-control bg-light" value="<%= student.getStudentID() %>" readonly>
      </div>

      <div class="mb-3">
        <label class="form-label"><i class="bi bi-person me-1"></i>Student Name <span class="text-danger">*</span></label>
        <input type="text" name="studentName" id="studentName" class="form-control"
               value="<%= student.getStudentName() %>" required pattern="[A-Za-z\s]{2,100}">
        <div class="invalid-feedback">Name must be 2-100 alphabetic characters.</div>
      </div>

      <div class="mb-3">
        <label class="form-label"><i class="bi bi-door-open me-1"></i>Room Number <span class="text-danger">*</span></label>
        <input type="text" name="roomNumber" id="roomNumber" class="form-control"
               value="<%= student.getRoomNumber() %>" required pattern="[A-Za-z0-9]{2,10}">
        <div class="invalid-feedback">Room must be 2-10 alphanumeric characters.</div>
      </div>

      <div class="mb-3">
        <label class="form-label"><i class="bi bi-calendar3 me-1"></i>Admission Date <span class="text-danger">*</span></label>
        <input type="date" name="admissionDate" id="admissionDate" class="form-control"
               value="<%= student.getAdmissionDate() %>" required>
        <div class="invalid-feedback">Please select a valid date.</div>
      </div>

      <div class="row">
        <div class="col-md-6 mb-3">
          <label class="form-label"><i class="bi bi-cash-stack me-1"></i>Fees Paid (₹) <span class="text-danger">*</span></label>
          <input type="number" name="feesPaid" id="feesPaid" class="form-control"
                 value="<%= student.getFeesPaid() %>" min="0" step="0.01" required>
          <div class="invalid-feedback">Enter a valid amount.</div>
        </div>
        <div class="col-md-6 mb-3">
          <label class="form-label"><i class="bi bi-exclamation-circle me-1"></i>Pending Fees (₹) <span class="text-danger">*</span></label>
          <input type="number" name="pendingFees" id="pendingFees" class="form-control"
                 value="<%= student.getPendingFees() %>" min="0" step="0.01" required>
          <div class="invalid-feedback">Enter a valid amount.</div>
        </div>
      </div>

      <button type="submit" class="btn btn-update w-100">
        <i class="bi bi-save me-2"></i>Update Student Record
      </button>
    </form>
  </div>
  <% } %>

  <div class="text-center mt-3 mb-4">
    <a href="index.jsp" class="text-white text-decoration-none opacity-75"><i class="bi bi-arrow-left me-1"></i>Back to Home</a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
const uf = document.getElementById('updateForm');
if (uf) {
  uf.addEventListener('submit', function(e) {
    let valid = true;
    ['studentName','roomNumber','admissionDate','feesPaid','pendingFees'].forEach(id => {
      const el = document.getElementById(id);
      if (!el) return;
      if (!el.value.trim() || (el.type === 'number' && parseFloat(el.value) < 0)) {
        el.classList.add('is-invalid'); valid = false;
      } else { el.classList.remove('is-invalid'); el.classList.add('is-valid'); }
    });
    if (!valid) e.preventDefault();
  });
}
</script>
</body>
</html>