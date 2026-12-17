package com.pojo;

import java.util.ArrayList;

public class vehicleBean
{
    private int vehicle_id;
    private int customer_id;

    private String vehicle_no;
    private String vehicle_name;
    private String company;
    private String model;

    public vehicleBean()
    {

    }

    public int getVehicle_id()
    {
        return vehicle_id;
    }

    public void setVehicle_id(int vehicle_id)
    {
        this.vehicle_id = vehicle_id;
    }

    public int getCustomer_id()
    {
        return customer_id;
    }

    public void setCustomer_id(int customer_id)
    {
        this.customer_id = customer_id;
    }

    public String getVehicle_no()
    {
        return vehicle_no;
    }

    public void setVehicle_no(String vehicle_no)
    {
        this.vehicle_no = vehicle_no;
    }

    public String getVehicle_name()
    {
        return vehicle_name;
    }

    public void setVehicle_name(String vehicle_name)
    {
        this.vehicle_name = vehicle_name;
    }

    public String getCompany()
    {
        return company;
    }

    public void setCompany(String company)
    {
        this.company = company;
    }

    public String getModel()
    {
        return model;
    }

    public void setModel(String model)
    {
        this.model = model;
    }
    
    private String customer_name;

    public String getCustomer_name()
    {
        return customer_name;
    }

    public void setCustomer_name(String customer_name)
    {
        this.customer_name = customer_name;
    }
    
}