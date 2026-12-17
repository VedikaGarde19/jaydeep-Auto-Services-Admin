package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.BillDao;

@WebServlet("/DeleteBillServlet")
public class DeleteBillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeleteBillServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int billId = Integer.parseInt(request.getParameter("bill_id"));

        BillDao dao = new BillDao();

        boolean status = dao.deleteBillServices(billId);

        if(status)
        {
            response.sendRedirect("ViewBillServlet");
        }
        else
        {
            response.getWriter().println("Bill Delete Failed");
        }

    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);

    }

}