package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.connection.DBConnection;
import com.pojo.AddCustomerBean;

public class EditCustomerDao
{
	public AddCustomerBean getCustomerById(int customer_id)
	{
		AddCustomerBean cb = new AddCustomerBean();

		try
		{
			Connection con = DBConnection.getConnection();

			String sql = "select * from customer where customer_id=?";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setInt(1, customer_id);

			ResultSet rs = ps.executeQuery();

			if(rs.next())
			{
				cb.setCustomer_id(rs.getInt("customer_id"));
				cb.setCustomer_name(rs.getString("customer_name"));
				cb.setMobile(rs.getString("mobile"));
				cb.setEmail(rs.getString("email"));
				cb.setAddress(rs.getString("address"));
			}

			con.close();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}

		return cb;
	}
}