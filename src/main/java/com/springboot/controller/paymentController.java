package com.springboot.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.springboot.dto.AllWaitingBooking;
import com.springboot.model.LaundryBooking;
import com.springboot.model.User;
import com.springboot.service.LaundryBookingService;
import com.springboot.service.UserService;
import com.springboot.service.utilities;

import jakarta.servlet.http.HttpSession;

@Controller
public class paymentController {
    @Autowired
    private LaundryBookingService laundryBookingService;
    @Autowired 
    private UserService userService;

    @GetMapping("/depositCredit")
    public String depositCredit(){
        return "deposit";
    }


    @GetMapping("/payment")
	public ModelAndView trackingPage(HttpSession session) {
		int userId = (Integer) session.getAttribute("userId");
		List<AllWaitingBooking> allWaitingBookings = laundryBookingService.getAllWaitingBookingsByUserId(userId);
        User user = userService.getUserById((Integer)session.getAttribute("userId"));
		ModelAndView mav = new ModelAndView("payment");
		long total = 0;
		for(AllWaitingBooking b: allWaitingBookings){
			total += b.getPrice();
		}
        List<AllWaitingBooking> noOkBookings = laundryBookingService.getAllWaitingBookingsByUserId(userId);
        List<AllWaitingBooking> OkBookings = laundryBookingService.getAllWaitingBookingsIsOkByUserId(userId);
        session.setAttribute("waitingBookingCountNoPaying", noOkBookings.size());
        session.setAttribute("waitingBookingCountPayed", OkBookings.size());
		mav.addObject("bookings", allWaitingBookings);
		mav.addObject("total", total);
        mav.addObject("credit", user.getCredit());
		return mav;
	}
    @PostMapping("/payment/process")
    public String processPayments(
        @RequestParam("method") String method,
        @RequestParam("bookingId") Integer bookingId,HttpSession session,
        RedirectAttributes ra){

        LaundryBooking lb = laundryBookingService.getBookingsBybookingId(bookingId);
        AllWaitingBooking awb = laundryBookingService.getAllWaitingBookingsById(bookingId);
        System.out.println(awb.getPrice());
        User user = userService.getUserById((Integer)session.getAttribute("userId") );
        if(method.equals("cash")){
            if (lb.getService().equals("ซักรีดพร้อมกัน")) {
                lb.setStatus(utilities.changeBookingStatus4step(lb.getStatus()));
            }else{
                lb.setStatus(utilities.changeBookingStatus3step(lb.getStatus()));
            }
        }else{
            if(user.getCredit()<awb.getPrice()){
                
                ra.addAttribute("error", "credit ไม่เพียงพอ");
                return "redirect:/payment";
            }else{
                user.setCredit(user.getCredit() - awb.getPrice());
                userService.saveUser(user);
                if (lb.getService().equals("ซักรีดพร้อมกัน")) {
                    lb.setStatus(utilities.changeBookingStatus4step(lb.getStatus()));
                } else {
                    lb.setStatus(utilities.changeBookingStatus3step(lb.getStatus()));
                }
            }
        }
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId != null) {

            List<AllWaitingBooking> noOkBookings = laundryBookingService.getAllWaitingBookingsByUserId(userId);
            List<AllWaitingBooking> OkBookings = laundryBookingService.getAllWaitingBookingsIsOkByUserId(userId);
            session.setAttribute("waitingBookingCountNoPaying", noOkBookings.size());
            session.setAttribute("waitingBookingCountPayed", OkBookings.size());

        }
        laundryBookingService.save(lb);
        ra.addFlashAttribute("success", "ทำรายการสำเร็จ");
        return "redirect:/payment";
    } 

}
