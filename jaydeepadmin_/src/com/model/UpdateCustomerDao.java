package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.connection.DBConnection;
import com.pojo.AddCustomerBean;

public class UpdateCustomerDao
{
	public int updateCustomer(AddCustomerBean cb)
	{
		int status = 0;

		try
		{
			Connection con = DBConnection.getConnection();

			String sql = "update customer set customer_name=?, mobile=?, email=?, address=? where customer_id=?";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, cb.getCustomer_name());
			ps.setString(2, cb.getMobile());
			ps.setString(3, cb.getEmail());
			ps.setString(4, cb.getAddress());
			ps.setInt(5, cb.getCustomer_id());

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