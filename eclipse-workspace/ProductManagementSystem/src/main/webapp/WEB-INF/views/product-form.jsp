
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.pms.model.Product, com.pms.util.Html" %>

<%
    Product product = (Product) request.getAttribute("product");

    if (product == null) {
        product = new Product();
    }

    boolean editing = product.getId() > 0;

    request.setAttribute("pageTitle", editing ? "Edit Product" : "Add Product");
    request.setAttribute("navActive", editing ? "products" : "add");
%>

<%@ include file="/WEB-INF/views/header.jsp" %>

<%
    @SuppressWarnings("unchecked")
    List<String> errors = (List<String>) request.getAttribute("errors");

    @SuppressWarnings("unchecked")
    List<String> categories = (List<String>) request.getAttribute("categories");

    if (categories == null) {
        categories = new ArrayList<>();
    }
%>

<div class="row justify-content-center">

    <div class="col-lg-8">

        <div class="d-flex align-items-center mb-3">

            <a href="<%= ctx %>/products" class="btn btn-light border me-3">
                <i class="bi bi-arrow-left"></i>
            </a>

            <h3 class="fw-bold mb-0">
                <%= editing ? "Edit Product" : "Add New Product" %>
            </h3>

        </div>

        <% if (!editing) { %>
            <div class="alert alert-info">
                <i class="bi bi-info-circle me-1"></i>
                Enter the product details below to add a new product.
            </div>
        <% } %>

        <% if (errors != null && !errors.isEmpty()) { %>

            <div class="alert alert-danger">

                <div class="fw-semibold mb-1">
                    <i class="bi bi-exclamation-triangle me-1"></i>
                    Please fix the following:
                </div>

                <ul class="mb-0">
                    <% for (String e : errors) { %>
                        <li><%= Html.esc(e) %></li>
                    <% } %>
                </ul>

            </div>

        <% } %>

        <div class="card border-0 shadow-sm">

            <div class="card-body p-4">

                <form method="post" action="<%= ctx %>/products">

                    <input type="hidden" name="action" value="save">

                    <input type="hidden" name="id"
                           value="<%= editing ? String.valueOf(product.getId()) : "" %>">

                    <div class="row g-3">

                        <!-- Product Name -->
                        <div class="col-md-8">

                            <label class="form-label" for="name">
                                Product Name <span class="text-danger">*</span>
                            </label>

                            <input type="text"
                                   class="form-control"
                                   id="name"
                                   name="name"
                                   maxlength="100"
                                   required
                                   value="<%= Html.esc(product.getName()) %>">

                        </div>

                        <!-- Category -->
                        <div class="col-md-4">

                            <label class="form-label" for="category">
                                Category <span class="text-danger">*</span>
                            </label>

                            <input type="text"
                                   class="form-control"
                                   id="category"
                                   name="category"
                                   maxlength="50"
                                   list="categoryList"
                                   required
                                   value="<%= Html.esc(product.getCategory()) %>">

                            <datalist id="categoryList">
                                <% for (String c : categories) { %>
                                    <option value="<%= Html.esc(c) %>">
                                <% } %>
                            </datalist>

                        </div>

                        <!-- Price -->
                        <div class="col-md-6">

                            <label class="form-label" for="price">
                                Price (&#8377;) <span class="text-danger">*</span>
                            </label>

                            <input type="number"
                                   class="form-control"
                                   id="price"
                                   name="price"
                                   step="0.01"
                                   min="0"
                                   required
                                   value="<%= product.getPrice() == null ? "" : product.getPrice().toPlainString() %>">

                        </div>

                        <!-- Quantity -->
                        <div class="col-md-6">

                            <label class="form-label" for="quantity">
                                Quantity in Stock <span class="text-danger">*</span>
                            </label>

                            <input type="number"
                                   class="form-control"
                                   id="quantity"
                                   name="quantity"
                                   step="1"
                                   min="0"
                                   required
                                   value="<%= editing || product.getQuantity() > 0 ? String.valueOf(product.getQuantity()) : "" %>">

                        </div>

                        <!-- Description -->
                        <div class="col-12">

                            <label class="form-label" for="description">
                                Description
                            </label>

                            <textarea class="form-control"
                                      id="description"
                                      name="description"
                                      rows="4"
                                      maxlength="500"><%= Html.esc(product.getDescription()) %></textarea>

                        </div>

                    </div>

                    <!-- Buttons -->
                    <div class="mt-4 d-flex gap-2">

                        <button type="submit" class="btn btn-primary px-4">

                            <i class="bi bi-check-lg me-1"></i>

                            <%= editing ? "Update Product" : "Save Product" %>

                        </button>

                        <a href="<%= ctx %>/products"
                           class="btn btn-outline-secondary">
                            Cancel
                        </a>

                    </div>

                </form>

            </div>

        </div>

    </div>

</div>

<%@ include file="/WEB-INF/views/footer.jsp" %>
