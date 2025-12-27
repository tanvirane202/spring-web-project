<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Status Message</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(to right, #fef9c3, #ecfccb);
      height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .card {
      padding: 30px;
      border-radius: 20px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
      background-color: white;
      max-width: 500px;
      width: 100%;
    }
    .status-text {
      font-weight: bold;
      font-size: 1.2rem;
      color: #1d4ed8;
    }
    .message-text {
      font-size: 1.5rem;
      font-weight: 600;
      color: #0f172a;
    }
  </style>
</head>
<body>

  <div class="card text-center">
    <div class="message-text mb-3">${msg}</div>
    <hr>
    <div class="status-text">Status: ${status}</div>
    <a href="/" class="btn btn-outline-primary">Back to home</a>
  </div>

</body>

</html>
