package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.AddCustomerDao;
import com.pojo.AddCustomerBean;

@WebServlet("/AddCustomerServlet")
public class AddCustomerServlet extends HttpServlet
{
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException
	{

		String customer_name = request.getParameter("customer_name");
		String mobile = request.getParameter("mobile");
		String email = request.getParameter("email");
		String address = request.getParameter("address");

		AddCustomerBean cb = new AddCustomerBean();

		cb.setCustomer_name(customer_name);
		cb.setMobile(mobile);
		cb.setEmail(email);
		cb.setAddress(address);

		AddCustomerDao dao = new AddCustomerDao();

		int status = dao.addCustomer(cb);

		if(status > 0)
		{
		    response.sendRedirect("addcustomer.jsp?msg=success");
		}
		else
		{
		    response.sendRedirect("addcustomer.jsp?msg=error");
		}
	}
}