<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.text.SimpleDateFormat, com.pms.model.User, com.pms.util.Html" %>
<%
    request.setAttribute("pageTitle", "Manage Users");
    request.setAttribute("navActive", "users");
%>
<%@ include file="/WEB-INF/views/header.jsp" %>
<%
    @SuppressWarnings("unchecked")
    List<User> users = (List<User>) request.getAttribute("users");
    SimpleDateFormat fmt = new SimpleDateFormat("dd MMM yyyy");
%>
<div class="mb-3">
  <h3 class="fw-bold mb-0">Manage Users</h3>
  <span class="text-muted"><%= users.size() %> registered user(s). Set a status and send a message; the user sees it on their dashboard.</span>
</div>

<% if (request.getAttribute("flashMsg") != null) { %>
  <div class="alert alert-<%= Html.esc(request.getAttribute("flashType")) %> alert-dismissible fade show" role="alert">
    <%= Html.esc(request.getAttribute("flashMsg")) %>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  </div>
<% } %>

<div class="card border-0 shadow-sm">
  <div class="table-responsive">
    <table class="table table-hover align-middle mb-0">
      <thead class="table-light">
        <tr><th>User</th><th>Registered</th><th class="text-center">Products</th><th>Status</th>
            <th>Update status &amp; message</th><th class="text-end">Delete</th></tr>
      </thead>
      <tbody>
      <% if (users.isEmpty()) { %>
        <tr><td colspan="6" class="text-center text-muted py-5"><i class="bi bi-people display-6 d-block mb-2"></i>No users have registered yet.</td></tr>
      <% } for (User u : users) {
           String badge = "ACTIVE".equals(u.getStatus()) ? "text-bg-success"
                        : "PENDING".equals(u.getStatus()) ? "text-bg-warning" : "text-bg-danger"; %>
        <tr>
          <td><div class="fw-medium"><%= Html.esc(u.getFullName()) %></div>
              <small class="text-muted"><%= Html.esc(u.getEmail()) %></small></td>
          <td><%= u.getCreatedAt() == null ? "" : fmt.format(u.getCreatedAt()) %></td>
          <td class="text-center"><%= u.getProductCount() %></td>
          <td><span class="badge <%= badge %>"><%= Html.esc(u.getStatus()) %></span></td>
          <td style="min-width:380px">
            <form method="post" action="<%= ctx %>/admin/users" class="d-flex gap-2">
              <input type="hidden" name="action" value="status">
              <input type="hidden" name="id" value="<%= u.getId() %>">
              <select name="status" class="form-select form-select-sm" style="max-width:120px">
                <option value="ACTIVE"  <%= "ACTIVE".equals(u.getStatus())  ? "selected" : "" %>>Active</option>
               
              </select>
              <input type="text" name="message" class="form-control form-control-sm" maxlength="255"
                     placeholder="Message to user (optional)" value="<%= Html.esc(u.getStatusMessage()) %>">
              <button class="btn btn-sm btn-primary" type="submit"><i class="bi bi-send"></i></button>
            </form>
          </td>
          <td class="text-end">
            <form method="post" action="<%= ctx %>/admin/users" class="d-inline"
                  onsubmit="return confirm('Delete this user? Their products will be kept.');">
              <input type="hidden" name="action" value="delete">
              <input type="hidden" name="id" value="<%= u.getId() %>">
              <button class="btn btn-sm btn-outline-danger" type="submit"><i class="bi bi-trash"></i></button>
            </form>
          </td>
        </tr>
      <% } %>
      </tbody>
    </table>
  </div>
</div>
<%@ include file="/WEB-INF/views/footer.jsp" %>
