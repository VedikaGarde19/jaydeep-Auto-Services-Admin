package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.CustomerDao;

@WebServlet("/DeleteCustomerServlet")
public class DeleteCustomerServlet extends HttpServlet
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    response.setContentType("text/html; charset=UTF-8");
	    response.setCharacterEncoding("UTF-8");

	    int customer_id = Integer.parseInt(request.getParameter("customer_id"));

	    CustomerDao dao = new CustomerDao();

	    // Check bill exists or not
	    if (dao.hasBill(customer_id)) {

	        response.getWriter().println(
	            "<script>"
	          + "alert('या ग्राहकाचे बिल रेकॉर्ड उपलब्ध आहेत. त्यामुळे ग्राहक हटवता येणार नाही.');"
	          + "location='ViewCustomerServlet';"
	          + "</script>"
	        );

	    } else {

	        int status = dao.deleteCustomer(customer_id);

	        if (status > 0) {

	            response.getWriter().println(
	                "<script>"
	              + "alert('ग्राहक यशस्वीरित्या हटवला.');"
	              + "location='ViewCustomerServlet';"
	              + "</script>"
	            );

	        } else {

	            response.getWriter().println(
	                "<script>"
	              + "alert('ग्राहक हटवताना त्रुटी आली.');"
	              + "location='ViewCustomerServlet';"
	              + "</script>"
	            );
	        }
	    }
	}
}