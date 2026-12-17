package com.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.BillDao;
import com.model.CustomerDao;
import com.model.VehicleDao;
import com.pojo.BillBean;
import com.pojo.BillServiceBean;
import com.pojo.CustomerBean;
import com.pojo.vehicleBean;

@WebServlet("/EditBillServlet")
public class EditBillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public EditBillServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int billId = Integer.parseInt(request.getParameter("bill_id"));

        BillDao billDao = new BillDao();

        BillBean bill = billDao.getBillById(billId);
        
        System.out.println("Bill ID = " + billId);
        System.out.println("Customer ID = " + bill.getCustomer_id());
        System.out.println("Vehicle ID = " + bill.getVehicle_id());
        System.out.println("Date = " + bill.getBill_date());
        System.out.println("Amount = " + bill.getTotal_amount());

        ArrayList<BillServiceBean> serviceList = billDao.getBillServices(billId);

        VehicleDao vehicleDao = new VehicleDao();
        
        CustomerDao customerDao = new CustomerDao();

        ArrayList<CustomerBean> customerList = customerDao.getAllCustomers();

        ArrayList<vehicleBean> vehicleList = vehicleDao.getAllVehicles();

        request.setAttribute("bill", bill);
        request.setAttribute("serviceList", serviceList);
        request.setAttribute("vehicleList", vehicleList);
        request.setAttribute("customerList", customerList);

        RequestDispatcher rd = request.getRequestDispatcher("editBill.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }

}