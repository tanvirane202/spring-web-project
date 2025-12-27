
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Update Employee Details</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: #f8f9fa;
      font-family: 'Segoe UI', sans-serif;
    }
    .update-card {
      max-width: 600px;
      margin: 80px auto;
      padding: 30px;
      border-radius: 15px;
      background: #ffffff;
      box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
    }
    .form-title {
      color: #0d6efd;
      font-weight: 600;
    }
    .btn-update {
      background-color: #198754;
      border: none;
    }
    .btn-update:hover {
      background-color: #157347;
    }
  </style>
</head>
<body>

  <div class="container">
    <div class="update-card">
      <h3 class="text-center form-title mb-4">Update Employee Details</h3>
      <form action="/updateemp" method="post">
        <div class="mb-3">
          <label for="empid" class="form-label">Employee ID</label>
          <input type="number" class="form-control" id="empid" name="empid" required placeholder="Enter Employee ID">
        </div>

        <div class="mb-3">
          <label for="salary" class="form-label">Add Salary Amount</label>
          <input type="number" class="form-control" id="salary" name="amt" required placeholder="Enter amount to increase">
        </div>

        <div class="mb-3">
          <label for="position" class="form-label">Add to Position Title</label>
          <input type="text" class="form-control" id="position" name="post" required placeholder="e.g., Senior, Lead">
        </div>

        <div class="text-center">
          <button type="submit" class="btn btn-update px-4 text-white">Update</button>
        </div>
         <a href="/" class="btn btn-outline-success">Back to home</a>
      </form>
    </div>
  </div>

</body>
</html>
