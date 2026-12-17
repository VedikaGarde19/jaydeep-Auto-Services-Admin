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
import com.model.ServiceMasterDao;
import com.model.VehicleDao;
import com.pojo.CustomerBean;
import com.pojo.ServiceMasterBean;
import com.pojo.vehicleBean;

@WebServlet("/LoadAddBillServlet")
public class LoadAddBillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public LoadAddBillServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        CustomerDao cdao = new CustomerDao();
        VehicleDao vdao = new VehicleDao();
        ServiceMasterDao sdao = new ServiceMasterDao();

        ArrayList<CustomerBean> customerList = cdao.getAllCustomers();
        ArrayList<vehicleBean> vehicleList = vdao.getAllVehicles();
        ArrayList<ServiceMasterBean> serviceList = sdao.getAllServices();

        request.setAttribute("customerList", customerList);
        request.setAttribute("vehicleList", vehicleList);
        request.setAttribute("serviceList", serviceList);

        // Success / Error Message
        String msg = request.getParameter("msg");
        request.setAttribute("msg", msg);

        RequestDispatcher rd = request.getRequestDispatcher("addBill.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}