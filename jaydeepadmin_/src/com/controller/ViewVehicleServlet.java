package com.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.VehicleDao;
import com.pojo.vehicleBean;

@WebServlet("/ViewVehicleServlet")
public class ViewVehicleServlet extends HttpServlet
{
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        VehicleDao vd = new VehicleDao();

        ArrayList<vehicleBean> vehicleList = vd.getAllVehicles();

        request.setAttribute("vehicleList", vehicleList);

        RequestDispatcher rd = request.getRequestDispatcher("viewVehicle.jsp");
        rd.forward(request, response);
    }
}