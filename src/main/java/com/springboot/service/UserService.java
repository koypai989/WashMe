package com.springboot.service;

import java.io.UnsupportedEncodingException;
import java.security.NoSuchAlgorithmException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.springboot.model.User;
import com.springboot.repository.UserRepository;
@Service
public class UserService {
	@Autowired
	private UserRepository userRepo;

	private PasswordUtil passwordUtil = PasswordUtil.getInstance();
	
	public List<User> getAllUsers() {
		return userRepo.findAll();
	}
	
	public boolean userContainByEmail(String Email) {
        if (Email == null) return false;
        return userRepo.existsByEmail(Email.trim());
    }
	
	public void seedAdminIfNotExist() {
		String adminEmail = "admin@gmail.com";
		if (!userContainByEmail(adminEmail)) {
			User adminUser = new User();
			adminUser.setFullName("Admin");
			adminUser.setEmail(adminEmail);
			adminUser.setVerified(true);
			adminUser.setRole("ADMIN");
			try {
				RegisterUser(adminUser, "admin1234");
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
	}
	public String RegisterUser(User user, String passwordRaw)
			throws UnsupportedEncodingException, NoSuchAlgorithmException {
		if (user == null || passwordRaw == null)
			return null;
		try {
			String salt = passwordUtil.createSalt();
			String hash = passwordUtil.createPassword(passwordRaw, salt);

			user.setPasswordSalt(salt);
			user.setPasswordHash(hash);
			userRepo.save(user);
		} catch (Exception e) {
			return null;
		}

		return "USER";
	}

	public boolean verify(String email, String password) {
		 if (email == null || password == null) return false;
		try {
			User user = userRepo.findByEmail(email);
			String salt = user.getPasswordSalt();
            String newHash = passwordUtil.createPassword(password, salt);
            String InDataBaseHash = userRepo.findByEmail(email).getPasswordHash();
            if(newHash.equals(InDataBaseHash)) {
            	return true;
            }else {
            	return false;
            }
            
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
		
	}
	public User getUserByEmail(String email) {
		if (email == null) return null;
		return userRepo.findByEmail(email);
	}
	
	public User getUserById(Integer id) {
		if (id == null)
			return null;
		return userRepo.findByUserId(id);
	}
	
	public boolean updateUser(String userId, String fullName, String email,
			String phone, String roomNumber, String dormId,
			String role, boolean verified, long credit) {
		try {
			int id = Integer.parseInt(userId);
			User u = userRepo.findByUserId(id);
			if (u == null)
				return false;

			u.setFullName(fullName);
			u.setEmail(email);
			u.setPhone(phone);
			u.setRoomNumber(roomNumber);
			u.setDormId(dormId);
			if (role != null)
				u.setRole(role);
			u.setVerified(verified);
			u.setCredit(credit);

			userRepo.save(u);
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	public boolean deleteUser(int id) {
		try {
			User u = userRepo.findByUserId(id);
			if (u == null)
				return false;

			userRepo.deleteById(id);
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	public void saveUser(User u) {
		userRepo.save(u);
	}
	
	public List<User> searchUsersByName(String q) {
		if (q == null || q.trim().isEmpty()) {
			return userRepo.findAll();
		}
		return userRepo.findByFullNameContainingIgnoreCaseOrderByFullNameAsc(q.trim());
	}

}
