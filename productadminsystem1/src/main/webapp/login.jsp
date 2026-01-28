<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mobile Shop Admin Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #3a7bd5, #00d2ff); /* Blue gradient */
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 15px;
        }
        .login-card {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.15);
            max-width: 420px;
            width: 100%;
            animation: fadeIn 0.7s ease-in-out;
            backdrop-filter: blur(10px);
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .login-header {
            text-align: center;
            margin-bottom: 1.5rem;
        }
        .login-header img {
            width: 70px;
            margin-bottom: 10px;
        }
        .login-header h2 {
            font-weight: 700;
            color: #3a7bd5;
        }
        .login-header p {
            color: #666;
            font-size: 0.95rem;
        }
        .form-control {
            border-radius: 10px;
            padding: 0.8rem;
            font-size: 0.95rem;
        }
        .form-control:focus {
            border-color: #3a7bd5;
            box-shadow: 0 0 0 0.2rem rgba(58, 123, 213, 0.25);
        }
        .btn-custom {
            background: linear-gradient(90deg, #3a7bd5, #00d2ff);
            color: white;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 1rem;
            padding: 0.8rem;
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(58, 123, 213, 0.4);
        }
        .btn-back {
            background-color: #f1f3f6;
            color: #333;
            border-radius: 10px;
            padding: 0.6rem;
            font-weight: 500;
            display: inline-block;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        .btn-back:hover {
            background-color: #e2e6ea;
        }
    </style>
</head>
<body>

    <div class="login-card">
        <div class="login-header">
            <img src="https://cdn-icons-png.flaticon.com/512/3081/3081648.png" alt="Mobile Shopping Logo">
            <h2>Mobile Shop Login</h2>
            <p>Sign in to access your admin panel</p>
        </div>
        <form action="/productmodule" method="post">
            <div class="mb-3">
                <label for="ownernm" class="form-label">Owner Name</label>
                <input type="text" class="form-control" id="ownernm" name="ownernm" placeholder="Enter your name" autocomplete="off" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" placeholder="Enter your password" autocomplete="off" required>
            </div>
            <button type="submit" class="btn btn-custom w-100">Login</button>
            <div class="text-center mt-3">
                <a href="/" class="btn-back">⬅ Back to Home</a>
            </div>
        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
