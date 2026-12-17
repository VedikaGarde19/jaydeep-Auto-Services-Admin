package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.connection.DBConnection;
import com.pojo.CustomerBean;

public class CustomerDao {

	// ================== Add Customer ==================
	public int addCustomer(CustomerBean cb) {

		int i = 0;

		try {

			Connection con = DBConnection.getConnection();

			String sql = "INSERT INTO customer(customer_name,mobile,email,address) VALUES(?,?,?,?)";

			PreparedStatement pst = con.prepareStatement(sql);

			pst.setString(1, cb.getCustomer_name());
			pst.setString(2, cb.getMobile());
			pst.setString(3, cb.getEmail());
			pst.setString(4, cb.getAddress());

			i = pst.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return i;
	}

	// ================== View All Customers ==================
	public ArrayList<CustomerBean> getAllCustomers() {

		ArrayList<CustomerBean> list = new ArrayList<CustomerBean>();

		try {

			Connection con = DBConnection.getConnection();

			String sql = "SELECT * FROM customer ORDER BY customer_id DESC";

			PreparedStatement pst = con.prepareStatement(sql);

			ResultSet rs = pst.executeQuery();

			while (rs.next()) {

				CustomerBean cb = new CustomerBean();

				cb.setCustomer_id(rs.getInt("customer_id"));
				cb.setCustomer_name(rs.getString("customer_name"));
				cb.setMobile(rs.getString("mobile"));
				cb.setEmail(rs.getString("email"));
				cb.setAddress(rs.getString("address"));

				list.add(cb);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	// ================== Get Customer By ID ==================
	public CustomerBean getCustomerById(int customer_id) {

		CustomerBean cb = new CustomerBean();

		try {

			Connection con = DBConnection.getConnection();

			String sql = "SELECT * FROM customer WHERE customer_id=?";

			PreparedStatement pst = con.prepareStatement(sql);

			pst.setInt(1, customer_id);

			ResultSet rs = pst.executeQuery();

			if (rs.next()) {

				cb.setCustomer_id(rs.getInt("customer_id"));
				cb.setCustomer_name(rs.getString("customer_name"));
				cb.setMobile(rs.getString("mobile"));
				cb.setEmail(rs.getString("email"));
				cb.setAddress(rs.getString("address"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return cb;
	}

	// ================== Update Customer ==================
	public int updateCustomer(CustomerBean cb) {

		int i = 0;

		try {

			Connection con = DBConnection.getConnection();

			String sql = "UPDATE customer SET customer_name=?,mobile=?,email=?,address=? WHERE customer_id=?";

			PreparedStatement pst = con.prepareStatement(sql);

			pst.setString(1, cb.getCustomer_name());
			pst.setString(2, cb.getMobile());
			pst.setString(3, cb.getEmail());
			pst.setString(4, cb.getAddress());
			pst.setInt(5, cb.getCustomer_id());

			i = pst.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return i;
	}

	// ================== Delete Customer ==================
	public int deleteCustomer(int customer_id) {

	    int status = 0;

	    Connection con = null;
	    PreparedStatement pst1 = null;
	    PreparedStatement pst2 = null;

	    try {

	        con = DBConnection.getConnection();

	        // Transaction Start
	        con.setAutoCommit(false);

	        // Step 1: Delete all bills of customer
	        String sql1 = "DELETE FROM bill WHERE customer_id=?";
	        pst1 = con.prepareStatement(sql1);
	        pst1.setInt(1, customer_id);
	        pst1.executeUpdate();

	        // Step 2: Delete customer
	        String sql2 = "DELETE FROM customer WHERE customer_id=?";
	        pst2 = con.prepareStatement(sql2);
	        pst2.setInt(1, customer_id);

	        status = pst2.executeUpdate();

	        // Commit Transaction
	        con.commit();

	    } catch (Exception e) {

	        try {
	            if (con != null) {
	                con.rollback();
	            }
	        } catch (Exception ex) {
	            ex.printStackTrace();
	        }

	        e.printStackTrace();

	    } finally {

	        try {
	            if (pst1 != null)
	                pst1.close();
	            if (pst2 != null)
	                pst2.close();
	            if (con != null) {
	                con.setAutoCommit(true);
	                con.close();
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }

	    return status;
	}
	
	public boolean hasBill(int customer_id) {

	    boolean status = false;

	    try {

	        Connection con = DBConnection.getConnection();

	        String sql = "SELECT * FROM bill WHERE customer_id=?";

	        PreparedStatement pst = con.prepareStatement(sql);
	        pst.setInt(1, customer_id);

	        ResultSet rs = pst.executeQuery();

	        if (rs.next()) {
	            status = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return status;
	}
}