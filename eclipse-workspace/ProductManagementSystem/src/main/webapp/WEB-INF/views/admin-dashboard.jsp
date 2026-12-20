
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.math.BigDecimal, com.pms.model.*, com.pms.util.Html" %>

<%
    request.setAttribute("pageTitle", "Admin Dashboard");
    request.setAttribute("navActive", "dashboard");
%>

<%@ include file="/WEB-INF/views/header.jsp" %>

<%
    @SuppressWarnings("unchecked")
    Map<String, Object> stats = (Map<String, Object>) request.getAttribute("stats");

    @SuppressWarnings("unchecked")
    Map<String, Integer> userStats = (Map<String, Integer>) request.getAttribute("userStats");

    @SuppressWarnings("unchecked")
    List<Product> recent = (List<Product>) request.getAttribute("recent");

    @SuppressWarnings("unchecked")
    List<Product> lowStock = (List<Product>) request.getAttribute("lowStock");
%>

<div class="d-flex justify-content-between align-items-center mb-4">

    <div>
        <h3 class="fw-bold mb-0">Admin Dashboard</h3>
        <span class="text-muted">Products and users at a glance</span>
    </div>

    <div class="d-flex gap-2">
        <a href="<%= ctx %>/admin/users" class="btn btn-outline-primary">
            <i class="bi bi-people me-1"></i>Manage Users
        </a>

        <a href="<%= ctx %>/products?action=new" class="btn btn-primary">
            <i class="bi bi-plus-lg me-1"></i>Add Product
        </a>
    </div>

</div>

<!-- Product Statistics -->
<div class="row g-3 mb-3">

    <div class="col-sm-6 col-lg-3">
        <div class="card stat-card border-0 shadow-sm">
            <div class="card-body d-flex align-items-center">
                <div class="stat-icon bg-primary-subtle text-primary">
                    <i class="bi bi-box-seam"></i>
                </div>
                <div class="ms-3">
                    <div class="stat-label">Total Products</div>
                    <div class="stat-value"><%= stats.get("total") %></div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-sm-6 col-lg-3">
        <div class="card stat-card border-0 shadow-sm">
            <div class="card-body d-flex align-items-center">
                <div class="stat-icon bg-success-subtle text-success">
                    <i class="bi bi-boxes"></i>
                </div>
                <div class="ms-3">
                    <div class="stat-label">Units in Stock</div>
                    <div class="stat-value"><%= stats.get("units") %></div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-sm-6 col-lg-3">
        <div class="card stat-card border-0 shadow-sm">
            <div class="card-body d-flex align-items-center">
                <div class="stat-icon bg-warning-subtle text-warning">
                    <i class="bi bi-currency-rupee"></i>
                </div>
                <div class="ms-3">
                    <div class="stat-label">Inventory Value</div>
                    <div class="stat-value">
                        &#8377;<%= String.format("%,.2f", (BigDecimal) stats.get("value")) %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-sm-6 col-lg-3">
        <div class="card stat-card border-0 shadow-sm">
            <div class="card-body d-flex align-items-center">
                <div class="stat-icon bg-danger-subtle text-danger">
                    <i class="bi bi-exclamation-triangle"></i>
                </div>
                <div class="ms-3">
                    <div class="stat-label">Low Stock Items</div>
                    <div class="stat-value"><%= stats.get("low") %></div>
                </div>
            </div>
        </div>
    </div>

</div>

<!-- User Statistics -->
<div class="row g-3 mb-4">

    <div class="col-sm-6 col-lg-4">
        <div class="card stat-card border-0 shadow-sm">
            <div class="card-body d-flex align-items-center">
                <div class="stat-icon bg-info-subtle text-info">
                    <i class="bi bi-people"></i>
                </div>
                <div class="ms-3">
                    <div class="stat-label">Registered Users</div>
                    <div class="stat-value"><%= userStats.get("total") %></div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-sm-6 col-lg-4">
        <div class="card stat-card border-0 shadow-sm">
            <div class="card-body d-flex align-items-center">
                <div class="stat-icon bg-success-subtle text-success">
                    <i class="bi bi-person-check"></i>
                </div>
                <div class="ms-3">
                    <div class="stat-label">Active Users</div>
                    <div class="stat-value"><%= userStats.get("active") %></div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-sm-6 col-lg-4">
        <div class="card stat-card border-0 shadow-sm">
            <div class="card-body d-flex align-items-center">
                <div class="stat-icon bg-danger-subtle text-danger">
                    <i class="bi bi-person-slash"></i>
                </div>
                <div class="ms-3">
                    <div class="stat-label">Blocked Users</div>
                    <div class="stat-value"><%= userStats.get("blocked") %></div>
                </div>
            </div>
        </div>
    </div>

</div>

<!-- Recently Added Products and Low Stock -->
<div class="row g-4">

    <div class="col-lg-7">

        <div class="card border-0 shadow-sm h-100">

            <div class="card-header bg-white fw-semibold d-flex justify-content-between">
                <span>
                    <i class="bi bi-clock-history me-1"></i>
                    Recently Added Products
                </span>

                <a href="<%= ctx %>/products" class="small text-decoration-none">
                    Manage all
                </a>
            </div>

            <div class="table-responsive">

                <table class="table table-hover align-middle mb-0">

                    <thead class="table-light">
                        <tr>
                            <th>Name</th>
                            <th>Added by</th>
                            <th class="text-end">Price</th>
                            <th class="text-end">Qty</th>
                        </tr>
                    </thead>

                    <tbody>

                        <% if (recent.isEmpty()) { %>
                            <tr>
                                <td colspan="4" class="text-center text-muted py-4">
                                    No products yet.
                                </td>
                            </tr>
                        <% } %>

                        <% for (Product p : recent) { %>
                            <tr>

                                <td>
                                    <div class="fw-medium">
                                        <%= Html.esc(p.getName()) %>
                                    </div>

                                    <span class="badge text-bg-light border">
                                        <%= Html.esc(p.getCategory()) %>
                                    </span>
                                </td>

                                <td>
                                    <%= p.getOwnerName() == null ? "&mdash;" : Html.esc(p.getOwnerName()) %>
                                </td>

                                <td class="text-end">
                                    &#8377;<%= String.format("%,.2f", p.getPrice()) %>
                                </td>

                                <td class="text-end">
                                    <%= p.getQuantity() %>
                                </td>

                            </tr>
                        <% } %>

                    </tbody>

                </table>

            </div>
        </div>

    </div>

    <div class="col-lg-5">

        <div class="card border-0 shadow-sm">

            <div class="card-header bg-white fw-semibold">
                <i class="bi bi-exclamation-octagon text-danger me-1"></i>
                Low Stock Alerts
            </div>

            <ul class="list-group list-group-flush">

                <% if (lowStock.isEmpty()) { %>
                    <li class="list-group-item text-muted text-center py-3">
                        All products are well stocked.
                    </li>
                <% } %>

                <% for (Product p : lowStock) { %>

                    <li class="list-group-item d-flex justify-content-between align-items-center">

                        <div>
                            <div class="fw-medium">
                                <%= Html.esc(p.getName()) %>
                            </div>

                            <small class="text-muted">
                                <%= Html.esc(p.getCategory()) %>
                            </small>
                        </div>

                        <span class="badge <%= p.getQuantity() == 0 ? "text-bg-danger" : "text-bg-warning" %> rounded-pill">
                            <%= p.getQuantity() == 0 ? "Out of stock" : p.getQuantity() + " left" %>
                        </span>

                    </li>

                <% } %>

            </ul>

        </div>

    </div>

</div>

<%@ include file="/WEB-INF/views/footer.jsp" %>
