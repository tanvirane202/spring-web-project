<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Update Product Options</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    /* Background - Transparent Gradient */
    body {
      background: linear-gradient(135deg, rgba(30, 60, 114, 0.85), rgba(42, 82, 152, 0.85));
      background-size: cover;
      font-family: 'Poppins', sans-serif;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    /* Glassmorphic Card */
    .card-container {
      background: rgba(255, 255, 255, 0.08);
      border-radius: 20px;
      padding: 2.5rem;
      backdrop-filter: blur(14px);
      -webkit-backdrop-filter: blur(14px);
      border: 1px solid rgba(255, 255, 255, 0.15);
      max-width: 480px;
      width: 100%;
      box-shadow: 0 8px 30px rgba(0, 0, 0, 0.25);
      text-align: center;
      animation: fadeIn 0.6s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    /* Heading */
    .card-container h2 {
      font-weight: 600;
      color: #fff;
      margin-bottom: 2rem;
    }

    /* Buttons */
    .btn-custom {
      font-size: 1rem;
      font-weight: 500;
      padding: 12px;
      border-radius: 8px;
      border: none;
      color: white;
      transition: all 0.3s ease;
    }

    .btn-price    { background: rgba(255, 107, 107, 0.85); }
    .btn-stock    { background: rgba(77, 171, 247, 0.85); }
    .btn-features { background: rgba(255, 212, 59, 0.85); color: #333; }
    .btn-warranty { background: rgba(105, 219, 124, 0.85); color: #003300; }

    /* Hover Effect */
    .btn-custom:hover {
      transform: translateY(-3px);
      box-shadow: 0 6px 18px rgba(0,0,0,0.25);
    }
  </style>
</head>
<body>

<div class="card-container">
  <h2>Choose Field to Update</h2>
  <div class="d-grid gap-3">
    <a href="/updateprice" class="btn btn-custom btn-price">💰 Update Price</a>
    <a href="/updatestockquantity" class="btn btn-custom btn-stock">📦 Update Stock Quantity</a>
    <a href="/updatefeatures" class="btn btn-custom btn-features">⚙️ Update Features</a>
    <a href="/updatewarrantyperiod" class="btn btn-custom btn-warranty">🛡️ Update Warranty Period</a>
  </div>
</div>

</body>
</html>
