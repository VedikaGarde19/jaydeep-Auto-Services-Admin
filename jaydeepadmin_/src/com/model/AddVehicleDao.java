package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.connection.DBConnection;
import com.pojo.AddVehicleBean;

public class AddVehicleDao {


    public boolean addVehicle(AddVehicleBean vb)
    {

        boolean status = false;


        try
        {

            Connection con = DBConnection.getConnection();


            String query = "insert into vehicle(customer_id,vehicle_no,vehicle_name,company,model) values(?,?,?,?,?)";


            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(2, vb.getVehicle_no());

            ps.setString(3, vb.getVehicle_name());

            ps.setString(4, vb.getCompany());

            ps.setString(5, vb.getModel());


            int i = ps.executeUpdate();


            if(i>0)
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

}