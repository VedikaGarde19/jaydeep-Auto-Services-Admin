package com.pojo;

public class BillServiceBean {

    private int bill_service_id;
    private int bill_id;

    private String service_name;
    private double service_charge;

    public int getBill_service_id() {
        return bill_service_id;
    }

    public void setBill_service_id(int bill_service_id) {
        this.bill_service_id = bill_service_id;
    }

    public int getBill_id() {
        return bill_id;
    }

    public void setBill_id(int bill_id) {
        this.bill_id = bill_id;
    }

    public String getService_name() {
        return service_name;
    }

    public void setService_name(String service_name) {
        this.service_name = service_name;
    }

    public double getService_charge() {
        return service_charge;
    }

    public void setService_charge(double service_charge) {
        this.service_charge = service_charge;
    }
}