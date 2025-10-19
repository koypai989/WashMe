package com.springboot.repository;

import com.springboot.model.LaundryBooking;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

import com.springboot.dto.AllWaitingBooking;

@Repository 
public interface LaundryBookingRepository extends JpaRepository<LaundryBooking, Integer> {

    @Query("""
            select new com.springboot.dto.AllWaitingBooking(
                lb.id,
                lb.userId,
                lb.pickupDate,
                lb.pickupTime,
                lb.returnDate,
                lb.returnTime,
                lb.service,
                lb.note,
                lb.status,
                case
                  when lb.service = 'ซักผ้าปกติ' then 50
                  when lb.service = 'ซักผ้าด่วน' then 60
                  when lb.service = 'ซักผ้าหนัก' then 100
                  when lb.service = 'รีดผ้า' then 30
                  when lb.service = 'ซักรีด' then 70
                  else 0
                end
            )
            from LaundryBooking lb
            where lb.userId = :userId
              and lb.status = 'รอชำระเงิน'
            order by lb.createdAt desc
            """)
    List<AllWaitingBooking> findAllWaitingBookingsByUserId(@Param("userId") Integer userId);

    List<LaundryBooking> findByUserId(Integer userId);
    Optional<LaundryBooking> findById(Integer bookingId);

    @Query("""
            select new com.springboot.dto.AllWaitingBooking(
                lb.id,
                lb.userId,
                lb.pickupDate,
                lb.pickupTime,
                lb.returnDate,
                lb.returnTime,
                lb.service,
                lb.note,
                lb.status,
                case
                  when lb.service = 'ซักผ้าปกติ' then 50
                  when lb.service = 'ซักผ้าด่วน' then 80
                  when lb.service = 'ซักผ้าหนัก' then 100
                  when lb.service = 'รีดผ้า' then 30
                  when lb.service = 'ซักรีด' then 70
                  else 0
                end
            )
            from LaundryBooking lb
            where lb.id = :bookingId
            """)
    java.util.Optional<AllWaitingBooking> findWaitingBookingViewById(@Param("bookingId") Integer bookingId);

    @Query("""
        select new com.springboot.dto.AllWaitingBooking(
            lb.id,
            lb.userId,
            lb.pickupDate,
            lb.pickupTime,
            lb.returnDate,
            lb.returnTime,
            lb.service,
            lb.note,
            lb.status,
            case
              when lb.service = 'ซักผ้าปกติ' then 50
              when lb.service = 'ซักผ้าด่วน' then 60
              when lb.service = 'ซักผ้าหนัก' then 100
              when lb.service = 'รีดผ้า' then 30
              when lb.service = 'ซักรีด' then 70
              else 0
            end
        )
        from LaundryBooking lb
        where lb.userId = :userId
          and lb.status != 'รอชำระเงิน'
        order by lb.createdAt desc
        """)
    List<AllWaitingBooking> findAllWaitingBookingsIsOkByUserId(@Param("userId") Integer userId);
}