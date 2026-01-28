<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Product Entry Form</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    /* Background with subtle animated gradient */
    body {
      min-height: 100vh;
      background: linear-gradient(-45deg, #74ebd5, #ACB6E5, #ffecd2, #fcb69f);
      background-size: 400% 400%;
      animation: gradientBG 12s ease infinite;
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: 'Segoe UI', sans-serif;
    }

    @keyframes gradientBG {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    /* Glassmorphic card */
    .glass-card {
      background: rgba(255, 255, 255, 0.12);
      border-radius: 20px;
      backdrop-filter: blur(15px);
      -webkit-backdrop-filter: blur(15px);
      border: 1px solid rgba(255, 255, 255, 0.25);
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
      overflow: hidden;
    }

    /* Header */
    .card-header {
      background: linear-gradient(135deg, rgba(106, 17, 203, 0.8), rgba(37, 117, 252, 0.8));
      border-bottom: none;
    }

    /* Input fields */
    .form-control, textarea {
      background-color: rgba(255, 255, 255, 0.85);
      border: none;
      border-radius: 12px;
      padding: 10px 15px;
      transition: all 0.3s ease;
    }

    .form-control:focus, textarea:focus {
      box-shadow: 0 0 10px rgba(37, 117, 252, 0.5);
      outline: none;
    }

    /* Submit button */
    .btn-custom {
      background: linear-gradient(135deg, #6a11cb, #2575fc);
      color: white;
      border: none;
      border-radius: 50px;
      padding: 12px;
      font-size: 1.1rem;
      transition: all 0.3s ease;
    }

    .btn-custom:hover {
      transform: scale(1.05);
      box-shadow: 0 5px 20px rgba(0,0,0,0.3);
    }

    /* Back to home button */
    .btn-home {
      background: rgba(255, 255, 255, 0.15);
      color: #fff;
      border-radius: 30px;
      border: 1px solid rgba(255, 255, 255, 0.3);
      transition: all 0.3s ease;
    }

    .btn-home:hover {
      background: rgba(255, 255, 255, 0.3);
      transform: scale(1.05);
    }

    label {
      font-weight: 600;
      color: #333;
    }
  </style>
</head>
<body>

<div class="container py-5">
  <div class="row justify-content-center">
    <div class="col-lg-8 col-md-10">
      <div class="card glass-card border-0">
        <div class="card-header text-white text-center p-3">
          <h4 class="mb-0 fw-bold">📱 Add New Product</h4>
        </div>
        <div class="card-body p-4">
          <form action="/itemadded" method="post">
            <div class="mb-3">
              <label for="prodid" class="form-label">Product ID</label>
              <input type="number" class="form-control" id="prodid" name="prodid" placeholder="Enter Product ID" autocomplete="off" required>
            </div>

            <div class="mb-3">
              <label for="model_name" class="form-label">Model Name</label>
              <input type="text" class="form-control" id="model_name" name="model_name" placeholder="Enter Model Name" autocomplete="off" required>
            </div>

            <div class="mb-3">
              <label for="brand" class="form-label">Brand</label>
              <input type="text" class="form-control" id="brand" name="brand" placeholder="Enter Brand" autocomplete="off"  required>
            </div>

            <div class="mb-3">
              <label for="price" class="form-label">Price (₹)</label>
              <input type="number" step="0.01" class="form-control" id="price" name="price" placeholder="Enter Price" autocomplete="off" required>
            </div>

            <div class="mb-3">
              <label for="stock_quantity" class="form-label">Stock Quantity</label>
              <input type="number" class="form-control" id="stockquantity" name="stockquantity" placeholder="Enter Stock Quantity" autocomplete="off" required>
            </div>

            <div class="mb-3">
              <label for="features" class="form-label">Features</label>
              <textarea class="form-control" id="features" name="features" rows="4" placeholder="Enter Product Features" autocomplete="off" required></textarea>
            </div>

            <div class="mb-4">
              <label for="warranty_period" class="form-label">Warranty Period (Months)</label>
              <input type="text" class="form-control" id="warranty_period" name="warranty_period" placeholder="Enter Warranty Period" autocomplete="off" required>
            </div>

            <div class="d-grid">
              <button type="submit" class="btn btn-custom">💾 Save Product</button>
            </div>
            <div class="text-center mt-3">
              <a href="/productmodule" class="btn btn-home px-4">🏠 Back to Home</a>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
