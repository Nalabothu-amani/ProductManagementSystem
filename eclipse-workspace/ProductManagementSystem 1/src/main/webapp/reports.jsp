<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>

<head>

<title>Reports</title>

<style>

body{
font-family:Arial;
background:#f5f5f5;
padding:30px;
}

.card{
width:400px;
margin:auto;
background:white;
padding:20px;
border-radius:10px;
box-shadow:0 0 10px gray;
}

h2{
text-align:center;
}

table{
width:100%;
}

td{
padding:10px;
}

</style>

</head>

<body>

<div class="card">

<h2>Reports</h2>

<table>

<tr>

<td>Total Products</td>

<td>${totalProducts}</td>

</tr>

<tr>

<td>Total Users</td>

<td>${totalUsers}</td>

</tr>

<tr>

<td>Total Admins</td>

<td>${totalAdmins}</td>

</tr>

<tr>

<td>Total Customers</td>

<td>${totalCustomers}</td>

</tr>

</table>

<br>

<center>

<a href="${pageContext.request.contextPath}/admin-dashboard.jsp">
    Back to Dashboard
</a>

</center>

</div>

</body>

</html>