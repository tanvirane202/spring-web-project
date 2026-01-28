<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Update Warranty Period</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(135deg, #d4fc79, #96e6a1); /* Fresh green tones */
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      font-family: 'Segoe UI', sans-serif;
    }

    .glass-card {
      background: rgba(255, 255, 255, 0.2);
      border-radius: 20px;
      padding: 2rem;
      backdrop-filter: blur(15px);
      box-shadow: 0 10px 35px rgba(0,0,0,0.2);
      border: 1px solid rgba(255, 255, 255, 0.3);
      width: 100%;
      max-width: 500px;
    }

    .glass-card h4 {
      color: #1b3c2d;
      font-weight: 600;
      text-align: center;
      margin-bottom: 1.5rem;
    }

    .form-label {
      color: #1b3c2d;
      font-weight: 500;
    }

    .form-control {
      background: rgba(255,255,255,0.3);
      border: 1px solid rgba(255,255,255,0.4);
      color: #1b3c2d;
      border-radius: 10px;
      padding: 10px;
    }

    .form-control::placeholder {
      color: rgba(27,60,45,0.6);
    }

    .btn-custom {
      border-radius: 50px;
      padding: 10px 20px;
      font-size: 1rem;
      font-weight: 500;
      transition: all 0.3s ease;
    }

    .btn-back {
      background: linear-gradient(45deg, #a18cd1, #fbc2eb); /* Purple-Pink */
      border: none;
      color: #333;
    }

    .btn-update {
      background: linear-gradient(45deg, #11998e, #38ef7d); /* Green gradient */
      border: none;
      color: white;
    }

    .btn-custom:hover {
      transform: translateY(-3px) scale(1.03);
      box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    }
  </style>
</head>
<body>

<div class="glass-card">
  <h4>🛡️ Update Warranty Period</h4>
  <form action="/updatedwarrantyperiod" method="POST">
    
    <!-- Product ID -->
    <div class="mb-3">
      <label for="prodid" class="form-label">Product ID</label>
      <input type="text" class="form-control" id="prodid" name="prodid" placeholder="Enter product ID" required>
    </div>

    <!-- Warranty Period -->
    <div class="mb-3">
      <label for="warranty" class="form-label">Warranty Period</label>
      <input type="text" class="form-control" id="warranty_period" name="warranty_period" autocomplete="off" placeholder="e.g.1 year" required>
    </div>

    <!-- Buttons -->
    <div class="d-flex justify-content-between">
      <a href="/updateproduct" class="btn btn-custom btn-back">⬅ Back</a>
      <button type="submit" class="btn btn-custom btn-update">Update Warranty ✅</button>
    </div>

  </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
