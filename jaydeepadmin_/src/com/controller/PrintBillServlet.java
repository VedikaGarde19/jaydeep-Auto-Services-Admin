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
import com.pojo.BillServiceBean;


@WebServlet("/PrintBillServlet")
public class PrintBillServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    public PrintBillServlet() {
        super();
    }


    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        int billId = Integer.parseInt(request.getParameter("bill_id"));


        BillDao dao = new BillDao();


        // Bill Header Details

        BillBean bb = dao.getBillById(billId);


        // Service Details

        ArrayList<BillServiceBean> serviceList =
                dao.getBillServices(billId);


        request.setAttribute("bill", bb);

        request.setAttribute("serviceList", serviceList);


        RequestDispatcher rd =
                request.getRequestDispatcher("printBill.jsp");


        rd.forward(request, response);

    }


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);

    }

}