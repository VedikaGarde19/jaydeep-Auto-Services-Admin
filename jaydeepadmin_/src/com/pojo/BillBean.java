package com.pojo;

public class BillBean {

    private int bill_id;
    private int customer_id;
    private int vehicle_id;

    private String customer_name;
    private String vehicle_no;

    private String bill_date;

    private int current_km;

    private int next_service_km;

    private String next_service_date;
    
    private double labour_charge;
    private double total_amount;

    public int getBill_id() {
        return bill_id;
    }

    public void setBill_id(int bill_id) {
        this.bill_id = bill_id;
    }

    public int getCustomer_id() {
        return customer_id;
    }

    public void setCustomer_id(int customer_id) {
        this.customer_id = customer_id;
    }

    public int getVehicle_id() {
        return vehicle_id;
    }

    public void setVehicle_id(int vehicle_id) {
        this.vehicle_id = vehicle_id;
    }

    public String getCustomer_name() {
        return customer_name;
    }

    public void setCustomer_name(String customer_name) {
        this.customer_name = customer_name;
    }

    public String getVehicle_no() {
        return vehicle_no;
    }

    public void setVehicle_no(String vehicle_no) {
        this.vehicle_no = vehicle_no;
    }

    public String getBill_date() {
        return bill_date;
    }

    public void setBill_date(String bill_date) {
        this.bill_date = bill_date;
    }
    
    public int getCurrent_km() {
        return current_km;
    }

    public void setCurrent_km(int current_km) {
        this.current_km = current_km;
    }

    public int getNext_service_km() {
        return next_service_km;
    }

    public void setNext_service_km(int next_service_km) {
        this.next_service_km = next_service_km;
    }

    public String getNext_service_date() {
        return next_service_date;
    }

    public void setNext_service_date(String next_service_date) {
        this.next_service_date = next_service_date;
    }

    public double getLabour_charge() {
        return labour_charge;
    }

    public void setLabour_charge(double labour_charge) {
        this.labour_charge = labour_charge;
    }

    public double getTotal_amount() {
        return total_amount;
    }

    public void setTotal_amount(double total_amount) {
        this.total_amount = total_amount;
    }
}