<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Product</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="card shadow-lg p-4">
            <h3 class="text-danger mb-4">Delete Product</h3>
            <form action="/deletionconfirm" method="post">
                <div class="mb-3">
                    <label for="prodid" class="form-label">Product ID</label>
                    <input type="number" name="prodid" id="prodid" class="form-control" placeholder="Enter Product ID" autocomplete="off" required>
                </div>
                <button type="submit" class="btn btn-danger">Delete</button>
                <div class="text-center mt-3">
      <a href="/productmodule" class="btn btn-home px-4">Back to Home</a>
    </div>
            </form>
        </div>
    </div>
</body>
</html>
