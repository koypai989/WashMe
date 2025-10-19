package com.springboot.controller;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.springboot.dto.AllWaitingBooking;
import com.springboot.model.Dormitories;
import com.springboot.model.LaundryBooking;
import com.springboot.model.User;
import com.springboot.service.DormitoriesService;
import com.springboot.service.LaundryBookingService;
import com.springboot.service.UserService;

import ch.qos.logback.core.model.Model;
import jakarta.servlet.http.HttpSession;

@Controller
public class PageController {
	@Autowired
	private DormitoriesService dormitoriesService;
	@Autowired
	private UserService userService;
	@Autowired
	private LaundryBookingService laundryBookingService;

	@GetMapping("/register")
	public ModelAndView showRegisterPage() {
		ModelAndView mav = new ModelAndView("register");
		mav.addObject("dormList", dormitoriesService.getAllDorms());

		return mav;
	}
	@GetMapping("/login")
	public String loginPage() {
		return "login";
	}
	
	@GetMapping("/home")
	public String homePage(HttpSession session) {
		Integer userId = (Integer) session.getAttribute("userId");
		if (userId != null) {

			List<AllWaitingBooking> noOkBookings = laundryBookingService.getAllWaitingBookingsByUserId(userId);
			List<AllWaitingBooking> OkBookings = laundryBookingService.getAllWaitingBookingsIsOkByUserId(userId);
			session.setAttribute("waitingBookingCountNoPaying", noOkBookings.size());
			session.setAttribute("waitingBookingCountPayed", OkBookings.size());
		}
		return "home";
	}

	@GetMapping("/goDormManager")
	public ModelAndView dormManagerPage() {
		ModelAndView mav = new ModelAndView("dormManager");
		mav.addObject("dormList", dormitoriesService.getAllDorms());
		mav.addObject("isWannaAddDorm", false);
		return mav;
	}

	@GetMapping("/goAdminManager")
	public String adminManagerPage() {
		return "redirect:/UserForAdminPage";
	}
    
	
	@GetMapping("/profile")
	public ModelAndView profilePage(@RequestParam("userId") Integer id,HttpSession session) {
		User user = userService.getUserById(id);
		Dormitories dorm = null;
		ModelAndView mav = new ModelAndView("profile");

		try {
			dorm = dormitoriesService.getDormById(Integer.parseInt(user.getDormId()));
		} catch (Exception e) {

		}
		List<LaundryBooking> bookings = laundryBookingService.getBookingsByUserId(id);
		Integer userId = (Integer) session.getAttribute("userId");
		if (userId != null) {

			List<AllWaitingBooking> noOkBookings = laundryBookingService.getAllWaitingBookingsByUserId(userId);
			List<AllWaitingBooking> OkBookings = laundryBookingService.getAllWaitingBookingsIsOkByUserId(userId);
			session.setAttribute("waitingBookingCountNoPaying", noOkBookings.size());
			session.setAttribute("waitingBookingCountPayed", OkBookings.size());

		}
		mav.addObject("user", user);
		mav.addObject("dorm", dorm);
		mav.addObject("isEdit", false);
		mav.addObject("bookings", bookings);
		return mav;
	}

	
	

}
