<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
com.demo.model.User user = (com.demo.model.User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Change Password</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-md-5">

<div class="card">

<div class="card-header bg-warning text-dark">

<h3>Change Password</h3>

</div>

<div class="card-body">

<form action="users" method="post">

<input type="hidden"
name="action"
value="changePassword">

<input type="hidden"
name="id"
value="<%=user.getId()%>"><div class="mb-3">

<label>Current Password</label>

<input
type="password"
name="oldPassword"
class="form-control"
required>

</div>

<div class="mb-3">

<label>New Password</label>

<input
type="password"
name="password"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Confirm New Password</label>

<input
type="password"
name="confirmPassword"
class="form-control"
required>

</div><div class="d-grid">

<button
class="btn btn-warning">

Update Password

</button>

</div>

<a href="profile.jsp"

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