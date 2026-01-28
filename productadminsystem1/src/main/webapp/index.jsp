<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Registration</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      min-height: 100vh;
      background: linear-gradient(135deg, #4b6cb7, #182848);
      display: flex;
      justify-content: center;
      align-items: center;
      font-family: 'Segoe UI', sans-serif;
    }
    .glass-card {
      background: rgba(255, 255, 255, 0.1);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
      border-radius: 20px;
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
      padding: 2rem;
      color: white;
      width: 100%;
      max-width: 400px;
      text-align: center;
    }
    .logo {
      width: 70px;
      margin-bottom: 10px;
    }
    .form-control {
      background-color: rgba(255, 255, 255, 0.15);
      border: none;
      color: white;
    }
    .form-control:focus {
      background-color: rgba(255, 255, 255, 0.25);
      color: white;
      box-shadow: none;
      border: 1px solid rgba(255, 255, 255, 0.5);
    }
    .btn-custom {
      background: linear-gradient(135deg, #6a11cb, #2575fc);
      border: none;
      color: white;
      font-weight: bold;
    }
    .btn-custom:hover {
      background: linear-gradient(135deg, #2575fc, #6a11cb);
    }
    .form-label {
      font-weight: 500;
    }
  </style>
</head>
<body>

  <div class="glass-card">
    <img src="https://cdn-icons-png.flaticon.com/512/3081/3081559.png" alt="Logo" class="logo">
    <h3 class="mb-4">Admin Registration</h3>
    <form method="post" action="/addadmin">
      <div class="mb-3">
        <label for="ownerid" class="form-label">Owner ID</label>
        <input type="text" class="form-control" id="ownerid" name="ownerid" placeholder="Enter Owner ID" autocomplete="off" required>
      </div>
      <div class="mb-3">
        <label for="ownernm" class="form-label">Owner Name</label>
        <input type="text" class="form-control" id="ownernm" name="ownernm" placeholder="Enter Owner Name" autocomplete="off" required>
      </div>
      <div class="mb-3">
        <label for="password" class="form-label">Password</label>
        <input type="password" class="form-control" id="password" name="password" placeholder="Enter Password" autocomplete="off" required>
      </div>
      <button type="submit" class="btn btn-custom w-100">Register</button>
      <div class="text-center mt-3">
                <a href="/login" class="btn-back">Login if register</a>
            </div>
    </form>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
