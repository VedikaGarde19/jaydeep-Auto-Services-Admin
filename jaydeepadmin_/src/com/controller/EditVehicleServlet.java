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
import com.model.VehicleDao;
import com.pojo.CustomerBean;
import com.pojo.vehicleBean;

@WebServlet("/EditVehicleServlet")
public class EditVehicleServlet extends HttpServlet
{
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException
    {
        int vehicle_id = Integer.parseInt(request.getParameter("vehicle_id"));

        VehicleDao vd = new VehicleDao();
        vehicleBean vb = vd.getVehicleById(vehicle_id);

        // Customer List
        CustomerDao cd = new CustomerDao();
        ArrayList<CustomerBean> customerList = cd.getAllCustomers();

        request.setAttribute("vehicle", vb);
        request.setAttribute("customerList", customerList);

        RequestDispatcher rd = request.getRequestDispatcher("editVehicle.jsp");
        rd.forward(request, response);
    }
}