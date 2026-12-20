<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ page import="com.pms.util.Html" %>
<%
    String ctx = request.getContextPath();
    Integer status = (Integer) request.getAttribute("javax.servlet.error.status_code");
    String uri = (String) request.getAttribute("javax.servlet.error.request_uri");
    Throwable root = (Throwable) request.getAttribute("javax.servlet.error.exception");
    if (root == null) root = exception;
    while (root != null && root.getCause() != null) root = root.getCause();
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Error | Product Management System</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link href="<%= ctx %>/css/style.css" rel="stylesheet">
</head>
<body class="bg-light">
  <div class="container text-center py-5">
    <i class="bi bi-emoji-frown display-1 text-danger"></i>
    <h2 class="fw-bold mt-3"><%= status != null && status == 403 ? "Access denied" : "Something went wrong" %></h2>
    <div class="alert alert-danger text-start mx-auto mt-4" style="max-width:900px">
      <div><b>Status:</b> <%= status == null ? "" : status %></div>
      <div><b>URL:</b> <%= Html.esc(uri) %></div>
      <div><b>Error:</b> <%= root == null ? "none" : Html.esc(root.toString()) %></div>
    </div>
    <a href="<%= ctx %>/dashboard" class="btn btn-primary">Back to Dashboard</a>
  </div>
</body>
</html>
