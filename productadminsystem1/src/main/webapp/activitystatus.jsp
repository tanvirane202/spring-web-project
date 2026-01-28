<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Status Page</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #74ABE2, #5563DE);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: 'Segoe UI', sans-serif;
    }
    .status-card {
        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(12px);
        border-radius: 15px;
        padding: 30px;
        text-align: center;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        color: #fff;
        width: 400px;
    }
    .status-card h1 {
        font-size: 1.6rem;
        margin-bottom: 15px;
    }
    .btn-home {
        background-color: #ff7eb3;
        border: none;
        color: white;
        padding: 10px 20px;
        border-radius: 30px;
        transition: all 0.3s ease;
    }
    .btn-home:hover {
        background-color: #ff4f91;
        transform: scale(1.05);
    }
</style>
</head>
<body>

<div class="status-card">
    <h1>${msg}</h1>
    <h1>${status}</h1>
    
    <a href="/productmodule" class="btn btn-home mt-3">⬅ Back To Module</a>
</div>

</body>
</html>
