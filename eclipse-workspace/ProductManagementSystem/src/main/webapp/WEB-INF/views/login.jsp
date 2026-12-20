<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.pms.util.Html" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Login | Product Management System</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link href="<%= ctx %>/css/style.css" rel="stylesheet">
</head>
<body class="login-page">
  <div class="container">
    <div class="row justify-content-center align-items-center min-vh-100">
      <div class="col-md-10 col-lg-8">
        <div class="card login-card border-0 overflow-hidden">
          <div class="row g-0">
            <div class="col-md-5 login-side d-flex flex-column justify-content-center text-white p-4">
              <i class="bi bi-box-seam-fill display-3 mb-3"></i>
              <h3 class="fw-bold">ProductHub</h3>
              <p class="mb-0 opacity-75">Manage your products, stock and categories in one simple place.</p>
            </div>
            <div class="col-md-7 bg-white p-4 p-lg-5">
              <h4 class="fw-bold mb-1">Welcome back</h4>
              <p class="text-muted mb-4">Sign in to continue</p>

              <% if ("1".equals(request.getParameter("registered"))) { %>
                <div class="alert alert-success py-2"><i class="bi bi-check-circle me-1"></i>
                  Registration successful! You can now log in to your account.</div>
              <% } %>
              <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger py-2"><i class="bi bi-exclamation-triangle me-1"></i>
                  <%= Html.esc(request.getAttribute("error")) %></div>
              <% } %>

              <form method="post" action="<%= ctx %>/login" autocomplete="off">
                <div class="mb-3">
                  <label class="form-label" for="email">Email</label>
                  <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                    <input type="email" class="form-control" id="email" name="email"
                           value="<%= Html.esc(request.getAttribute("email")) %>" required autofocus>
                  </div>
                </div>
                <div class="mb-4">
                  <label class="form-label" for="password">Password</label>
                  <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-lock"></i></span>
                    <input type="password" class="form-control" id="password" name="password" required>
                  </div>
                </div>
                <button type="submit" class="btn btn-primary w-100 py-2">Login</button>
              </form>
              <p class="text-center text-muted mt-4 mb-0">New user?
                <a href="<%= ctx %>/register" class="fw-semibold text-decoration-none">Create an account</a></p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</body>
</html>
