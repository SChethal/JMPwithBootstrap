<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Add Student | HMS</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
  body { background: linear-gradient(135deg,#1a1a2e,#16213e,#0f3460); min-height:100vh; }
  .navbar { background:rgba(255,255,255,0.1)!important; backdrop-filter:blur(10px); border-bottom:1px solid rgba(255,255,255,0.2); }
  .navbar-brand,.nav-link { color:#fff!important; font-weight:600; }
  .form-card { background:rgba(255,255,255,0.95); border-radius:20px; padding:40px; box-shadow:0 20px 60px rgba(0,0,0,0.4); }
  .page-title { color:white; font-weight:800; font-size:2rem; margin:40px 0 30px; text-align:center; }
  .form-label { font-weight:600; color:#333; }
  .form-control, .form-select { border-radius:10px; border:2px solid #e0e0e0; padding:10px 15px; transition:all 0.3s; }
  .form-control:focus { border-color:#0f3460; box-shadow:0 0 0 3px rgba(15,52,96,0.15); }
  .btn-submit { background:linear-gradient(135deg,#0f3460,#16213e); color:white; border:none;
    border-radius:25px; padding:12px 40px; font-weight:700; font-size:1rem; transition:all 0.3s; }
  .btn-submit:hover { transform:translateY(-2px); box-shadow:0 8px 25px rgba(15,52,96,0.4); color:white; }
  .invalid-feedback { font-size:0.82rem; }
  .section-icon { width:60px; height:60px; background:linear-gradient(135deg,#0f3460,#e94560);
    border-radius:15px; display:flex; align-items:center; justify-content:center; margin:0 auto 15px; }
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
  <div class="page-title"><i class="bi bi-person-plus-fill me-2"></i>Add New Student</div>

  <%-- Alert Messages --%>
  <% String error = (String) request.getAttribute("error");
     String success = (String) request.getAttribute("success"); %>
  <% if (error != null) { %>
    <div class="alert alert-danger alert-dismissible fade show rounded-3" role="alert">
      <i class="bi bi-exclamation-triangle-fill me-2"></i><%= error %>
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  <% } %>
  <% if (success != null) { %>
    <div class="alert alert-success alert-dismissible fade show rounded-3" role="alert">
      <i class="bi bi-check-circle-fill me-2"></i><%= success %>
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  <% } %>

  <div class="form-card">
    <div class="text-center mb-4">
      <div class="section-icon"><i class="bi bi-person-plus-fill text-white fs-4"></i></div>
      <h4 class="fw-700 text-dark">Student Registration</h4>
      <p class="text-muted small">Fill all fields to register a new hostel student</p>
    </div>

    <form action="AddStudentServlet" method="post" id="addForm" novalidate>

      <div class="mb-3">
        <label class="form-label"><i class="bi bi-hash me-1"></i>Student ID <span class="text-danger">*</span></label>
        <input type="number" name="studentID" id="studentID" class="form-control" placeholder="e.g. 101" min="1" required>
        <div class="invalid-feedback">Please enter a valid positive Student ID.</div>
      </div>

      <div class="mb-3">
        <label class="form-label"><i class="bi bi-person me-1"></i>Student Name <span class="text-danger">*</span></label>
        <input type="text" name="studentName" id="studentName" class="form-control" placeholder="Full Name" required pattern="[A-Za-z\s]{2,100}">
        <div class="invalid-feedback">Name must be 2-100 alphabetic characters.</div>
      </div>

      <div class="mb-3">
        <label class="form-label"><i class="bi bi-door-open me-1"></i>Room Number <span class="text-danger">*</span></label>
        <input type="text" name="roomNumber" id="roomNumber" class="form-control" placeholder="e.g. A101" required pattern="[A-Za-z0-9]{2,10}">
        <div class="invalid-feedback">Room number must be 2-10 alphanumeric characters.</div>
      </div>

      <div class="mb-3">
        <label class="form-label"><i class="bi bi-calendar3 me-1"></i>Admission Date <span class="text-danger">*</span></label>
        <input type="date" name="admissionDate" id="admissionDate" class="form-control" required>
        <div class="invalid-feedback">Please select a valid admission date.</div>
      </div>

      <div class="row">
        <div class="col-md-6 mb-3">
          <label class="form-label"><i class="bi bi-cash-stack me-1"></i>Fees Paid (₹) <span class="text-danger">*</span></label>
          <input type="number" name="feesPaid" id="feesPaid" class="form-control" placeholder="0.00" min="0" step="0.01" required>
          <div class="invalid-feedback">Enter a valid non-negative amount.</div>
        </div>
        <div class="col-md-6 mb-3">
          <label class="form-label"><i class="bi bi-exclamation-circle me-1"></i>Pending Fees (₹) <span class="text-danger">*</span></label>
          <input type="number" name="pendingFees" id="pendingFees" class="form-control" placeholder="0.00" min="0" step="0.01" required>
          <div class="invalid-feedback">Enter a valid non-negative amount.</div>
        </div>
      </div>

      <div class="d-flex gap-3 mt-3">
        <button type="submit" class="btn btn-submit flex-grow-1">
          <i class="bi bi-plus-circle me-2"></i>Add Student
        </button>
        <button type="reset" class="btn btn-outline-secondary flex-grow-1" style="border-radius:25px;">
          <i class="bi bi-arrow-clockwise me-2"></i>Reset
        </button>
      </div>
    </form>
  </div>

  <div class="text-center mt-3 mb-4">
    <a href="index.jsp" class="text-white text-decoration-none opacity-75">
      <i class="bi bi-arrow-left me-1"></i>Back to Home
    </a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
// Client-side validation
document.getElementById('addForm').addEventListener('submit', function(e) {
  let valid = true;

  const id = document.getElementById('studentID');
  if (!id.value || parseInt(id.value) <= 0) {
    id.classList.add('is-invalid'); valid = false;
  } else { id.classList.remove('is-invalid'); id.classList.add('is-valid'); }

  const name = document.getElementById('studentName');
  if (!name.value.trim() || !/^[A-Za-z\s]{2,100}$/.test(name.value.trim())) {
    name.classList.add('is-invalid'); valid = false;
  } else { name.classList.remove('is-invalid'); name.classList.add('is-valid'); }

  const room = document.getElementById('roomNumber');
  if (!room.value.trim() || !/^[A-Za-z0-9]{2,10}$/.test(room.value.trim())) {
    room.classList.add('is-invalid'); valid = false;
  } else { room.classList.remove('is-invalid'); room.classList.add('is-valid'); }

  const date = document.getElementById('admissionDate');
  if (!date.value) {
    date.classList.add('is-invalid'); valid = false;
  } else { date.classList.remove('is-invalid'); date.classList.add('is-valid'); }

  const paid = document.getElementById('feesPaid');
  if (paid.value === '' || parseFloat(paid.value) < 0) {
    paid.classList.add('is-invalid'); valid = false;
  } else { paid.classList.remove('is-invalid'); paid.classList.add('is-valid'); }

  const pending = document.getElementById('pendingFees');
  if (pending.value === '' || parseFloat(pending.value) < 0) {
    pending.classList.add('is-invalid'); valid = false;
  } else { pending.classList.remove('is-invalid'); pending.classList.add('is-valid'); }

  if (!valid) e.preventDefault();
});
</script>
</body>
</html>