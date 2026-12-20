
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.pms.model.Product, com.pms.dao.ProductDAO, com.pms.util.Html" %>

<%
    request.setAttribute("pageTitle", "Products");
    request.setAttribute("navActive", "products");
%>

<%@ include file="/WEB-INF/views/header.jsp" %>

<%
    @SuppressWarnings("unchecked")
    List<Product> products = (List<Product>) request.getAttribute("products");

    @SuppressWarnings("unchecked")
    List<String> categories = (List<String>) request.getAttribute("categories");

    String keyword = (String) request.getAttribute("keyword");
    String selectedCategory = (String) request.getAttribute("selectedCategory");
%>

<div class="d-flex justify-content-between align-items-center mb-3">
    <div>
        <h3 class="fw-bold mb-0">
            <%= isAdmin ? "All Products" : "Products" %>
        </h3>
        <span class="text-muted">
            <%= products.size() %> product(s) found
            <%= isAdmin ? "" : " · Browse all available products" %>
        </span>
    </div>

    <a href="<%= ctx %>/products?action=new" class="btn btn-primary">
    <i class="bi bi-plus-lg me-1"></i>Add Product
	</a>
</div>

<% if (request.getAttribute("flashMsg") != null) { %>
    <div class="alert alert-<%= Html.esc(request.getAttribute("flashType")) %> alert-dismissible fade show" role="alert">
        <%= Html.esc(request.getAttribute("flashMsg")) %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
<% } %>

<div class="card border-0 shadow-sm mb-3">
    <div class="card-body">
        <form method="get" action="<%= ctx %>/products" class="row g-2">

            <div class="col-md-5">
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="bi bi-search"></i>
                    </span>
                    <input type="text" name="keyword" class="form-control"
                           placeholder="Search by name or description"
                           value="<%= Html.esc(keyword) %>">
                </div>
            </div>

            <div class="col-md-4">
                <select name="category" class="form-select">
                    <option value="">All categories</option>
                    <% for (String c : categories) { %>
                        <option value="<%= Html.esc(c) %>"
                            <%= c.equals(selectedCategory) ? "selected" : "" %>>
                            <%= Html.esc(c) %>
                        </option>
                    <% } %>
                </select>
            </div>

            <div class="col-md-3 d-flex gap-2">
                <button class="btn btn-dark flex-fill" type="submit">Filter</button>
                <a class="btn btn-outline-secondary flex-fill"
                   href="<%= ctx %>/products">Reset</a>
            </div>

        </form>
    </div>
</div>

<div class="card border-0 shadow-sm">
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">

            <thead class="table-light">
                <tr>
                    <th>#</th>
                    <th>Product</th>
                    <th>Category</th>
                    <th>Added by</th>
                    <th class="text-end">Price</th>
                    <th class="text-center">Stock</th>
                    <th class="text-end">Actions</th>
                </tr>
            </thead>

            <tbody>

                <% if (products.isEmpty()) { %>
                    <tr>
                        <td colspan="7" class="text-center text-muted py-5">
                            <i class="bi bi-inbox display-6 d-block mb-2"></i>
                            No products found.
                        </td>
                    </tr>
                <% } %>

                <% for (Product p : products) { %>
                    <tr>

                        <td class="text-muted"><%= p.getId() %></td>

                        <td>
                            <div class="fw-medium">
                                <%= Html.esc(p.getName()) %>
                            </div>
                            <small class="text-muted">
                                <%= Html.esc(p.getDescription()) %>
                            </small>
                        </td>

                        <td>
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

                        <td class="text-center">
                            <% if (p.getQuantity() == 0) { %>
                                <span class="badge text-bg-danger">Out of stock</span>
                            <% } else if (p.getQuantity() <= ProductDAO.LOW_STOCK_LIMIT) { %>
                                <span class="badge text-bg-warning">
                                    <%= p.getQuantity() %> · Low
                                </span>
                            <% } else { %>
                                <span class="badge text-bg-success">
                                    <%= p.getQuantity() %>
                                </span>
                            <% } %>
                        </td>

                        <td class="text-end text-nowrap">

                            <% if (isAdmin) { %>

                                <a class="btn btn-sm btn-outline-primary"
                                   title="Edit"
                                   href="<%= ctx %>/products?action=edit&id=<%= p.getId() %>">
                                    <i class="bi bi-pencil-square"></i>
                                </a>

                                <form method="post"
                                      action="<%= ctx %>/products"
                                      class="d-inline"
                                      onsubmit="return confirm('Delete this product permanently?');">

                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%= p.getId() %>">

                                    <button class="btn btn-sm btn-outline-danger"
                                            title="Delete" type="submit">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </form>

                            <% } else { %>

                                <span class="text-muted small">
                                    <i class="bi bi-eye"></i> View only
                                </span>

                            <% } %>

                        </td>

                    </tr>
                <% } %>

            </tbody>
        </table>
    </div>
</div>

<%@ include file="/WEB-INF/views/footer.jsp" %>
