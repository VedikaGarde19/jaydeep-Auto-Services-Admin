package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.VehicleDao;

@WebServlet("/DeleteVehicleServlet")
public class DeleteVehicleServlet extends HttpServlet
{
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException
    {

        int vehicle_id =
                Integer.parseInt(request.getParameter("vehicle_id"));

        System.out.println("Vehicle ID = " + vehicle_id);

        VehicleDao vd = new VehicleDao();

        boolean status = vd.deleteVehicle(vehicle_id);

        if(status)
        {
            response.sendRedirect("ViewVehicleServlet");
        }
        else
        {
            response.sendRedirect("viewVehicle.jsp?error=Delete Failed");
        }

    }

}