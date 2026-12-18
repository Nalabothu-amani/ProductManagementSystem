package com.demo.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.demo.dao.UserDAO;
import com.demo.model.User;


@WebServlet("/auth")
public class AuthServlet extends HttpServlet {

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


        if ("logout".equals(action)) {


            HttpSession session = request.getSession(false);


            if(session != null) {

                session.invalidate();

            }


            response.sendRedirect(request.getContextPath()+"/login.jsp");


        }else {


            response.sendRedirect("login.jsp");

        }

    }



    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("login".equals(action)) {

            login(request, response);

        } else if ("register".equals(action)) {

            register(request, response);

        }
    }


    private void login(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = userDAO.loginUser(email, password);

        System.out.println("User = " + user);

        if (user != null) {

            System.out.println("Role = " + user.getRole());

            HttpSession session = request.getSession();

            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("userName", user.getName());
            session.setAttribute("role", user.getRole());

            if ("ADMIN".equalsIgnoreCase(user.getRole())) {

                response.sendRedirect(request.getContextPath() + "/admin-dashboard.jsp");

            } else {

                response.sendRedirect(request.getContextPath() + "/user-dashboard.jsp");

            }

        } else {

            request.setAttribute("error", "Invalid Email or Password");
            request.getRequestDispatcher("/login.jsp").forward(request, response);

        }
    }




    private void register(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {



        User user=new User();


        user.setName(request.getParameter("name"));

        user.setEmail(request.getParameter("email"));

        user.setMobile(request.getParameter("mobile"));

        user.setPassword(request.getParameter("password"));

        user.setRole("USER");

        user.setStatus("ACTIVE");



        boolean result=userDAO.registerUser(user);



        if(result) {


            request.setAttribute("success",
                    "Registration Successful. Please Login");


            request.getRequestDispatcher("login.jsp")
            .forward(request,response);



        }
        else {


            request.setAttribute("error",
                    "Registration Failed");


            request.getRequestDispatcher("register.jsp")
            .forward(request,response);


        }


    }


}