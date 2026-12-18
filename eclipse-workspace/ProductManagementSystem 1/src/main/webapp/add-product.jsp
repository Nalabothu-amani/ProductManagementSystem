<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Add Product</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-md-6">

<div class="card">

<div class="card-header bg-primary text-white">

<h3>Add New Product</h3>

</div>

<div class="card-body">

<form action="products" method="post">

<input type="hidden"
name="action"
value="insert">
<div class="mb-3">

<label>Product Name</label>

<input type="text"
name="productName"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Category</label>

<input type="text"
name="category"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Brand</label>

<input type="text"
name="brand"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Price</label>

<input type="number"
name="price"
step="0.01"
class="form-control"
required>

</div><div class="mb-3">

<label>Quantity</label>

<input type="number"
name="quantity"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Description</label>

<textarea
name="description"
class="form-control"
rows="3"></textarea>

</div>

<div class="mb-3">

<label>Status</label>

<select
name="status"
class="form-control">

<option value="AVAILABLE">
Available
</option>

<option value="OUT_OF_STOCK">
Out Of Stock
</option>

</select>

</div><div class="d-grid">

<button
class="btn btn-success">

Save Product

</button>

</div>

<a href="${pageContext.request.contextPath}/products">Products</a>

Back

</a>

</form>

</div>

</div>

</div>

</div>

</div>

</body>

</html>