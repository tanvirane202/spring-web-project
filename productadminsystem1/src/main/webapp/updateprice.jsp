<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Update Product Price</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    /* Background Gradient */
    body {
      background: linear-gradient(135deg, #a1c4fd, #c2e9fb);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      font-family: 'Segoe UI', sans-serif;
    }

    /* Glass Card */
    .glass-card {
      background: rgba(255, 255, 255, 0.15);
      border-radius: 20px;
      padding: 2rem;
      backdrop-filter: blur(15px);
      box-shadow: 0 10px 35px rgba(0,0,0,0.2);
      border: 1px solid rgba(255, 255, 255, 0.3);
      width: 100%;
      max-width: 500px;
    }

    .glass-card h4 {
      color: white;
      font-weight: 600;
      text-align: center;
      margin-bottom: 1.5rem;
    }

    /* Form Inputs */
    .form-label {
      color: white;
      font-weight: 500;
    }

    .form-control {
      background: rgba(255,255,255,0.2);
      border: 1px solid rgba(255,255,255,0.4);
      color: white;
      border-radius: 10px;
      padding: 10px;
    }

    .form-control::placeholder {
      color: rgba(255,255,255,0.7);
    }

    /* Buttons */
    .btn-custom {
      border-radius: 50px;
      padding: 10px 20px;
      font-size: 1rem;
      font-weight: 500;
      transition: all 0.3s ease;
    }

    .btn-back {
      background: linear-gradient(45deg, #ff9a9e, #fad0c4);
      border: none;
      color: #333;
    }

    .btn-update {
      background: linear-gradient(45deg, #84fab0, #8fd3f4);
      border: none;
      color: #003333;
    }

    .btn-custom:hover {
      transform: translateY(-3px) scale(1.03);
      box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    }

  </style>
</head>
<body>

<div class="glass-card">
  <h4>💰 Update Product Price</h4>
  <form action="/updatedprice" method="POST">
    
    <!-- Product ID -->
    <div class="mb-3">
      <label for="prodid" class="form-label">Product ID</label>
      <input type="text" class="form-control" id="prodid" name="prodid" placeholder="Enter product ID" autocomplete="off" required>
    </div>

    <!-- New Price -->
    <div class="mb-3">
      <label for="price" class="form-label">New Price (₹)</label>
      <input type="number" class="form-control" id="price" name="price" placeholder="Enter new price" step="0.01" required>
    </div>

    <!-- Buttons -->
    <div class="d-flex justify-content-between">
      <a href="/updateproduct" class="btn btn-custom btn-back">⬅ Back</a>
      <button type="submit" class="btn btn-custom btn-update">Update Price ✅</button>
    </div>

  </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
