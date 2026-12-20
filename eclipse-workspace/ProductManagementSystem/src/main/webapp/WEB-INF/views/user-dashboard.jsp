
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.math.BigDecimal, com.pms.model.*, com.pms.util.Html" %>

<%
    request.setAttribute("pageTitle", "My Dashboard");
    request.setAttribute("navActive", "dashboard");
%>

<%@ include file="/WEB-INF/views/header.jsp" %>

<%
    @SuppressWarnings("unchecked")
    Map<String, Object> stats =
        (Map<String, Object>) request.getAttribute("stats");

    @SuppressWarnings("unchecked")
    List<Product> recent =
        (List<Product>) request.getAttribute("recent");

    @SuppressWarnings("unchecked")
    List<Product> lowStock =
        (List<Product>) request.getAttribute("lowStock");

    String note = currentUser.getStatusMessage();
%>

<!-- Dashboard Header -->
<div class="d-flex justify-content-between align-items-center mb-4">

    <div>
        <h3 class="fw-bold mb-0">
            Hello, <%= Html.esc(currentUser.getFullName()) %>
        </h3>
        <span class="text-muted">
            Your products and account status
        </span>
    </div>

    <!-- Only Browse Products button for users -->
    <div class="d-flex gap-2">
        <a href="<%= ctx %>/products"
           class="btn btn-outline-primary">
            <i class="bi bi-grid-3x3-gap me-1"></i>
            Browse Products
        </a>
    </div>

</div>

<!-- Account Status -->
<div class="card border-0 shadow-sm mb-4">
    <div class="card-body d-flex flex-wrap align-items-center gap-3">

        <div class="stat-icon bg-success-subtle text-success">
            <i class="bi bi-patch-check"></i>
        </div>

        <div class="flex-grow-1">
            <div class="stat-label">Account status</div>
            <div>
                <span class="badge text-bg-success fs-6">
                    Active
                </span>
            </div>
        </div>

        <% if (note != null && !note.isEmpty()) { %>
            <div class="alert alert-info mb-0 py-2 flex-grow-1">
                <i class="bi bi-chat-left-text me-1"></i>
                <b>Message from admin:</b>
                <%= Html.esc(note) %>
            </div>
        <% } %>

    </div>
</div>

<!-- Dashboard Statistics -->
<div class="row g-3 mb-4">

    <div class="col-sm-6 col-lg-3">
        <div class="card stat-card border-0 shadow-sm">
            <div class="card-body d-flex align-items-center">
                <div class="stat-icon bg-primary-subtle text-primary">
                    <i class="bi bi-box-seam"></i>
                </div>
                <div class="ms-3">
                    <div class="stat-label">My Products</div>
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
                    <div class="stat-label">My Stock Value</div>
                    <div class="stat-value">
                        &#8377;<%= String.format("%,.2f",
                            (BigDecimal) stats.get("value")) %>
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

<!-- Recent Products and Low Stock -->
<div class="row g-4">

    <div class="col-lg-7">
        <div class="card border-0 shadow-sm h-100">

            <div class="card-header bg-white fw-semibold">
                <i class="bi bi-clock-history me-1"></i>
                My Recent Products
            </div>

            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">

                    <thead class="table-light">
                        <tr>
                            <th>Name</th>
                            <th>Category</th>
                            <th class="text-end">Price</th>
                            <th class="text-end">Qty</th>
                            <th></th>
                        </tr>
                    </thead>

                    <tbody>

                    <% if (recent.isEmpty()) { %>
                        <tr>
                            <td colspan="5"
                                class="text-center text-muted py-4">
                                You have not added any products yet.
                            </td>
                        </tr>
                    <% } %>

                    <% for (Product p : recent) { %>
                        <tr>
                            <td class="fw-medium">
                                <%= Html.esc(p.getName()) %>
                            </td>

                            <td>
                                <span class="badge text-bg-light border">
                                    <%= Html.esc(p.getCategory()) %>
                                </span>
                            </td>

                            <td class="text-end">
                                &#8377;<%= String.format("%,.2f",
                                    p.getPrice()) %>
                            </td>

                            <td class="text-end">
                                <%= p.getQuantity() %>
                            </td>

                            <td class="text-end">
                                <a class="btn btn-sm btn-outline-primary"
                                   href="<%= ctx %>/products?action=edit&id=<%= p.getId() %>">
                                    <i class="bi bi-pencil-square"></i>
                                </a>
                            </td>
                        </tr>
                    <% } %>

                    </tbody>
                </table>
            </div>

        </div>
    </div>

    <div class="col-lg-5">
        <div class="card border-0 shadow-sm h-100">

            <div class="card-header bg-white fw-semibold">
                <i class="bi bi-exclamation-octagon text-danger me-1"></i>
                My Low Stock Alerts
            </div>

            <ul class="list-group list-group-flush">

                <% if (lowStock.isEmpty()) { %>
                    <li class="list-group-item text-muted text-center py-4">
                        Nothing is running low.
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

                        <span class="badge <%= p.getQuantity() == 0
                            ? "text-bg-danger"
                            : "text-bg-warning" %> rounded-pill">

                            <%= p.getQuantity() == 0
                                ? "Out of stock"
                                : p.getQuantity() + " left" %>

                        </span>

                    </li>
                <% } %>

            </ul>

        </div>
    </div>

</div>

<%@ include file="/WEB-INF/views/footer.jsp" %>
