package com.springboot.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;

import com.springboot.dto.AllWaitingBooking;

import jakarta.servlet.http.HttpSession;

public class utilities {

    public static String changeBookingStatus4step(String oldStatus){
        String newStatus = null;
        if(oldStatus.equals("รอชำระเงิน")){
            newStatus = "รอรับผ้า";
        }
        if (oldStatus.equals("รอรับผ้า")) {
            newStatus = "กำลังซัก";
        }
        if (oldStatus.equals("กำลังซัก")) {
            newStatus = "กำลังรีด";
        }
        if (oldStatus.equals("กำลังรีด")) {
            newStatus = "จัดส่งกลับ";
        }
        if (oldStatus.equals("จัดส่งกลับ")) {
            newStatus = "สำเร็จ";
        }
        if (newStatus==null) {
            newStatus = oldStatus;
        }
        return newStatus;
    }
    
    public static String changeBookingStatus3step(String oldStatus) {
        String newStatus = null;
        if (oldStatus.equals("รอชำระเงิน")) {
            newStatus = "รอรับผ้า";
        }
        if (oldStatus.equals("รอรับผ้า")) {
            newStatus = "กำลังซัก";
        }
        if (oldStatus.equals("กำลังซัก")) {
            newStatus = "จัดส่งกลับ";
        }
        if (oldStatus.equals("จัดส่งกลับ")) {
            newStatus = "สำเร็จ";
        }
        if (newStatus == null) {
            newStatus = oldStatus;
        }
        return newStatus;
    }

    
}
