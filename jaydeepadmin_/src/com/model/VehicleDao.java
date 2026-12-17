package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.connection.DBConnection;
import com.pojo.vehicleBean;

public class VehicleDao
{

    Connection con;
    PreparedStatement ps;
    ResultSet rs = null;

    public boolean addVehicle(vehicleBean vb)
    {
        boolean status = false;

        try
        {
            con = DBConnection.getConnection();

            String sql = "INSERT INTO vehicle(customer_id, vehicle_no, vehicle_name, company, model) VALUES(?,?,?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setInt(1, vb.getCustomer_id());
            ps.setString(2, vb.getVehicle_no());
            ps.setString(3, vb.getVehicle_name());
            ps.setString(4, vb.getCompany());
            ps.setString(5, vb.getModel());

            int i = ps.executeUpdate();

            if(i > 0)
            {
                status = true;
            }

        }
        catch(Exception e)
        {
            e.printStackTrace();
        }

        return status;
    }

    public ArrayList<vehicleBean> getAllVehicles()
    {
        ArrayList<vehicleBean> list = new ArrayList<vehicleBean>();

        try
        {
            con = DBConnection.getConnection();

            String sql =
            		"SELECT v.vehicle_id, " +
            		"v.customer_id, " +
            		"c.customer_name, " +
            		"v.vehicle_no, " +
            		"v.vehicle_name, " +
            		"v.company, " +
            		"v.model " +
            		"FROM vehicle v " +
            		"INNER JOIN customer c " +
            		"ON v.customer_id = c.customer_id";

            ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();
            
            
            while(rs.next())
            {
            	System.out.println("Customer ID : " + rs.getInt("customer_id"));
                System.out.println("Customer Name : " + rs.getString("customer_name"));

            	
                vehicleBean vb = new vehicleBean();

                vb.setVehicle_id(rs.getInt("vehicle_id"));
                vb.setCustomer_id(rs.getInt("customer_id"));
                vb.setCustomer_name(rs.getString("customer_name"));
                vb.setVehicle_no(rs.getString("vehicle_no"));
                vb.setVehicle_name(rs.getString("vehicle_name"));
                vb.setCompany(rs.getString("company"));
                vb.setModel(rs.getString("model"));

                list.add(vb);
            }

        }
        catch(Exception e)
        {
            e.printStackTrace();
        }

        return list;
    }
    
    public vehicleBean getVehicleById(int vehicle_id)
    {
        vehicleBean vb = new vehicleBean();

        try
        {
            con = DBConnection.getConnection();

            String sql = "SELECT * FROM vehicle WHERE vehicle_id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, vehicle_id);

            ResultSet rs = ps.executeQuery();

            if(rs.next())
            {
                vb.setVehicle_id(rs.getInt("vehicle_id"));
                vb.setCustomer_id(rs.getInt("customer_id"));
                vb.setVehicle_no(rs.getString("vehicle_no"));
                vb.setVehicle_name(rs.getString("vehicle_name"));
                vb.setCompany(rs.getString("company"));
                vb.setModel(rs.getString("model"));
            }

        }
        catch(Exception e)
        {
            e.printStackTrace();
        }

        return vb;
    }
    
    public boolean updateVehicle(vehicleBean vb)
    {
        boolean status = false;

        try
        {
            con = DBConnection.getConnection();

            String sql = "UPDATE vehicle SET customer_id=?, vehicle_no=?, vehicle_name=?, company=?, model=? WHERE vehicle_id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, vb.getCustomer_id());
            ps.setString(2, vb.getVehicle_no());
            ps.setString(3, vb.getVehicle_name());
            ps.setString(4, vb.getCompany());
            ps.setString(5, vb.getModel());
            ps.setInt(6, vb.getVehicle_id());

            int i = ps.executeUpdate();

            if(i > 0)
            {
                status = true;
            }

        }
        catch(Exception e)
        {
            e.printStackTrace();
        }

        return status;
    }
    
    public boolean deleteVehicle(int vehicle_id)
    {
        boolean status = false;

        Connection con = null;
        PreparedStatement ps1 = null;
        PreparedStatement ps2 = null;

        try
        {
            con = DBConnection.getConnection();

            con.setAutoCommit(false);


            // Step 1: Delete related bills
            String sql1 = "DELETE FROM bill WHERE vehicle_id=?";

            ps1 = con.prepareStatement(sql1);

            ps1.setInt(1, vehicle_id);

            ps1.executeUpdate();



            // Step 2: Delete vehicle
            String sql2 = "DELETE FROM vehicle WHERE vehicle_id=?";

            ps2 = con.prepareStatement(sql2);

            ps2.setInt(1, vehicle_id);

            int i = ps2.executeUpdate();


            if(i > 0)
            {
                status = true;
            }


            con.commit();


        }
        catch(Exception e)
        {
            try
            {
                if(con!=null)
                    con.rollback();

            }
            catch(Exception ex)
            {
                ex.printStackTrace();
            }

            e.printStackTrace();
        }

        return status;
    }
    public int getCustomerIdByVehicle(int vehicleId) {

        int customerId = 0;

        try {

            con = DBConnection.getConnection();

            String sql = "SELECT customer_id FROM vehicle WHERE vehicle_id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, vehicleId);

            rs = ps.executeQuery();

            if (rs.next()) {
                customerId = rs.getInt("customer_id");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return customerId;
    }
    
}