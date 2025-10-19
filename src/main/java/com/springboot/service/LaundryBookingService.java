package com.springboot.service;

import com.springboot.dto.AllWaitingBooking;
import com.springboot.model.LaundryBooking;
import com.springboot.repository.LaundryBookingRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class LaundryBookingService {

    @Autowired
    private LaundryBookingRepository bookingRepo;

    public List<LaundryBooking> getAllBookings() {
        return bookingRepo.findAll();
    }

    public LaundryBooking save(LaundryBooking booking) {
        return bookingRepo.save(booking);
    }
    public List<LaundryBooking> getBookingsByUserId(int userId) {
        return bookingRepo.findAll().stream()
                .filter(booking -> booking.getUserId() == userId)
                .toList();
    }
    
    public List<AllWaitingBooking> getAllWaitingBookingsByUserId(Integer userId) {
        return bookingRepo.findAllWaitingBookingsByUserId(userId);
    }
    
    public List<AllWaitingBooking> getAllWaitingBookingsIsOkByUserId(Integer userId) {

        return bookingRepo.findAllWaitingBookingsIsOkByUserId(userId);
    }

    public List<LaundryBooking> findByUserId(int userId) {
        return bookingRepo.findByUserId(userId);
    }

    public LaundryBooking findById(int id) {
        return bookingRepo.findById(id).orElse(null);
    }

    public LaundryBooking getBookingsBybookingId(Integer bookingId) {
        return bookingRepo.findById(bookingId).orElseThrow();
    }

    public AllWaitingBooking getAllWaitingBookingsById(Integer bookingId) {
        return bookingRepo.findWaitingBookingViewById(bookingId).orElseThrow();
    }

    
}
