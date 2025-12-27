<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Delete Employee</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <style>
    body {
      background-color: #f0f2f5;
      font-family: 'Segoe UI', sans-serif;
    }
    .form-container {
      max-width: 500px;
      margin: 70px auto;
      padding: 30px;
      background: #ffffff;
      border-radius: 15px;
      box-shadow: 0 0 15px rgba(0,0,0,0.1);
    }
    .form-title {
      color: #dc3545;
      font-weight: 600;
    }
  </style>
</head>
<body>

  <div class="container">
    <div class="form-container">
      <h3 class="text-center form-title mb-4">Delete Employee</h3>
      <form action="/delemp" method="post">
        <div class="mb-3">
          <label for="empid" class="form-label">Employee ID</label>
          <input type="number" class="form-control" id="empid" name="empid" required placeholder="Enter Employee ID to Delete">
        </div>
        <div class="text-center">
          <button type="submit" class="btn btn-danger px-4">Delete</button>
        </div>
        <div class="text-center mt-4">
          <a href="/" class="btn btn-outline-danger">Back to home</a>
        </div>
      </form>
    </div>
  </div>

</body>
</html>
