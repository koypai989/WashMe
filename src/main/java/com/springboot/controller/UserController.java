package com.springboot.controller;

import java.io.UnsupportedEncodingException;
import java.security.NoSuchAlgorithmException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.springboot.model.Dormitories;
import com.springboot.model.LaundryBooking;
import com.springboot.model.User;
import com.springboot.service.DormitoriesService;
import com.springboot.service.LaundryBookingService;
import com.springboot.service.UserService;
import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {
	@Autowired
	private LaundryBookingService bookingService;
	@Autowired
	private UserService userService;
	@Autowired
	private DormitoriesService dormitoriesService;
	@Autowired
	private LaundryBookingService laundryBookingService;

	@GetMapping("/")
	public String seed() {
		userService.seedAdminIfNotExist();
		return "redirect:/home";
	}
	

	@PostMapping("/doRegister")
	public ModelAndView register(
			@RequestParam(value = "fullName", required = false) String fullName,
			@RequestParam("email") String email,
			@RequestParam(value = "phone", required = false) String phone,
			@RequestParam(value = "roomNumber", required = false) String roomNumber,
			@RequestParam(value = "dormId", required = false) String dormId,
			@RequestParam(value = "verified", required = false) String verified,
			@RequestParam("password") String password,
			@RequestParam(value = "confirmPassword", required = false) String confirmPassword,
			HttpSession session,RedirectAttributes ra) throws UnsupportedEncodingException, NoSuchAlgorithmException {

		var errors = new java.util.LinkedHashMap<String, String>();

		if (confirmPassword != null && !password.equals(confirmPassword)) {
			errors.put("password", "รหัสผ่านไม่ตรงกัน");
		}

		if (email == null || !email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
			errors.put("email", "อีเมลไม่ถูกต้อง");
		} else if (userService.userContainByEmail(email)) {
			errors.put("email", "อีเมลถูกใช้งานแล้ว");
		}

		if (phone == null || !phone.matches("^\\d{10}$")) {
			errors.put("phone", "เบอร์โทรศัพท์ต้องเป็นตัวเลข 10 หลัก");
		}

		if (dormId == null || dormId.isEmpty()) {
			errors.put("dormId", "กรุณาเลือกหอพัก");
		}

		User user = new User();
		user.setFullName(fullName);
		user.setEmail(email);
		user.setPhone(phone);
		user.setRoomNumber(roomNumber);
		user.setDormId(dormId);
		user.setVerified("true".equalsIgnoreCase(verified) || "on".equalsIgnoreCase(verified));

		if (!errors.isEmpty()) {
			ra.addFlashAttribute("errors", errors);
			ra.addFlashAttribute("user", user);
			return new ModelAndView("redirect:/register");
		}

		String roleReturnAfterRegistry = userService.RegisterUser(user, password);
		if (!roleReturnAfterRegistry.isBlank()) {
			session.setAttribute("userLogin", user.getEmail());
			session.setAttribute("role", roleReturnAfterRegistry);
			session.setAttribute("userId", user.getUserId());
			ra.addFlashAttribute("success", "สมัครบัญชีสำเร็จ");
			return new ModelAndView("redirect:/home");
		} else {
			ra.addFlashAttribute("error", "สมัครสมาชิกไม่สำเร็จ");
			ra.addFlashAttribute("user", user);
			return new ModelAndView("redirect:/register");
		}
	}

	@PostMapping("/doLogin")
	public ModelAndView login(@RequestParam("email") String email, @RequestParam("password") String password,
			HttpSession session) {
		
		
		if (!userService.userContainByEmail(email)) {
			ModelAndView mav = new ModelAndView("login");
			mav.addObject("error", "ไม่มีชื่อผู้ใช้");
			return mav;
		}
		
		boolean isVerify = userService.verify(email, password);
		if (isVerify) {
			ModelAndView mav = new ModelAndView("redirect:/home");
			session.setAttribute("userLogin", userService.getUserByEmail(email).getFullName());
			String role = userService.getUserByEmail(email).getRole();
			if(role.equals("ADMIN")) {
				session.setAttribute("isAdmin", true);
			}
			session.setAttribute("userId", userService.getUserByEmail(email).getUserId());
			return mav;
		} else {
			ModelAndView mav = new ModelAndView("login");
			mav.addObject("error", "รหัสผ่านไม่ถูกต้อง");
			return mav;
		}
	}
	@GetMapping("/doLogout")
	public String Logout(HttpSession session) {
		session.invalidate();
		return "redirect:/login";
	}
	@GetMapping("/UserForAdminPage")
	public ModelAndView UserForAdmin() {
		ModelAndView mav = new ModelAndView("adminManager");
		mav.addObject("userList", userService.getAllUsers());
		return mav;
	}
	
	@GetMapping("/adminManager")
	public ModelAndView adminManager(
			@RequestParam(value = "editUserId", required = false) String editUserId,
			@RequestParam(value = "q", required = false) String q) {
		ModelAndView mav = new ModelAndView("adminManager");

		List<User> users = userService.searchUsersByName(q);
		if (users.size()>0) {
			mav.addObject("userList", users);
		}else{
			mav.addObject("userList", userService.getAllUsers());
		}
		
		mav.addObject("dormList", dormitoriesService.getAllDorms());
		mav.addObject("editUserId", editUserId);
		mav.addObject("q", q);
		mav.addObject("resultCount", users.size());
		return mav;
	}
	@PostMapping("/updateUser")
	public String updateUser(
			@RequestParam("userId") String userId,
			@RequestParam("fullName") String fullName,
			@RequestParam("email") String email,
			@RequestParam("phone") String phone,
			@RequestParam("roomNumber") String roomNumber,
			@RequestParam("dormId") String dormId,
			@RequestParam(value="role", required=false) String role,
			@RequestParam(value="verified", required=false) String verified,
			@RequestParam(value="credit", required=false) String credit,
			HttpSession session) {

		boolean ok = userService.updateUser(
				userId, fullName, email, phone, roomNumber, dormId,
				role, ("on".equalsIgnoreCase(verified)), Long.parseLong(credit));

    	session.setAttribute("err", ok ? "แก้ไขผู้ใช้สำเร็จ" : "แก้ไขไม่สำเร็จ");
    return "redirect:/adminManager";
}
	@PostMapping("/deleteUser")
	public String deleteUser(
			@RequestParam("userId") String userId,
			HttpSession session ) {
		boolean ok = false;
		try {
			int id = Integer.parseInt(userId);
			ok = userService.deleteUser(id);
		} catch (NumberFormatException e) {
			ok = false;
		}
	session.setAttribute("err", ok ? "ลบผู้ใช้สำเร็จ" : "ลบไม่สำเร็จ");
	return "redirect:/adminManager";
}
	

	@PostMapping("/changeUserVerify")
	public String changeUserVerify(
			@RequestParam("userId") String userId) {
		int userIdInt = Integer.parseInt(userId);
		User u = userService.getUserById(userIdInt);
		u.setVerified(u.isVerified() ? false : true);
		userService.saveUser(u);
		return "redirect:/adminManager";
	}
	@GetMapping("/me/profile")
public ModelAndView myProfile(
    @RequestParam(value="edit", required=false) Integer isEdit,
    HttpSession session) {

    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        throw new ResponseStatusException(org.springframework.http.HttpStatus.UNAUTHORIZED, "Please login first");
    }

    // ดึงข้อมูลผู้ใช้
    User user = userService.getUserById(userId);
    Dormitories dorm = null;
    try {
        dorm = dormitoriesService.getDormById(Integer.parseInt(user.getDormId()));
    } catch (Exception e) {}

    List<LaundryBooking> bookings = laundryBookingService.getBookingsByUserId(userId);

    ModelAndView mav = new ModelAndView("profile");
    mav.addObject("user", user);
    if (dorm != null) mav.addObject("dorm", dorm);
    mav.addObject("bookings", bookings);
    mav.addObject("isEdit", isEdit != null && isEdit == 1);

    return mav;
}

	@PostMapping("me/profile/update")
	public String updateMyProfile(
		@RequestParam("fullName") String fullName,
		@RequestParam("phone") String phone,
		@RequestParam("roomNumber") String roomNumber,
		HttpSession session
		) {
		Integer userId = (Integer) session.getAttribute("userId");
		if (userId == null) {
			throw new ResponseStatusException(org.springframework.http.HttpStatus.UNAUTHORIZED, "Please login first");
		}
		User u = userService.getUserById(userId);
		u.setFullName(fullName);
		u.setPhone(phone);
		u.setRoomNumber(roomNumber);
		userService.saveUser(u);
		return "redirect:/me/profile?edit=0";
	}

	@PostMapping("/orderDetail")
	public ModelAndView showOrderHistory(
			@RequestParam("userId") Integer userId,
			HttpSession session) {
			
		
		List<LaundryBooking> bookings = bookingService.getBookingsByUserId(userId);
		ModelAndView mav = new ModelAndView("orderList");
		mav.addObject("bookings", bookings);
		mav.addObject("UID", userId);
		return mav;
	}


	
}
