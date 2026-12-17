package com.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.ViewCustomerDao;
import com.pojo.AddCustomerBean;

@WebServlet("/ViewCustomerServlet")
public class ViewCustomerServlet extends HttpServlet
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException
	{
		ViewCustomerDao dao = new ViewCustomerDao();

		ArrayList<AddCustomerBean> customerList = dao.getAllCustomers();

		request.setAttribute("customerList", customerList);

		RequestDispatcher rd = request.getRequestDispatcher("viewcustomer.jsp");

		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException
	{
		doGet(request, response);
	}
}