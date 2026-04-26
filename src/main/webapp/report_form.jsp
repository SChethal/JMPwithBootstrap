<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Reports | HMS</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
<style>
  body { background:linear-gradient(135deg,#1a1a2e,#16213e,#0f3460); min-height:100vh; }
  .navbar { background:rgba(255,255,255,0.1)!important; backdrop-filter:blur(10px); border-bottom:1px solid rgba(255,255,255,0.2); }
  .navbar-brand,.nav-link { color:#fff!important; font-weight:600; }
  .page-title { color:white; font-weight:800; font-size:2rem; margin:40px 0 30px; text-align:center; }
  .report-card { background:rgba(255,255,255,0.92); border-radius:20px; padding:30px; cursor:pointer;
    transition:all 0.3s; border:3px solid transparent; box-shadow:0 10px 30px rgba(0,0,0,0.3); }
  .report-card:hover { transform:translateY(-5px); box-shadow:0 20px 50px rgba(0,0,0,0.4); }
  .report-card.selected { border-color:#0f3460; background:rgba(255,255,255,1); }
  .report-icon { font-size:2.5rem; margin-bottom:10px; }
  .extra-fields { display:none; }
  .extra-fields.show { display:block; }
  .form-control { border-radius:10px; border:2px solid #e0e0e0; padding:10px 15px; }
  .btn-generate { background:linear-gradient(135deg,#0f3460,#e94560); color:white; border:none;
    border-radius:25px; padding:14px 50px; font-weight:700; font-size:1.1rem; }
  .btn-generate:hover { transform:translateY(-2px); box-shadow:0 8px 25px rgba(15,52,96,0.4); color:white; }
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

<div class="container" style="max-width:800px;">
  <div class="page-title"><i class="bi bi-file-earmark-bar-graph-fill me-2"></i>Generate Reports</div>

  <form action="ReportServlet" method="post" id="reportForm">
    <input type="hidden" name="reportType" id="reportType" value="">

    <!-- Report Type Selection -->
    <div class="row g-4 mb-4">
      <div class="col-md-4">
        <div class="report-card text-center" onclick="selectReport('pending', this)">
          <div class="report-icon text-danger"><i class="bi bi-exclamation-circle-fill"></i></div>
          <h6 class="fw-700">Pending Fees</h6>
          <p class="text-muted small mb-0">All students with outstanding fee dues</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="report-card text-center" onclick="selectReport('room', this)">
          <div class="report-icon text-primary"><i class="bi bi-door-open-fill"></i></div>
          <h6 class="fw-700">By Room</h6>
          <p class="text-muted small mb-0">Students allocated to a specific room</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="report-card text-center" onclick="selectReport('date', this)">
          <div class="report-icon text-success"><i class="bi bi-calendar-range-fill"></i></div>
          <h6 class="fw-700">Date Range</h6>
          <p class="text-muted small mb-0">Students admitted in a specific period</p>
        </div>
      </div>
    </div>

    <!-- Extra Fields -->
    <div class="p-4 bg-white rounded-4 shadow" id="extraFields" style="display:none;">

      <div class="extra-fields" id="roomFields">
        <label class="form-label fw-600"><i class="bi bi-door-open me-1"></i>Room Number</label>
        <input type="text" name="roomNumber" class="form-control" placeholder="e.g. A101">
      </div>

      <div class="extra-fields" id="dateFields">
        <div class="row">
          <div class="col-md-6 mb-3">
            <label class="form-label fw-600"><i class="bi bi-calendar me-1"></i>From Date</label>
            <input type="date" name="fromDate" class="form-control">
          </div>
          <div class="col-md-6 mb-3">
            <label class="form-label fw-600"><i class="bi bi-calendar-check me-1"></i>To Date</label>
            <input type="date" name="toDate" class="form-control">
          </div>
        </div>
      </div>
    </div>

    <div class="text-center mt-4" id="generateBtn" style="display:none;">
      <button type="submit" class="btn btn-generate">
        <i class="bi bi-graph-up me-2"></i>Generate Report
      </button>
    </div>
  </form>

  <div class="text-center mt-4 mb-4">
    <a href="index.jsp" class="text-white text-decoration-none opacity-75"><i class="bi bi-arrow-left me-1"></i>Back to Home</a>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
function selectReport(type, el) {
  document.querySelectorAll('.report-card').forEach(c => c.classList.remove('selected'));
  el.classList.add('selected');
  document.getElementById('reportType').value = type;
  document.getElementById('extraFields').style.display = 'none';
  document.getElementById('roomFields').classList.remove('show');
  document.getElementById('dateFields').classList.remove('show');

  if (type === 'room') {
    document.getElementById('extraFields').style.display = 'block';
    document.getElementById('roomFields').classList.add('show');
  } else if (type === 'date') {
    document.getElementById('extraFields').style.display = 'block';
    document.getElementById('dateFields').classList.add('show');
  }
  document.getElementById('generateBtn').style.display = 'block';
}
</script>
</body>
</html>