package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.connection.DBConnection;
import com.pojo.AddCustomerBean;

public class ViewCustomerDao
{
	public ArrayList<AddCustomerBean> getAllCustomers()
	{
		ArrayList<AddCustomerBean> customerList = new ArrayList<AddCustomerBean>();

		try
		{
			Connection con = DBConnection.getConnection();

			String sql = "select * from customer order by customer_id desc";

			PreparedStatement ps = con.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();

			while(rs.next())
			{
				AddCustomerBean cb = new AddCustomerBean();

				cb.setCustomer_id(rs.getInt("customer_id"));
				cb.setCustomer_name(rs.getString("customer_name"));
				cb.setMobile(rs.getString("mobile"));
				cb.setEmail(rs.getString("email"));
				cb.setAddress(rs.getString("address"));

				customerList.add(cb);
			}

			con.close();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}

		return customerList;
	}
}