package com.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.CustomerDao;
import com.pojo.CustomerBean;

@WebServlet("/LoadAddVehicleServlet")
public class LoadAddVehicleServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        CustomerDao cd = new CustomerDao();

        ArrayList<CustomerBean> customerList = cd.getAllCustomers();

        request.setAttribute("customerList", customerList);

        RequestDispatcher rd = request.getRequestDispatcher("addVehicle.jsp");
        rd.forward(request, response);
    }
}