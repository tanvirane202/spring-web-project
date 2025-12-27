<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Search Employee</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
  <div class="container mt-5">
    <div class="row justify-content-center">
      <div class="col-md-6 col-lg-4">
        <div class="card shadow rounded-4 p-4">
          <h2 class="text-center mb-4">Search Employee</h2>
          <form action="/searchemp" method="post">
            <div class="mb-3">
              <label for="empid" class="form-label">Employee ID</label>
              <input type="number" class="form-control" id="empid" name="empid" required placeholder="Enter Employee ID">
            </div>
            <div class="text-center">
              <button type="submit" class="btn btn-primary px-4">Search</button>
            </div>
             <a href="/" class="btn btn-outline-primary">Back to home</a>
          </form>
        </div>
      </div>
    </div>
  </div>
</body>
</html>
