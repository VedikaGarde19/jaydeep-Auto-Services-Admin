package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.VehicleDao;
import com.pojo.vehicleBean;

@WebServlet("/AddVehicleServlet")
public class AddVehicleServlet extends HttpServlet
{
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        try
        {
            int customer_id = Integer.parseInt(request.getParameter("customer_id"));

            String vehicle_no = request.getParameter("vehicle_no").toUpperCase();
            String vehicle_name = request.getParameter("vehicle_name");
            String company = request.getParameter("company");
            String model = request.getParameter("model");

            vehicleBean vb = new vehicleBean();

            vb.setCustomer_id(customer_id);
            vb.setVehicle_no(vehicle_no);
            vb.setVehicle_name(vehicle_name);
            vb.setCompany(company);
            vb.setModel(model);

            VehicleDao vd = new VehicleDao();

            boolean status = vd.addVehicle(vb);

            if(status)
            {
                response.sendRedirect("addVehicle.jsp?msg=success");
            }
            else
            {
                response.sendRedirect("addVehicle.jsp?msg=error");
            }
        }
        catch(Exception e)
        {
            e.printStackTrace();
            response.sendRedirect("addVehicle.jsp?msg=error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        doPost(request, response);
    }
}