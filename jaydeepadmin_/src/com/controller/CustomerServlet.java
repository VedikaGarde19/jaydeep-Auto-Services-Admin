package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.CustomerDao;
import com.pojo.CustomerBean;

@WebServlet("/CustomerServlet")
public class CustomerServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public CustomerServlet() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String customer_name = request.getParameter("customer_name");
		String mobile = request.getParameter("mobile");
		String email = request.getParameter("email");
		String address = request.getParameter("address");

		CustomerBean cb = new CustomerBean();

		cb.setCustomer_name(customer_name);
		cb.setMobile(mobile);
		cb.setEmail(email);
		cb.setAddress(address);

		CustomerDao cd = new CustomerDao();

		int i = cd.addCustomer(cb);

		if (i > 0) {
			response.sendRedirect("viewCustomer.jsp?msg=success");
		} else {
			response.sendRedirect("addCustomer.jsp?msg=failed");
		}
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doPost(request, response);
	}
}