package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.VehicleDao;
import com.pojo.vehicleBean;

@WebServlet("/UpdateVehicleServlet")
public class UpdateVehicleServlet extends HttpServlet
{
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException
    {

        vehicleBean vb = new vehicleBean();

        vb.setVehicle_id(Integer.parseInt(request.getParameter("vehicle_id")));
        vb.setCustomer_id(Integer.parseInt(request.getParameter("customer_id")));
        vb.setVehicle_no(request.getParameter("vehicle_no").toUpperCase());
        vb.setVehicle_name(request.getParameter("vehicle_name"));
        vb.setCompany(request.getParameter("company"));
        vb.setModel(request.getParameter("model"));

        VehicleDao vd = new VehicleDao();

        boolean status = vd.updateVehicle(vb);

        if(status)
        {
            response.sendRedirect("ViewVehicleServlet");
        }
        else
        {
            response.sendRedirect("editVehicle.jsp?error=Update Failed");
        }
    }
}