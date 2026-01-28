<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Report</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
  background: linear-gradient(135deg,#b3d1ff,#dbe9ff);
  font-family:'Segoe UI',sans-serif;
}
.report-box{
  background:white;
  margin:30px auto;
  padding:20px;
  border-radius:12px;
  box-shadow:0 8px 25px rgba(0,0,0,0.15);
}
th{
  background:#0d6efd;
  color:white;
}
td{ font-size:13px; }
.btn-main{
  background:#0d6efd;
  color:white;
}
.btn-low{
  background:#ffc107;
  color:black;
}
#datetime{
  font-size:12px;
  font-style:italic;
}
</style>
</head>

<body>

<div class="container report-box">

  <!-- Header -->
  <div class="text-center mb-3">
    <h4 class="fw-bold">🛒 Product Report</h4>
  </div>

  <!-- Controls -->
  <div class="row align-items-center mb-3">

    <!-- Total -->
    <div class="col-md-3 fw-bold">
      Total Products: ${fn:length(productList)}
    </div>

    <!-- 🔍 Search by Brand -->
    <div class="col-md-3">
      <form action="${pageContext.request.contextPath}/viewproducts" method="post" class="d-flex">
        <input type="text" name="brand" class="form-control me-2"
               placeholder="Search by Brand"
               value="${brand}">
        <button class="btn btn-main">Search</button>
      </form>
    </div>

    <!-- ⚠ Low Stock -->
    <div class="col-md-3">
      <form action="${pageContext.request.contextPath}/lowstock" method="post" class="d-flex">
        <input type="number" name="stockquantity" class="form-control me-2"
               placeholder="Stock Limit"
               value="${stockquantity}">
        <button class="btn btn-low">Low Stock</button>
      </form>
    </div>

    <!-- 🔁 View All -->
    <div class="col-md-3 text-end">
      <a href="${pageContext.request.contextPath}/viewproducts" class="btn btn-success">View All</a>
      <div id="datetime"></div>
    </div>

  </div>

  <!-- Product Table -->
  <table class="table table-bordered table-hover text-center align-middle">
    <thead>
      <tr>
        <th>ID</th>
        <th>Model</th>
        <th>Brand</th>
        <th>Price (₹)</th>
        <th>Stock</th>
        <th>Features</th>
        <th>Warranty</th>
      </tr>
    </thead>

    <tbody>
      <c:choose>
        <c:when test="${empty productList}">
          <tr>
            <td colspan="7" class="text-danger fw-bold">
              No products found
            </td>
          </tr>
        </c:when>

        <c:otherwise>
          <c:forEach var="p" items="${productList}">
            <tr>
              <!-- EL names must match Product entity getters -->
              <td>${p.prodid}</td>
              <td>${p.model_name}</td>
              <td>${p.brand}</td>
              <td>${p.price}</td>
              <td>${p.stockquantity}</td>
              <td>${p.features}</td>
              <td>${p.warranty_period}</td>
            </tr>
          </c:forEach>
        </c:otherwise>
      </c:choose>
    </tbody>
  </table>
<div class="mt-3 text-start">
  <a href="/productmodule" class="btn btn-outline-primary btn-sm px-4">
    ⬅ Back to Product Module
  </a>
</div>

</div>

<!-- Date & Time -->
<script>
function updateDateTime(){
  document.getElementById("datetime").innerText = new Date().toLocaleString();
}
updateDateTime();
setInterval(updateDateTime,1000);
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
