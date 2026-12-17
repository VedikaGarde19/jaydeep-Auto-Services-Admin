package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.connection.DBConnection;
import com.pojo.BillBean;

public class EarningsDao {


    // ================= Total Earnings =================

    public double getTotalEarnings() {

        double total = 0;

        try {

            Connection con = DBConnection.getConnection();

            String sql = 
            "SELECT SUM(total_amount) FROM bill";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                total = rs.getDouble(1);

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return total;
    }



    // ================= Today Earnings =================

    public double getTodayEarnings() {

        double total = 0;

        try {

            Connection con = DBConnection.getConnection();

            String sql =
            "SELECT SUM(total_amount) FROM bill WHERE bill_date=CURDATE()";


            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();


            if(rs.next()) {

                total = rs.getDouble(1);

            }


        } catch(Exception e) {

            e.printStackTrace();

        }

        return total;

    }



    // ================= Weekly Earnings =================

    public double getWeeklyEarnings() {

        double total = 0;

        try {

            Connection con = DBConnection.getConnection();


            String sql =
            "SELECT SUM(total_amount) FROM bill "
            + "WHERE bill_date >= DATE_SUB(CURDATE(),INTERVAL 7 DAY)";


            PreparedStatement ps = con.prepareStatement(sql);


            ResultSet rs = ps.executeQuery();


            if(rs.next()) {

                total = rs.getDouble(1);

            }


        } catch(Exception e) {

            e.printStackTrace();

        }

        return total;

    }



    // ================= Monthly Earnings =================

    public double getMonthlyEarnings() {

        double total = 0;

        try {

            Connection con = DBConnection.getConnection();


            String sql =
            "SELECT SUM(total_amount) FROM bill "
            +"WHERE MONTH(bill_date)=MONTH(CURDATE()) "
            +"AND YEAR(bill_date)=YEAR(CURDATE())";


            PreparedStatement ps = con.prepareStatement(sql);


            ResultSet rs = ps.executeQuery();


            if(rs.next()) {

                total = rs.getDouble(1);

            }


        } catch(Exception e) {

            e.printStackTrace();

        }

        return total;

    }



    // ================= Yearly Earnings =================

    public double getYearlyEarnings() {

        double total = 0;


        try {

            Connection con = DBConnection.getConnection();


            String sql =
            "SELECT SUM(total_amount) FROM bill "
            +"WHERE YEAR(bill_date)=YEAR(CURDATE())";


            PreparedStatement ps = con.prepareStatement(sql);


            ResultSet rs = ps.executeQuery();


            if(rs.next()) {

                total = rs.getDouble(1);

            }


        } catch(Exception e) {

            e.printStackTrace();

        }

        return total;

    }



    // ================= Total Bills =================

    public int getTotalBills() {

        int count = 0;


        try {

            Connection con = DBConnection.getConnection();


            String sql =
            "SELECT COUNT(*) FROM bill";


            PreparedStatement ps = con.prepareStatement(sql);


            ResultSet rs = ps.executeQuery();


            if(rs.next()) {

                count = rs.getInt(1);

            }


        } catch(Exception e) {

            e.printStackTrace();

        }


        return count;

    }


    public ArrayList<BillBean> getEarningsHistory()
    {
        ArrayList<BillBean> list = new ArrayList<BillBean>();

        try
        {
            Connection con = DBConnection.getConnection();

            String sql =
            "SELECT b.bill_id,b.bill_date,"
            +"c.customer_name,"
            +"v.vehicle_no,"
            +"b.total_amount "
            +"FROM bill b "
            +"LEFT JOIN customer c "
            +"ON b.customer_id=c.customer_id "
            +"LEFT JOIN vehicle v "
            +"ON b.vehicle_id=v.vehicle_id "
            +"ORDER BY b.bill_id DESC";


            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();


            while(rs.next())
            {
                BillBean bb = new BillBean();

                bb.setBill_id(rs.getInt("bill_id"));
                bb.setBill_date(rs.getString("bill_date"));
                bb.setCustomer_name(rs.getString("customer_name"));
                bb.setVehicle_no(rs.getString("vehicle_no"));
                bb.setTotal_amount(rs.getDouble("total_amount"));

                list.add(bb);
            }

        }
        catch(Exception e)
        {
            e.printStackTrace();
        }


        return list;
    }
    
    
}