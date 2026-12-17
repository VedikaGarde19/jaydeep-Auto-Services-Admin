package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.connection.DBConnection;
import com.pojo.ServiceMasterBean;

public class ServiceMasterDao {

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    // सर्व Services आणण्यासाठी
    public ArrayList<ServiceMasterBean> getAllServices() {

        ArrayList<ServiceMasterBean> list = new ArrayList<ServiceMasterBean>();

        try {

            con = DBConnection.getConnection();

            ps = con.prepareStatement(
                "SELECT * FROM service_master ORDER BY service_name");

            rs = ps.executeQuery();

            while(rs.next()) {

                ServiceMasterBean sb = new ServiceMasterBean();

                sb.setService_id(rs.getInt("service_id"));
                sb.setService_name(rs.getString("service_name"));

                list.add(sb);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
 // नवीन Service नसेल तर Insert कर
    public void addServiceIfNotExists(String serviceName) {

        try {

            con = DBConnection.getConnection();

            // आधी Check कर
            ps = con.prepareStatement(
                    "SELECT * FROM service_master WHERE service_name=?");

            ps.setString(1, serviceName);

            rs = ps.executeQuery();

            // जर Service नसेल तर Insert कर
            if (!rs.next()) {

                ps = con.prepareStatement(
                        "INSERT INTO service_master(service_name) VALUES(?)");

                ps.setString(1, serviceName);

                ps.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}