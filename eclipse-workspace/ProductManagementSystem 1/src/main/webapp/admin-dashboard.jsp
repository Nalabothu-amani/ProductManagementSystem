<%@ page import="com.demo.dao.ProductDAO" %>
<%@ page import="com.demo.dao.UserDAO" %>

<%

ProductDAO productDAO = new ProductDAO();
UserDAO userDAO = new UserDAO();

%>


<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Admin Dashboard</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">


<style>

body{

    background:#f4f6f9;

}


.sidebar{

    height:100vh;

    background:#212529;

    color:white;

    padding:20px;

}


.sidebar h3{

    text-align:center;

}


.sidebar a{

    display:block;

    color:white;

    padding:12px;

    text-decoration:none;

}


.sidebar a:hover{

    background:#0d6efd;

    border-radius:5px;

}


.card{

    border:none;

    box-shadow:0px 0px 10px gray;

}


</style>


</head>


<body>


<div class="container-fluid">

<div class="row">



<!-- Sidebar -->

<div class="col-md-2 sidebar">


<h3>Admin</h3>

<hr>


<%
String role = (String) session.getAttribute("role");
if ("ADMIN".equalsIgnoreCase(role)) {
%>
    <a href="${pageContext.request.contextPath}/admin-dashboard.jsp">
        Back to Dashboard
    </a>
<%
} else {
%>
    <a href="${pageContext.request.contextPath}/user-dashboard.jsp">
        Back to Dashboard
    </a>
<%
}
%>
<a href="${pageContext.request.contextPath}/products">
    Products
</a>

<a href="${pageContext.request.contextPath}/users">
    Users
</a>

<a href="${pageContext.request.contextPath}/reports.jsp">
    Reports
</a>

<a href="${pageContext.request.contextPath}/auth?action=logout">
    Logout
</a>

</div>




<!-- Main Content -->


<div class="col-md-10">


<h2 class="mt-4">

Admin Dashboard

</h2>



<div class="row mt-4">



<!-- Total Products -->

<div class="col-md-3">


<div class="card bg-primary text-white">


<div class="card-body">


<h5>Total Products</h5>


<h2>

productDAO.getTotalProducts();

</h2>


</div>


</div>


</div>





<!-- Total Users -->


<div class="col-md-3">


<div class="card bg-success text-white">


<div class="card-body">


<h5>Total Users</h5>


<h2>

<%= userDAO.getTotalUsers() %>

</h2>


</div>


</div>


</div>






<!-- Available Products -->


<div class="col-md-3">


<div class="card bg-warning">


<div class="card-body">


<h5>Available Products</h5>


<h2>

<%= productDAO.getAvailableProducts() %>

</h2>


</div>


</div>


</div>







<!-- Out Of Stock -->


<div class="col-md-3">


<div class="card bg-danger text-white">


<div class="card-body">


<h5>Out Of Stock</h5>


<h2>

<%= productDAO.getOutOfStockProducts() %>

</h2>


</div>


</div>


</div>




</div>



</div>


</div>


</div>


</body>

</html>