<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>User Registration</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{

background:#f4f6f9;

}

.card{

margin-top:40px;

padding:30px;

border-radius:15px;

box-shadow:0px 0px 15px gray;

}

</style>

</head>

<body>

<div class="container">

<div class="row justify-content-center">

<div class="col-md-6">

<div class="card">

<h2 class="text-center mb-4">

User Registration

</h2>

<form action="auth" method="post">

<input type="hidden"
name="action"
value="register"><div class="mb-3">

<label>Name</label>

<input type="text"
name="name"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Email</label>

<input type="email"
name="email"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Mobile</label>

<input type="text"
name="mobile"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Password</label>

<input type="password"
name="password"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Confirm Password</label>

<input type="password"
name="confirmPassword"
class="form-control"
required>

</div><div class="d-grid">

<button class="btn btn-success">

Register

</button>

</div>

<div class="text-center mt-3">

Already have an account?

<a href="login.jsp">

Login

</a>

</div>

</form>

</div>

</div>

</div>

</div>

</div>

</body>

</html>