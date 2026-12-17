package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.BillDao;
import com.pojo.BillBean;
import com.pojo.BillServiceBean;
import com.model.ServiceMasterDao;

@WebServlet("/AddBillServlet")
public class AddBillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AddBillServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // Bill Details
            BillBean bb = new BillBean();

            System.out.println("Customer = " + request.getParameter("customer_id"));
            System.out.println("Vehicle = " + request.getParameter("vehicle_id"));
            System.out.println("Current KM = " + request.getParameter("current_km"));
            System.out.println("Next Service KM = " + request.getParameter("next_service_km"));
            System.out.println("Next Service Date = " + request.getParameter("next_service_date"));
            System.out.println("Labour = " + request.getParameter("labour_charge"));
            System.out.println("Total = " + request.getParameter("total_amount"));

            bb.setCustomer_id(Integer.parseInt(request.getParameter("customer_id")));
            bb.setVehicle_id(Integer.parseInt(request.getParameter("vehicle_id")));
            bb.setBill_date(request.getParameter("bill_date"));

            bb.setCurrent_km(Integer.parseInt(request.getParameter("current_km")));
            bb.setNext_service_km(Integer.parseInt(request.getParameter("next_service_km")));
            bb.setNext_service_date(request.getParameter("next_service_date"));

            bb.setLabour_charge(Double.parseDouble(request.getParameter("labour_charge")));
            bb.setTotal_amount(Double.parseDouble(request.getParameter("total_amount")));

            BillDao dao = new BillDao();
            ServiceMasterDao serviceDao = new ServiceMasterDao();

            // Insert Bill
            System.out.println("Add Bill Servlet Called");

            int billId = dao.addBill(bb);

            System.out.println("New Bill ID = " + billId);

            if (billId > 0) {

                String[] serviceNames = request.getParameterValues("service_name");
                String[] serviceCharges = request.getParameterValues("service_charge");

                if (serviceNames != null && serviceCharges != null) {

                	for (int i = 0; i < serviceNames.length; i++) {

                	    BillServiceBean bsb = new BillServiceBean();

                	    bsb.setBill_id(billId);
                	    bsb.setService_name(serviceNames[i]);
                	    bsb.setService_charge(Double.parseDouble(serviceCharges[i]));

                	    dao.addBillService(bsb);

                	    // नवीन service असेल तर service_master मध्ये save कर
                	    serviceDao.addServiceIfNotExists(serviceNames[i]);
                	}
                }

                response.sendRedirect("addBill.jsp?msg=success");

            } else {

                response.sendRedirect("addBill.jsp?msg=error");
            }

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("addBill.jsp?msg=error");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doPost(request, response);
    }
}