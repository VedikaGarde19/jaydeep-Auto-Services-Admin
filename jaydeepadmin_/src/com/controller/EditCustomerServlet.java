package com.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.EditCustomerDao;
import com.pojo.AddCustomerBean;

@WebServlet("/EditCustomerServlet")
public class EditCustomerServlet extends HttpServlet
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException
	{
		int customer_id = Integer.parseInt(request.getParameter("customer_id"));

		EditCustomerDao dao = new EditCustomerDao();

		AddCustomerBean cb = dao.getCustomerById(customer_id);

		request.setAttribute("customer", cb);

		RequestDispatcher rd = request.getRequestDispatcher("editcustomer.jsp");

		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException
	{
		doGet(request, response);
	}
}