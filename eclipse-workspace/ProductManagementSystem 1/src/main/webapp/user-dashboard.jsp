<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>User Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{

background:#f5f5f5;

}

.sidebar{

height:100vh;

background:#343a40;

color:white;

padding:20px;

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

box-shadow:0px 0px 10px gray;

}

</style>

</head>

<body>

<div class="container-fluid">

<div class="row">

<div class="col-md-2 sidebar">

<h3>User Panel</h3>

<hr><a href="user-dashboard.jsp">

Dashboard

</a>

<a href="products">

View Products

</a>

<a href="profile.jsp">

Profile

</a>

<a href="change-password.jsp">

Change Password

</a>

<a href="auth?action=logout">

Logout

</a>

</div>

<div class="col-md-10">

<div class="mt-4">

<h2>

Welcome,

<%=session.getAttribute("userName")%>

</h2>

<p>

Welcome to Product Management System.

</p>

</div>

<div class="row mt-4"><div class="col-md-4">

<div class="card">

<div class="card-body">

<h4>

View Products

</h4>

<p>

Browse all available products.

</p>

<a href="products"

class="btn btn-primary">

Open

</a>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card">

<div class="card-body">

<h4>

My Profile

</h4>

<p>

View and update your profile.

</p>

<a href="profile.jsp"

class="btn btn-success">

Profile

</a>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card">

<div class="card-body">

<h4>

Change Password

</h4>

<p>

Update your account password.

</p>

<a href="change-password.jsp"

class="btn btn-warning">

Change

</a>

</div>

</div>

</div></div>

</div>

</div>

</div>

</body>

</html>