<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Product</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="card shadow-lg p-4">
            <h3 class="text-danger mb-4">Delete Product</h3>
            <form id="deleteForm" action="/activitystatus" method="post">
    <div class="mb-3">
        <label for="prodid" class="form-label">Product ID</label>
        <input type="number" name="prodid" id="prodid" class="form-control" placeholder="Enter Product ID" required>
    </div>
    <button type="button" class="btn btn-danger" onclick="showConfirmModal()">Delete</button>
</form>

<!-- Confirmation Modal -->
<div class="modal fade" id="confirmModal" tabindex="-1" aria-labelledby="confirmModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title text-danger" id="confirmModalLabel">Confirm Deletion</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        Are you sure you want to delete this product?
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" onclick="setChoice('no')" data-bs-dismiss="modal">No</button>
        <button type="button" class="btn btn-danger" onclick="setChoice('yes')">Yes</button>
      </div>
    </div>
  </div>
</div>

<script>
    function showConfirmModal() {
        let myModal = new bootstrap.Modal(document.getElementById('confirmModal'));
        myModal.show();
    }

    function setChoice(value) {
        // Dynamically create hidden input for "ch"
        let form = document.getElementById('deleteForm');
        let hidden = document.createElement('input');
        hidden.type = 'hidden';
        hidden.name = 'ch';
        hidden.value = value;
        form.appendChild(hidden);

        if (value === 'yes') {
            form.submit();
        }
    }
</script>
