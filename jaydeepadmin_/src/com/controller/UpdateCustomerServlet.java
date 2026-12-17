package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.UpdateCustomerDao;
import com.pojo.AddCustomerBean;

@WebServlet("/UpdateCustomerServlet")
public class UpdateCustomerServlet extends HttpServlet
{
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException
	{
		int customer_id = Integer.parseInt(request.getParameter("customer_id"));
		String customer_name = request.getParameter("customer_name");
		String mobile = request.getParameter("mobile");
		String email = request.getParameter("email");
		String address = request.getParameter("address");

		AddCustomerBean cb = new AddCustomerBean();

		cb.setCustomer_id(customer_id);
		cb.setCustomer_name(customer_name);
		cb.setMobile(mobile);
		cb.setEmail(email);
		cb.setAddress(address);

		UpdateCustomerDao dao = new UpdateCustomerDao();

		int status = dao.updateCustomer(cb);

		if(status > 0)
		{
			response.sendRedirect("ViewCustomerServlet");
		}
		else
		{
			response.sendRedirect("editcustomer.jsp");
		}
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException
	{
		doPost(request, response);
	}
}