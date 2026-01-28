<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>📱 Mobile Shop Management System</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    /* Background Gradient + Blur */
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, rgba(161, 196, 253, 0.8), rgba(194, 233, 251, 0.8)), 
                    url('https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=1350&q=80') no-repeat center center/cover;
        margin: 0;
        padding: 0;
        backdrop-filter: blur(10px);
        min-height: 100vh;
    }

    /* Heading */
    h1, h2 {
        text-align: center;
        padding: 15px;
        color: #2c3e50;
        font-weight: bold;
        text-shadow: 0px 4px 15px rgba(0,0,0,0.2);
    }

    /* Logo */
    .logo {
        width: 110px;
        height: 110px;
        object-fit: contain;
        margin-bottom: 15px;
        animation: floatLogo 3s ease-in-out infinite;
    }
    @keyframes floatLogo {
        0%, 100% { transform: translateY(0px); }
        50% { transform: translateY(-8px); }
    }

    /* Card Styling */
    .card {
        background: rgba(255, 255, 255, 0.25);
        border-radius: 20px;
        padding: 25px;
        text-align: center;
        backdrop-filter: blur(18px);
        border: 1px solid rgba(255,255,255,0.3);
        box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        transition: all 0.3s ease;
    }
    .card:hover {
        transform: translateY(-10px) scale(1.03);
        box-shadow: 0 20px 40px rgba(0,0,0,0.25);
    }

    /* Icons */
    .card-icon {
        font-size: 50px;
        margin-bottom: 15px;
    }

    /* Buttons */
    .btn {
        border-radius: 25px;
        font-weight: 500;
        transition: all 0.3s ease;
    }
    .btn:hover {
        transform: scale(1.05);
        box-shadow: 0 6px 15px rgba(0,0,0,0.2);
    }
  </style>
</head>
<body>

  <!-- Logo and Heading -->
  <div class="container py-4 text-center">
    <img src="https://cdn-icons-png.flaticon.com/512/1170/1170678.png" alt="Shopping Logo" class="logo">
    <h2 class="fw-bold mb-4">📱 Mobile Shop Management System</h2>
  </div>

  <!-- Modules -->
  <div class="container pb-5">
    <div class="row g-4 justify-content-center">

      <!-- Add Mobile -->
      <div class="col-md-6 col-lg-3">
        <div class="card">
          <div class="card-body">
            <div class="text-primary card-icon"><i class="bi bi-plus-circle-fill"></i></div>
            <h5 class="card-title">Add Mobile</h5>
            <p class="card-text">Insert new mobile details.</p>
            <a href="/addproduct" class="btn btn-outline-primary w-100">Go to Add</a>
          </div>
        </div>
      </div>

      <!-- Update Mobile -->
      <div class="col-md-6 col-lg-3">
        <div class="card">
          <div class="card-body">
            <div class="text-warning card-icon"><i class="bi bi-pencil-square"></i></div>
            <h5 class="card-title">Update Mobile</h5>
            <p class="card-text">Modify existing mobile details.</p>
            <a href="/updateproduct" class="btn btn-outline-warning w-100">Go to Update</a>
          </div>
        </div>
      </div>

      <!-- View Mobiles -->
      <div class="col-md-6 col-lg-3">
        <div class="card">
          <div class="card-body">
            <div class="text-success card-icon"><i class="bi bi-eye-fill"></i></div>
            <h5 class="card-title">View Mobiles</h5>
            <p class="card-text">Check mobile list & stock info.</p>
            <a href="/viewproducts" class="btn btn-outline-success w-100">Go to View</a>
          </div>
        </div>
      </div>

      <!-- Delete Mobile -->
      <div class="col-md-6 col-lg-3">
        <div class="card">
          <div class="card-body">
            <div class="text-danger card-icon"><i class="bi bi-trash-fill"></i></div>
            <h5 class="card-title">Delete Mobile</h5>
            <p class="card-text">Remove mobiles permanently.</p>
            <a href="/deleteproduct" class="btn btn-outline-danger w-100">Go to Delete</a>
          </div>
        </div>
      </div>

    </div>
  </div>

</body>
</html>
                                          