package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Types;
import java.util.ArrayList;

import com.connection.DBConnection;
import com.pojo.BillBean;
import com.pojo.BillServiceBean;

public class BillDao {

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;


    // =========================================================
    // INSERT BILL SERVICE
    // =========================================================

    public boolean addBillService(BillServiceBean bsb) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String sql = "INSERT INTO bill_service"
                    + "(bill_id,service_name,service_charge) "
                    + "VALUES(?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setInt(1, bsb.getBill_id());
            ps.setString(2, bsb.getService_name());
            ps.setDouble(3, bsb.getService_charge());

            int i = ps.executeUpdate();

            if (i > 0) {
                status = true;
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;
    }


    // =========================================================
    // GET ALL BILLS
    // =========================================================

    public ArrayList<BillBean> getAllBills() {

        ArrayList<BillBean> billList =
                new ArrayList<BillBean>();

        try {

            con = DBConnection.getConnection();

            String sql =
                    "SELECT b.bill_id, b.bill_date, "
                    + "c.customer_name, "
                    + "v.vehicle_no, "
                    + "b.total_amount "
                    + "FROM bill b "
                    + "LEFT JOIN customer c "
                    + "ON b.customer_id = c.customer_id "
                    + "LEFT JOIN vehicle v "
                    + "ON b.vehicle_id = v.vehicle_id "
                    + "ORDER BY b.bill_id DESC";

            ps = con.prepareStatement(sql);

            rs = ps.executeQuery();

            while (rs.next()) {

                BillBean bb = new BillBean();

                bb.setBill_id(
                        rs.getInt("bill_id")
                );

                bb.setBill_date(
                        rs.getString("bill_date")
                );

                bb.setCustomer_name(
                        rs.getString("customer_name")
                );

                bb.setVehicle_no(
                        rs.getString("vehicle_no")
                );

                bb.setTotal_amount(
                        rs.getDouble("total_amount")
                );

                billList.add(bb);
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return billList;
    }


    // =========================================================
    // GET BILL BY ID
    // =========================================================

    public BillBean getBillById(int billId) {

        BillBean bb = new BillBean();

        try {

            con = DBConnection.getConnection();

            String sql =
                    "SELECT b.bill_id, "
                    + "b.customer_id, "
                    + "b.vehicle_id, "
                    + "b.bill_date, "
                    + "b.current_km, "
                    + "b.next_service_km, "
                    + "b.next_service_date, "
                    + "b.labour_charge, "
                    + "b.total_amount, "
                    + "c.customer_name, "
                    + "v.vehicle_no "
                    + "FROM bill b "
                    + "INNER JOIN customer c "
                    + "ON b.customer_id=c.customer_id "
                    + "INNER JOIN vehicle v "
                    + "ON b.vehicle_id=v.vehicle_id "
                    + "WHERE b.bill_id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, billId);

            rs = ps.executeQuery();

            if (rs.next()) {

                bb.setBill_id(
                        rs.getInt("bill_id")
                );

                bb.setCustomer_id(
                        rs.getInt("customer_id")
                );

                bb.setVehicle_id(
                        rs.getInt("vehicle_id")
                );

                bb.setBill_date(
                        rs.getString("bill_date")
                );

                bb.setCustomer_name(
                        rs.getString("customer_name")
                );

                bb.setVehicle_no(
                        rs.getString("vehicle_no")
                );

                bb.setCurrent_km(
                        rs.getInt("current_km")
                );

                bb.setNext_service_km(
                        rs.getInt("next_service_km")
                );

                bb.setNext_service_date(
                        rs.getString("next_service_date")
                );

                bb.setLabour_charge(
                        rs.getDouble("labour_charge")
                );

                bb.setTotal_amount(
                        rs.getDouble("total_amount")
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return bb;
    }


    // =========================================================
    // GET BILL SERVICES
    // =========================================================

    public ArrayList<BillServiceBean> getBillServices(int billId) {

        ArrayList<BillServiceBean> serviceList =
                new ArrayList<BillServiceBean>();

        try {

            con = DBConnection.getConnection();

            String sql =
                    "SELECT * FROM bill_service "
                    + "WHERE bill_id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, billId);

            rs = ps.executeQuery();

            while (rs.next()) {

                BillServiceBean bsb =
                        new BillServiceBean();

                bsb.setBill_service_id(
                        rs.getInt("bill_service_id")
                );

                bsb.setBill_id(
                        rs.getInt("bill_id")
                );

                bsb.setService_name(
                        rs.getString("service_name")
                );

                bsb.setService_charge(
                        rs.getDouble("service_charge")
                );

                serviceList.add(bsb);
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return serviceList;
    }


    // =========================================================
    // ADD BILL
    // =========================================================

    public int addBill(BillBean bb) {

        int billId = 0;

        try {

            con = DBConnection.getConnection();

            System.out.println("DB Connected");

            String sql =
                    "INSERT INTO bill"
                    + "(customer_id,vehicle_id,bill_date,"
                    + "current_km,next_service_km,"
                    + "next_service_date,labour_charge,total_amount)"
                    + " VALUES(?,?,?,?,?,?,?,?)";

            ps = con.prepareStatement(
                    sql,
                    Statement.RETURN_GENERATED_KEYS
            );


            // Customer
            ps.setInt(
                    1,
                    bb.getCustomer_id()
            );


            // Vehicle
            ps.setInt(
                    2,
                    bb.getVehicle_id()
            );


            // Bill Date
            ps.setString(
                    3,
                    bb.getBill_date()
            );


            // Current KM
            ps.setInt(
                    4,
                    bb.getCurrent_km()
            );


            // Next Service KM
            ps.setInt(
                    5,
                    bb.getNext_service_km()
            );


            // Next Service Date - OPTIONAL
            if (bb.getNext_service_date() == null
                    || bb.getNext_service_date()
                            .trim().isEmpty()) {

                ps.setNull(
                        6,
                        Types.DATE
                );

            } else {

                ps.setString(
                        6,
                        bb.getNext_service_date()
                );
            }


            // Labour Charge
            ps.setDouble(
                    7,
                    bb.getLabour_charge()
            );


            // Total Amount
            ps.setDouble(
                    8,
                    bb.getTotal_amount()
            );


            System.out.println(
                    "Customer = "
                    + bb.getCustomer_id()
            );

            System.out.println(
                    "Vehicle = "
                    + bb.getVehicle_id()
            );

            System.out.println(
                    "Current KM = "
                    + bb.getCurrent_km()
            );

            System.out.println(
                    "Next Service KM = "
                    + bb.getNext_service_km()
            );

            System.out.println(
                    "Next Service Date = "
                    + bb.getNext_service_date()
            );

            System.out.println(
                    "Labour = "
                    + bb.getLabour_charge()
            );

            System.out.println(
                    "Amount = "
                    + bb.getTotal_amount()
            );


            int i = ps.executeUpdate();

            System.out.println(
                    "Insert Result = " + i
            );


            if (i > 0) {

                rs = ps.getGeneratedKeys();

                if (rs.next()) {

                    billId =
                            rs.getInt(1);

                    System.out.println(
                            "Generated Bill ID = "
                            + billId
                    );
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return billId;
    }


    // =========================================================
    // UPDATE BILL
    // =========================================================

    public boolean updateBill(BillBean bb) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String sql =
                    "UPDATE bill SET "
                    + "customer_id=?, "
                    + "vehicle_id=?, "
                    + "bill_date=?, "
                    + "current_km=?, "
                    + "next_service_km=?, "
                    + "next_service_date=?, "
                    + "labour_charge=?, "
                    + "total_amount=? "
                    + "WHERE bill_id=?";

            ps = con.prepareStatement(sql);


            // Customer
            ps.setInt(
                    1,
                    bb.getCustomer_id()
            );


            // Vehicle
            ps.setInt(
                    2,
                    bb.getVehicle_id()
            );


            // Bill Date
            ps.setString(
                    3,
                    bb.getBill_date()
            );


            // Current KM
            ps.setInt(
                    4,
                    bb.getCurrent_km()
            );


            // Next Service KM
            ps.setInt(
                    5,
                    bb.getNext_service_km()
            );


            // Next Service Date - OPTIONAL
            if (bb.getNext_service_date() == null
                    || bb.getNext_service_date()
                            .trim().isEmpty()) {

                ps.setNull(
                        6,
                        Types.DATE
                );

            } else {

                ps.setString(
                        6,
                        bb.getNext_service_date()
                );
            }


            // Labour
            ps.setDouble(
                    7,
                    bb.getLabour_charge()
            );


            // Total
            ps.setDouble(
                    8,
                    bb.getTotal_amount()
            );


            // Bill ID
            ps.setInt(
                    9,
                    bb.getBill_id()
            );


            int i = ps.executeUpdate();


            if (i > 0) {

                status = true;

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;
    }


    // =========================================================
    // DELETE BILL SERVICES + BILL
    // =========================================================

    public boolean deleteBillServices(int billId) {

        boolean status = false;

        Connection con = null;
        PreparedStatement ps1 = null;
        PreparedStatement ps2 = null;

        try {

            con = DBConnection.getConnection();

            con.setAutoCommit(false);


            // Delete Bill Services

            String sql1 =
                    "DELETE FROM bill_service "
                    + "WHERE bill_id=?";

            ps1 = con.prepareStatement(sql1);

            ps1.setInt(1, billId);

            ps1.executeUpdate();


            // Delete Bill

            String sql2 =
                    "DELETE FROM bill "
                    + "WHERE bill_id=?";

            ps2 = con.prepareStatement(sql2);

            ps2.setInt(1, billId);


            int i = ps2.executeUpdate();


            if (i > 0) {

                status = true;

            }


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

        }

        return status;
    }


    // =========================================================
    // DELETE BILL
    // =========================================================

    public boolean deleteBill(int billId) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String sql =
                    "DELETE FROM bill "
                    + "WHERE bill_id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, billId);

            int i = ps.executeUpdate();

            if (i > 0) {

                status = true;
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;
    }

}