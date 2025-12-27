<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Add Employee</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">

  <style>
    body {
      font-family: 'Inter', sans-serif;
      background: linear-gradient(to right, #e0f2fe, #f0fdf4);
      min-height: 100vh;
    }
  </style>
</head>
<body>

  <!-- Add Employee Form Section -->
  <section class="py-5">
    <div class="container">
      <div class="row justify-content-center">
        <div class="col-lg-8">
          <div class="card border-0 shadow-lg rounded-4">
            <div class="card-header bg-primary text-white text-center rounded-top-4">
              <h3 class="mb-0"><i class="bi bi-person-plus-fill me-2"></i>Add New Employee</h3>
            </div>
            <div class="card-body p-5 bg-light rounded-bottom-4">
              <form action="/addemp" method="post">
                <div class="mb-3">
                  <label for="empid" class="form-label text-primary fw-semibold">Employee ID</label>
                  <input type="number" class="form-control border-primary" id="empid" name="empid" placeholder="Enter Employee id " autocomplte="off" required>
                </div>
                <div class="mb-3">
                  <label for="ename" class="form-label text-primary fw-semibold">Employee Name</label>
                  <input type="text" class="form-control border-primary" id="ename" name="ename" placeholder="Enter name of an employee" autocomplete="off"  required>
                </div>
                <div class="mb-3">
                  <label for="position" class="form-label text-primary fw-semibold">Position</label>
                  <input type="text" class="form-control border-primary" id="position" name="position" placeholder="Enter position of employee" autocomplete="off" required>
                </div>
                <div class="mb-3">
                  <label for="department" class="form-label text-primary fw-semibold">Department</label>
                  <input type="text" class="form-control border-primary" id="department" name="department" placeholder="Enter department" autocomplete="off" required>
                </div>
                <div class="mb-3">
                  <label for="cmpnm" class="form-label text-primary fw-semibold">Company Name</label>
                  <input type="text" class="form-control border-primary" id="cmpnm" name="cmpnm" placeholder="Enter Company" autocomplete="off" required>
                </div>
                <div class="mb-4">
                  <label for="salary" class="form-label text-primary fw-semibold">Salary (in ₹)</label>
                  <input type="number" step="0.01" class="form-control border-primary" id="salary" name="salary" placeholder="Enter salary" autocomplete="off" required>
                </div>
                <div class="text-center">
                  <button type="submit" class="btn btn-outline-primary px-5 py-2 rounded-pill shadow-sm fw-semibold">
                    <i class="bi bi-send-fill me-1"></i>Submit Employee
                  </button>
                </div>
                <div>
      <a href="/" class="btn btn-outline-primary">← Back to Home</a>
    </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
