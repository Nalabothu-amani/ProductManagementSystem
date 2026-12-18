package com.demo.controller;

import java.io.IOException;
import java.util.List;

import com.demo.dao.UserDAO;
import com.demo.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/users")
public class UserServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {

        userDAO = new UserDAO();

    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {

            action = "list";

        }

        switch (action) {

        case "edit":

            editUser(request, response);

            break;

        case "delete":

            deleteUser(request, response);

            break;

        default:

            listUsers(request, response);

            break;

        }

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("update".equals(action)) {

            updateUser(request, response);

        } else if ("changePassword".equals(action)) {

            changePassword(request, response);

        }

    }    // ===========================
    // LIST USERS
    // ===========================

    private void listUsers(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<User> users = userDAO.getAllUsers();

        request.setAttribute("users", users);

        request.getRequestDispatcher("user-list.jsp")
                .forward(request, response);

    }

    // ===========================
    // EDIT USER
    // ===========================

    private void editUser(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        User user = userDAO.getUserById(id);

        request.setAttribute("user", user);

        request.getRequestDispatcher("profile.jsp")
                .forward(request, response);

    }    // ===========================
    // UPDATE USER
    // ===========================

    private void updateUser(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        User user = new User();

        user.setId(Integer.parseInt(request.getParameter("id")));
        user.setName(request.getParameter("name"));
        user.setEmail(request.getParameter("email"));
        user.setMobile(request.getParameter("mobile"));
        user.setRole("User");
        user.setStatus("ACTIVE");

        userDAO.updateUser(user);

        response.sendRedirect("users");

    }

    // ===========================
    // DELETE USER
    // ===========================

    private void deleteUser(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        userDAO.deleteUser(id);

        response.sendRedirect("users");

    }    // ===========================
    // CHANGE PASSWORD
    // ===========================

    private void changePassword(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException, ServletException {

        int id = Integer.parseInt(request.getParameter("id"));

        String newPassword = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (!newPassword.equals(confirmPassword)) {

            request.setAttribute("error", "Passwords do not match.");

            request.getRequestDispatcher("change-password.jsp")
                   .forward(request, response);

            return;
        }

        userDAO.changePassword(id, newPassword);

        response.sendRedirect("profile.jsp");

        response.sendRedirect("profile.jsp");

    }

}