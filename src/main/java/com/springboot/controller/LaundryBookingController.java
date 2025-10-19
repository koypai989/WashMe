package com.springboot.controller;

import com.springboot.dto.AllWaitingBooking;
import com.springboot.model.LaundryBooking;
import com.springboot.model.User;
import com.springboot.service.LaundryBookingService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.springboot.service.UserService;
import com.springboot.service.utilities;

import java.util.List;

@Controller
@RequestMapping("/booking")
public class LaundryBookingController {


    @Autowired
    private LaundryBookingService laundryBookingService;
    @Autowired
    private UserService userService;

    @GetMapping("/new")
    public ModelAndView showBookingForm(HttpSession session) {
        ModelAndView mav = new ModelAndView("booking");
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            mav.addObject("error", "กรุณาเข้าสู่ระบบก่อนทำรายการ");
            return new ModelAndView("redirect:/login"); 
        }
        User user = userService.getUserById(userId);
        if(!user.isVerified()){
            mav.addObject("IsUnVerified", user.isVerified() ? false : true );
        }
        mav.addObject("booking", new LaundryBooking());
        mav.addObject("user", user);
        return mav;
    }


    @PostMapping("/save")
    public String saveBooking(
            @RequestParam("service") String service,
            @RequestParam("pickupDate") String pickupDate,
            @RequestParam("pickupTime") String pickupTime,
            @RequestParam("returnDate") String returnDate,
            @RequestParam("returnTime") String returnTime,
            @RequestParam(value = "note", required = false) String note,
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("phone") String phone,
            HttpSession session,
            RedirectAttributes ra) {
        Integer userIdObj = (Integer) session.getAttribute("userId");
        if (userIdObj == null) {
            ra.addFlashAttribute("error", "กรุณาเข้าสู่ระบบก่อนทำรายการ");
            return "redirect:/login";
        }
        if (pickupTime.isBlank() && returnTime.isBlank()) {
            ra.addFlashAttribute("timeErr", "กรุณาเลือกเวลา");
            return "redirect:/booking/new";
        }
        LaundryBooking booking = new LaundryBooking(
            userIdObj,  
            pickupDate, 
            pickupTime, 
            returnDate, 
            returnTime, 
            service, 
            note, 
            name, 
            email,
            phone);
        
        laundryBookingService.save(booking);
        ra.addFlashAttribute("success", "ส่งคำสั่งจองเรียบร้อย");
        return "redirect:/home";
    }

     @GetMapping("/detail/{id}")
    public ModelAndView showBookingDetail(@PathVariable int id) {
        ModelAndView mav = new ModelAndView("bookingDetail");
        mav.addObject("booking", laundryBookingService.findById(id));
        return mav;
    }

    @GetMapping("/tracking")
    public ModelAndView trackOrder(@RequestParam("bookingId") int bookingId,
    @RequestParam(value ="userId",required=false)String UID) {
        LaundryBooking booking = laundryBookingService.getBookingsBybookingId(bookingId);
        ModelAndView mav = new ModelAndView("orderTracking");
        mav.addObject("status", booking.getStatus());
        mav.addObject("service", booking.getService());
        mav.addObject("booking", booking);
        if(!(UID == null)){
            mav.addObject("UID", UID);
        }
        return mav;
    }

    @GetMapping("/history")
    public ModelAndView showBookingHistory(HttpSession session) {
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            return new ModelAndView("redirect:/login");
        }

        List<LaundryBooking> bookings = laundryBookingService.getBookingsByUserId(userId);

        ModelAndView mav = new ModelAndView("orderList");
        mav.addObject("bookings", bookings);
        return mav;
    }
    
    @PostMapping("/update")
    public String updateStatus(@RequestParam("userId") Integer userId,
    @RequestParam("status") String status,
    @RequestParam("bookingId") Integer bookingId,
    HttpSession session,RedirectAttributes ra){
        if(status.equals("รอชำระเงิน")){
            ra.addAttribute("error", "ลูกค้ายังไม่ได้ชำระเงิน");
        }
        LaundryBooking lb = laundryBookingService.getBookingsBybookingId(bookingId);
        User user = userService.getUserById((Integer)session.getAttribute("userId"));
            if (lb.getService().equals("ซักรีดพร้อมกัน")) {
                lb.setStatus(utilities.changeBookingStatus4step(lb.getStatus()));
            }else{
                lb.setStatus(utilities.changeBookingStatus3step(lb.getStatus()));
            }
            laundryBookingService.save(lb);
        return "redirect:/booking/tracking?bookingId="+bookingId;
    }
    
    


}
