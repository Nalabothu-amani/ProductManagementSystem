<%@page import="java.util.List"%>
<%@page import="com.demo.model.Product"%>

<%
List<Product> products = (List<Product>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Product List</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<h2 class="text-center">

Product List

</h2>

<div class="text-end mb-3">

<a href="add-product.jsp"

class="btn btn-success">

Add Product

</a>

</div><table class="table table-bordered table-hover">

<thead class="table-dark">

<tr>

<th>ID</th>

<th>Name</th>

<th>Category</th>

<th>Brand</th>

<th>Price</th>

<th>Quantity</th>

<th>Status</th>

<th>Action</th>

</tr>

</thead>

<tbody>

<%

if(products!=null){

for(Product p:products){

%>

<tr>

<td><%=p.getId()%></td>

<td><%=p.getProductName()%></td>

<td><%=p.getCategory()%></td>

<td><%=p.getBrand()%></td>

<td><%=p.getPrice()%></td>

<td><%=p.getQuantity()%></td>

<td><%=p.getStatus()%></td>

<td><a href="products?action=edit&id=<%=p.getId()%>"

class="btn btn-warning btn-sm">

Edit

</a>

<a href="products?action=delete&id=<%=p.getId()%>"

class="btn btn-danger btn-sm"

onclick="return confirm('Delete this product?')">

Delete

</a>

</td>

</tr>

<%

}

}

%></tbody>

<a href="${pageContext.request.contextPath}/admin-dashboard.jsp"
   class="btn btn-success">
    Dashboard
</a>

</div>

</body>

</html>