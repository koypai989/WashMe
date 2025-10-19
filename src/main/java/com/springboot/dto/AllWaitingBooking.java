package com.springboot.dto;

public class AllWaitingBooking {
    private int bookingId;
    private int userId;
    private String pickupDate;
    private String pickupTime;
    private String returnDate;
    private String returnTime;
    private String service;
    private String status;
    private String note;
    private long price;


    public AllWaitingBooking(int bookingId, int userId,
            String pickupDate, String pickupTime,
            String returnDate, String returnTime,
            String service, String note, String status
            ,long price) {
        this.bookingId = bookingId;
        this.userId = userId;
        this.pickupDate = pickupDate;
        this.pickupTime = pickupTime;
        this.returnDate = returnDate;
        this.returnTime = returnTime;
        this.service = service;
        this.note = note;
        this.status = status;
        this.price = price;
    }
    
    public long getPrice() {
        return price;
    }

    public void setPrice(long price) {
        this.price = price;
    }
    public int getBookingId() {
        return bookingId;
    }

    public int getUserId() {
        return userId;
    }

    public String getPickupDate() {
        return pickupDate;
    }

    public String getPickupTime() {
        return pickupTime;
    }

    public String getReturnDate() {
        return returnDate;
    }

    public String getReturnTime() {
        return returnTime;
    }

    public String getService() {
        return service;
    }

    public String getNote() {
        return note;
    }
}
