
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Employee Details</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <style>
    body {
      background-color: #f8f9fa;
      font-family: 'Segoe UI', sans-serif;
    }
    .table-container {
      max-width: 800px;
      margin: 60px auto;
      background-color: #ffffff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
    .table thead {
      background-color: #0d6efd;
      color: white;
    }
  </style>
</head>
<body>

  <div class="container">
    <c:choose>
      <c:when test="${not empty data}">
        <div class="table-container">
          <h3 class="text-center text-primary mb-4">Employee Details</h3>
          <table class="table table-bordered table-striped">
            <thead>
              <tr>
                <th>Employee ID</th>
                <th>Name</th>
                <th>Position</th>
                <th>Department</th>
                <th>Salary</th>
              </tr>
            </thead>
            <tbody>
              <tr>
                <td>${data.empid}</td>
                <td>${data.ename}</td>
                <td>${data.position}</td>
                <td>${data.department}</td>
                <td>₹${data.salary}</td>
              </tr>
            </tbody>
          </table>
          <div class="text-center mt-4">
            <a href="/search" class="btn btn-outline-primary">Search Another</a>
          </div>
        </div>
      </c:when>
      <c:otherwise>
        <div class="alert alert-danger text-center mt-5">
          No employee found with the given ID.
          <br><br>
          <a href="/search" class="btn btn-secondary mt-3">Try Again</a>
        </div>
      </c:otherwise>
    </c:choose>
  </div>

</body>
</html>
