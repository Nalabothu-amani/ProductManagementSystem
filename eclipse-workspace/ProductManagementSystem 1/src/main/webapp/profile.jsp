<%@page import="com.demo.model.User"%>

<%
User user = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Profile</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-md-6">

<div class="card">

<div class="card-header bg-success text-white">

<h3>My Profile</h3>

</div>

<div class="card-body">

<form action="users" method="post">

<input type="hidden"
name="action"
value="update">

<input type="hidden"
name="id"
value="<%=user.getId()%>"><div class="mb-3">

<label>Name</label>

<input type="text"
name="name"
class="form-control"
value="<%=user.getName()%>"
required>

</div>

<div class="mb-3">

<label>Email</label>

<input type="email"
name="email"
class="form-control"
value="<%=user.getEmail()%>"
required>

</div>

<div class="mb-3">

<label>Mobile</label>

<input type="text"
name="mobile"
class="form-control"
value="<%=user.getMobile()%>"
required>

</div><div class="mb-3">

<label>Role</label>

<input type="text"
class="form-control"
value="<%=user.getRole()%>"
readonly>

</div>

<div class="mb-3">

<label>Status</label>

<input type="text"
class="form-control"
value="<%=user.getStatus()%>"
readonly>

</div><div class="d-grid">

<button class="btn btn-success">

Update Profile

</button>

</div>

<a href="user-dashboard.jsp"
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