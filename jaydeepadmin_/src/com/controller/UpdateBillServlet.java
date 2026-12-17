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

@WebServlet("/UpdateBillServlet")
public class UpdateBillServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UpdateBillServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int billId = Integer.parseInt(request.getParameter("bill_id"));
		int customerId = Integer.parseInt(request.getParameter("customer_id"));
		int vehicleId = Integer.parseInt(request.getParameter("vehicle_id"));

		String billDate = request.getParameter("bill_date");

		double labourCharge = Double.parseDouble(request.getParameter("labour_charge"));
		double totalAmount = Double.parseDouble(request.getParameter("total_amount"));

		BillBean bb = new BillBean();

		bb.setBill_id(billId);
		bb.setCustomer_id(customerId);
		bb.setVehicle_id(vehicleId);
		bb.setBill_date(billDate);
		bb.setLabour_charge(labourCharge);
		bb.setTotal_amount(totalAmount);

		BillDao dao = new BillDao();

		boolean status = dao.updateBill(bb);

		if (status) {

			// Delete old services
			dao.getBillServices(billId);

			// Insert new services
			String[] serviceName = request.getParameterValues("service_name");
			String[] serviceCharge = request.getParameterValues("service_charge");

			if (serviceName != null) {

				for (int i = 0; i < serviceName.length; i++) {

					BillServiceBean bs = new BillServiceBean();

					bs.setBill_id(billId);
					bs.setService_name(serviceName[i]);
					bs.setService_charge(Double.parseDouble(serviceCharge[i]));

					dao.addBillService(bs);

				}
			}

			response.sendRedirect("ViewBillServlet");

		} else {

			response.getWriter().println("Bill Update Failed");

		}

	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doPost(request, response);

	}

}