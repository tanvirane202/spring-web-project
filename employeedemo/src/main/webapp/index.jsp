<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Employee Portal - Home</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    body {
      font-family: 'Inter', sans-serif;
      background: linear-gradient(to right, #dbeafe, #f0fdf4);
      min-height: 100vh;
    }

    .navbar {
      background-color: #2563eb !important;
    }

    .navbar-brand, .nav-link {
      color: white !important;
      font-weight: 500;
    }

    .nav-link:hover {
      color: #c7d2fe !important;
    }

    .hero {
      padding: 100px 20px 40px;
      text-align: center;
    }

    .hero h1 {
      font-weight: 700;
      font-size: 3rem;
      color: #1d4ed8;
    }

    .hero p {
      font-size: 1.2rem;
      color: #374151;
    }

    .card-option {
      border: none;
      border-radius: 20px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
      transition: transform 0.3s ease;
      height: 100%;
    }

    .card-option:hover {
      transform: translateY(-5px);
    }

    .card-option .card-body i {
      font-size: 2rem;
      color: #2563eb;
    }

    .card-option .card-title {
      font-weight: 600;
      margin-top: 10px;
    }

    .btn-danger {
      background-color: #ef4444;
      border-color: #ef4444;
    }

    .btn-danger:hover {
      background-color: #dc2626;
      border-color: #dc2626;
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark shadow-sm">
    <div class="container">
      <a class="navbar-brand" href="/">Employee Portal</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item"><a class="nav-link active" href="/newEmployee">Add new Employee</a></li>
          <li class="nav-item"><a class="nav-link" href="/EmployeeReport">View All Employees</a></li>
          <li class="nav-item"><a class="nav-link" href="/search">Search</a></li>
          <li class="nav-item"><a class="nav-link" href="/delete">Delete Employee</a></li>
          <li class="nav-item"><a class="nav-link" href="/updateEmployee">Update position and salary</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Hero Section -->
  <section class="hero">
    <div class="container">
      <h1>Welcome to the Employee Management Portal</h1>
      <p>Manage employee records efficiently with easy access to all features in one place.</p>
    </div>
  </section>

  <!-- Options Section -->
  <div class="container pb-5">
    <div class="row g-4">
      <div class="col-md-4">
        <div class="card card-option text-center p-4 h-100">
          <div class="card-body">
            <i class="bi bi-person-plus-fill"></i>
            <h5 class="card-title">Add Employee</h5>
            <a href="/newEmployee" class="btn btn-primary mt-3">Go</a>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card card-option text-center p-4 h-100">
          <div class="card-body">
            <i class="bi bi-people-fill"></i>
            <h5 class="card-title">View All Employees</h5>
            <a href="/EmployeeReport" class="btn btn-primary mt-3">Go</a>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card card-option text-center p-4 h-100">
          <div class="card-body">
            <i class="bi bi-search"></i>
            <h5 class="card-title">Search Employee</h5>
            <a href="/search" class="btn btn-primary mt-3">Go</a>
          </div>
        </div>
      </div>
    </div>

    <!-- Second row: Update and Delete side by side -->
    <div class="row g-4 mt-2">
      <div class="col-md-6">
        <div class="card card-option text-center p-4 h-100">
          <div class="card-body">
            <i class="bi bi-pencil-square"></i>
            <h5 class="card-title">Update Salary & Position</h5>
            <a href="/updateEmployee" class="btn btn-primary mt-3">Go</a>
          </div>
        </div>
      </div>
      <div class="col-md-6">
        <div class="card card-option text-center p-4 h-100">
          <div class="card-body">
            <i class="bi bi-trash-fill text-danger"></i>
            <h5 class="card-title">Delete Employee</h5>
            <a href="/delete" class="btn btn-danger mt-3">Go</a>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
