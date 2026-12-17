package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.model.AdminDao;
import com.pojo.AdminBean;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        AdminDao dao = new AdminDao();

        AdminBean admin = dao.login(username, password);

        if (admin != null) {

            System.out.println("Login Success");

            HttpSession session = request.getSession();

            session.setAttribute("admin", admin);

            response.sendRedirect("Dashboard.jsp");

        } else {

            System.out.println("Login Failed");

            response.sendRedirect("index.jsp");
        }
    }
}