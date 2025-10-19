package com.springboot.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "dormitories")
public class Dormitories {
    @Id
    @Column(name = "dorm_id", nullable = false, length = 64)
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int dormId;
    @Column(name = "dorm_name", length = 100)
    private String dormName;
    @Column(name = "address", length = 255)
    private String address;
    @Column(name = "manager_name", length = 100)
    private String managerName;
    @Column(name = "contact_number", length = 20)
    private String contactNumber;
    @Column(name = "img_name", length = 255)
    private String imgName;

    public Dormitories() {}

    public Dormitories(int dormId, String dormName, String address, String managerName, String contactNumber) {
        this.dormId = dormId;
        this.dormName = dormName;
        this.address = address;
        this.managerName = managerName;
        this.contactNumber = contactNumber;
    }

    public int getDormId() {
        return dormId;
    }

    public void setDormId(int dormId) {
        this.dormId = dormId;
    }

    public String getDormName() {
        return dormName;
    }

    public void setDormName(String dormName) {
        this.dormName = dormName;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getManagerName() {
        return managerName;
    }

    public void setManagerName(String managerName) {
        this.managerName = managerName;
    }

    public String getContactNumber() {
        return contactNumber;
    }

    public void setContactNumber(String contactNumber) {
        this.contactNumber = contactNumber;
    }
    
    public String getImgName() {
        return imgName;
    }

    public void setImgName(String imgName) {
        this.imgName = imgName;
    }
}
