<%@ page import="com.pms.model.User, com.pms.util.Html" %>
<%
    String ctx = request.getContextPath();
    User currentUser = (User) session.getAttribute("user");
    boolean isAdmin = currentUser != null && currentUser.isAdmin();
    String navActive = (String) request.getAttribute("navActive");
    if (navActive == null) navActive = "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><%= Html.esc(request.getAttribute("pageTitle")) %> | Product Management System</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link href="<%= ctx %>/css/style.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark pms-navbar sticky-top">
  <div class="container">
    <a class="navbar-brand fw-bold" href="<%= ctx %>/dashboard">
      <i class="bi bi-box-seam-fill me-2"></i>ProductHub
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="mainNav">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link <%= "dashboard".equals(navActive) ? "active" : "" %>" href="<%= ctx %>/dashboard">
            <i class="bi bi-speedometer2 me-1"></i>Dashboard</a>
        </li>
        <li class="nav-item">
          <a class="nav-link <%= "products".equals(navActive) ? "active" : "" %>" href="<%= ctx %>/products">
            <i class="bi bi-grid-3x3-gap me-1"></i>Products</a>
        </li>
        <li class="nav-item">
          <a class="nav-link <%= "add".equals(navActive) ? "active" : "" %>" href="<%= ctx %>/products?action=new">
            <i class="bi bi-plus-circle me-1"></i>Add Product</a>
        </li>
        <% if (isAdmin) { %>
        <li class="nav-item">
          <a class="nav-link <%= "users".equals(navActive) ? "active" : "" %>" href="<%= ctx %>/admin/users">
            <i class="bi bi-people me-1"></i>Manage Users</a>
        </li>
        <% } %>
      </ul>
      <div class="d-flex align-items-center text-white">
        <span class="me-3"><i class="bi bi-person-circle me-1"></i>
          <%= currentUser == null ? "" : Html.esc(currentUser.getFullName()) %>
          <span class="badge <%= isAdmin ? "text-bg-warning" : "text-bg-light" %> ms-1"><%= isAdmin ? "Admin" : "User" %></span></span>
        <a class="btn btn-outline-light btn-sm" href="<%= ctx %>/logout">
          <i class="bi bi-box-arrow-right me-1"></i>Logout</a>
      </div>
    </div>
  </div>
</nav>
<main class="container py-4">
