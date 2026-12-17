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
import com.pojo.BillBean;

@WebServlet("/ViewBillServlet")
public class ViewBillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ViewBillServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("View Bill Servlet Called");

        BillDao dao = new BillDao();

        ArrayList<BillBean> billList = dao.getAllBills();

        System.out.println("Bill Count = " + billList.size());

        request.setAttribute("billList", billList);

        RequestDispatcher rd = request.getRequestDispatcher("viewBill.jsp");
        rd.forward(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}