package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.connection.DBConnection;
import com.pojo.AddCustomerBean;

public class AddCustomerDao
{
	public int addCustomer(AddCustomerBean cb)
	{
		int status = 0;

		try
		{
			Connection con = DBConnection.getConnection();

			String sql = "insert into customer(customer_name,mobile,email,address) values(?,?,?,?)";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, cb.getCustomer_name());
			ps.setString(2, cb.getMobile());
			ps.setString(3, cb.getEmail());
			ps.setString(4, cb.getAddress());

			status = ps.executeUpdate();

			con.close();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}

		return status;
	}
}