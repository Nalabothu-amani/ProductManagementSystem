<%@page import="com.demo.model.Product"%>

<%
Product product = (Product) request.getAttribute("product");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Product</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-md-6">

<div class="card">

<div class="card-header bg-warning">

<h3>Edit Product</h3>

</div>

<div class="card-body">

<form action="products" method="post">

<input type="hidden"
name="action"
value="update">

<input type="hidden"
name="id"
value="<%=product.getId()%>"><div class="mb-3">

<label>Product Name</label>

<input type="text"
name="productName"
class="form-control"
value="<%=product.getProductName()%>"
required>

</div>

<div class="mb-3">

<label>Category</label>

<input type="text"
name="category"
class="form-control"
value="<%=product.getCategory()%>"
required>

</div>

<div class="mb-3">

<label>Brand</label>

<input type="text"
name="brand"
class="form-control"
value="<%=product.getBrand()%>"
required>

</div>

<div class="mb-3">

<label>Price</label>

<input type="number"
step="0.01"
name="price"
class="form-control"
value="<%=product.getPrice()%>"
required>

</div><div class="mb-3">

<label>Quantity</label>

<input type="number"
name="quantity"
class="form-control"
value="<%=product.getQuantity()%>"
required>

</div>

<div class="mb-3">

<label>Description</label>

<textarea
name="description"
class="form-control"
rows="3"><%=product.getDescription()%></textarea>

</div>

<div class="mb-3">

<label>Status</label>

<select
name="status"
class="form-select">

<option value="AVAILABLE"
<%= "AVAILABLE".equals(product.getStatus()) ? "selected" : "" %>>
Available
</option>

<option value="OUT_OF_STOCK"
<%= "OUT_OF_STOCK".equals(product.getStatus()) ? "selected" : "" %>>
Out Of Stock
</option>

</select>

</div><div class="d-grid">

<button
class="btn btn-warning">

Update Product

</button>

</div>

<a href="products"
class="btn btn-secondary mt-3">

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