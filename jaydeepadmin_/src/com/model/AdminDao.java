package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.connection.DBConnection;
import com.pojo.AdminBean;

public class AdminDao {

    public AdminBean login(String username, String password) {

        AdminBean ab = null;

        try {

            Connection con = DBConnection.getConnection();

            System.out.println("Connected Successfully");

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM admin WHERE username=? AND password=?");

            ps.setString(1, username.trim());
            ps.setString(2, password.trim());

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                System.out.println("Record Found");

                ab = new AdminBean();

                ab.setAdmin_id(rs.getInt("admin_id"));
                ab.setUsername(rs.getString("username"));
                ab.setPassword(rs.getString("password"));

            } else {

                System.out.println("No Record Found");

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return ab;
    }
}