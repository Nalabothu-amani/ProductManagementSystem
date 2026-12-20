<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.pms.util.Html" %>
<%
    String ctx = request.getContextPath();
    @SuppressWarnings("unchecked")
    List<String> errors = (List<String>) request.getAttribute("errors");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Register | Product Management System</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link href="<%= ctx %>/css/style.css" rel="stylesheet">
</head>
<body class="login-page">
  <div class="container">
    <div class="row justify-content-center align-items-center min-vh-100 py-4">
      <div class="col-md-8 col-lg-6">
        <div class="card login-card border-0">
          <div class="card-body p-4 p-lg-5">
            <div class="text-center mb-4">
              <i class="bi bi-person-plus-fill display-5 text-primary"></i>
              <h4 class="fw-bold mt-2 mb-1">Create your account</h4>
              <p class="text-muted mb-0">The admin will approve your account before you can log in.</p>
            </div>

            <% if (errors != null && !errors.isEmpty()) { %>
              <div class="alert alert-danger">
                <ul class="mb-0 ps-3">
                  <% for (String e : errors) { %><li><%= Html.esc(e) %></li><% } %>
                </ul>
              </div>
            <% } %>

            <form method="post" action="<%= ctx %>/register" autocomplete="off">
              <div class="mb-3">
                <label class="form-label" for="fullName">Full name</label>
                <input type="text" class="form-control" id="fullName" name="fullName" maxlength="100" required
                       value="<%= Html.esc(request.getAttribute("fullName")) %>">
              </div>
              <div class="mb-3">
                <label class="form-label" for="email">Email</label>
                <input type="email" class="form-control" id="email" name="email" maxlength="120" required
                       value="<%= Html.esc(request.getAttribute("email")) %>">
              </div>
              <div class="row g-3 mb-4">
                <div class="col-md-6">
                  <label class="form-label" for="password">Password</label>
                  <input type="password" class="form-control" id="password" name="password" minlength="6" required>
                </div>
                <div class="col-md-6">
                  <label class="form-label" for="confirm">Confirm password</label>
                  <input type="password" class="form-control" id="confirm" name="confirm" minlength="6" required>
                </div>
              </div>
              <button type="submit" class="btn btn-primary w-100 py-2">Register</button>
            </form>
            <p class="text-center text-muted mt-4 mb-0">Already registered?
              <a href="<%= ctx %>/login" class="fw-semibold text-decoration-none">Login</a></p>
          </div>
        </div>
      </div>
    </div>
  </div>
</body>
</html>
