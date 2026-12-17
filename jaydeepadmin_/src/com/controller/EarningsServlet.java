package com.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.model.EarningsDao;
import com.pojo.BillBean;


@WebServlet("/EarningsServlet")
public class EarningsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        EarningsDao dao = new EarningsDao();


        double today = dao.getTodayEarnings();
        double weekly = dao.getWeeklyEarnings();
        double monthly = dao.getMonthlyEarnings();
        double yearly = dao.getYearlyEarnings();
        double total = dao.getTotalEarnings();

        int bills = dao.getTotalBills();


        ArrayList<BillBean> earningsList =
                dao.getEarningsHistory();



        request.setAttribute("today", today);
        request.setAttribute("weekly", weekly);
        request.setAttribute("monthly", monthly);
        request.setAttribute("yearly", yearly);
        request.setAttribute("total", total);
        request.setAttribute("bills", bills);
        
        System.out.println("Today = " + today);
        System.out.println("Weekly = " + weekly);
        System.out.println("Monthly = " + monthly);
        System.out.println("Yearly = " + yearly);
        System.out.println("Total = " + total);

        request.setAttribute("earningsList", earningsList);



        request.getRequestDispatcher("earnings.jsp")
               .forward(request, response);

    }
}