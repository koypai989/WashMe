<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>หน้าชำระเงิน | WashMe</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-50 min-h-screen">
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

    <h1 class="text-2xl font-semibold text-slate-800 text-center mt-8">หน้าชำระเงิน</h1>
    

  <c:choose>
    <c:when test="${empty bookings}">
      <div class="max-w-3xl mx-auto px-4 py-10">
        <div class="bg-white rounded-2xl shadow p-8 text-center text-slate-600">
          ยังไม่มีคำสั่งที่ต้องชำระเงิน
        </div>
      </div>
    </c:when>
    <c:otherwise>
        <div class="max-w-6xl mx-auto px-4 py-8">
            <h2 class="text-center mb-4">ท่านค้างชำระทั้งหมด <span class="font-semibold">
            <c:out value="${total}"/>
            </span> บาท</h2>

            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
            <!-- ซ้าย: รายการค้างชำระ -->
            <div class="md:col-span-2 space-y-4">
                <c:forEach var="booking" items="${bookings}">
                <div class="bg-white rounded-2xl shadow p-6">
                    <div class="flex items-start justify-between gap-3">
                    <div>
                        <h3 class="text-lg font-semibold text-slate-800">
                        คำสั่งซักผ้า #<c:out value="${booking.bookingId}"/>
                        </h3>
                        <p class="text-sm text-slate-500 mt-1">
                        รับ: <span class="font-medium"><c:out value="${booking.pickupDate}"/></span>
                        <span class="font-medium"><c:out value="${booking.pickupTime}"/></span>
                        · ส่งคืน: <span class="font-medium"><c:out value="${booking.returnDate}"/></span>
                        <span class="font-medium"><c:out value="${booking.returnTime}"/></span>
                        </p>
                    </div>

                    <button type="button"
                            class="px-3 py-2 rounded-md bg-indigo-600 text-white text-sm hover:bg-indigo-700"
                            onclick="selectForPay({
                                id:'${booking.bookingId}',
                                service:'${booking.service}',
                                note:'${booking.note}',
                                pickupDate:'${booking.pickupDate}',
                                pickupTime:'${booking.pickupTime}',
                                returnDate:'${booking.returnDate}',
                                returnTime:'${booking.returnTime}',
                                price:'${empty booking.price ? '' : booking.price}'
                            }, this)">
                        เลือกชำระ
                    </button>
                    </div>

                    <div class="mt-3 grid sm:grid-cols-2 gap-2 text-sm text-slate-700">
                    <p>บริการ: <span class="font-medium"><c:out value="${booking.service}"/></span></p>
                    <p>แพ็กเกจ: <span class="font-medium"><c:out value="${booking.note}"/></span></p>
                    <p class="sm:col-span-2">ราคา:
                        <span class="font-semibold">
                        <c:choose>
                            <c:when test="${not empty booking.price}">
                            <c:out value="${booking.price}"/> บาท
                            </c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                        </span>
                    </p>
                    </div>
                </div>
                </c:forEach>
            </div>

            <!-- ขวา: ชำระเงิน -->
            <div class="md:col-span-1">
                <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

                <div class="max-w-md">
                <div class="relative overflow-hidden rounded-2xl bg-gradient-to-r from-emerald-500 to-teal-500 p-6 shadow-xl text-white">
                    <!-- ไอคอนเงิน -->
                    <div class="absolute -right-6 -top-6 opacity-20">
                    <svg class="w-28 h-28" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                        <path d="M12 1C5.925 1 1 5.925 1 12s4.925 11 11 11 11-4.925 11-11S18.075 1 12 1zm1 17.5v1.25h-2V18.5A5.5 5.5 0 0 1 6.5 13h2A3.5 3.5 0 0 0 12 16.5h0A3.5 3.5 0 0 0 15.5 13h2A5.5 5.5 0 0 1 13 18.5zM7.5 11h-2A5.5 5.5 0 0 1 11 5.5V4.25h2V5.5A5.5 5.5 0 0 1 18.5 11h-2A3.5 3.5 0 0 0 13 7.5h0A3.5 3.5 0 0 0 9.5 11z"/>
                    </svg>
                    </div>

                    <div class="flex items-center gap-2">
                    <span class="inline-flex items-center gap-2 rounded-full bg-white/15 px-3 py-1 text-xs font-medium tracking-wide">
                        <svg class="w-4 h-4" viewBox="0 0 24 24" fill="currentColor"><path d="M12 3l1.546 4.755H18.5l-4 2.905L16.046 16 12 13.095 7.954 16 9.5 10.66l-4-2.905h4.954L12 3z"/></svg>
                        เครดิตคงเหลือ
                    </span>
                    </div>

                    <div class="mt-4">
                    <div class="text-4xl font-bold leading-tight drop-shadow-sm">
                        ฿ <fmt:formatNumber value="${credit}" type="number" minFractionDigits="2" maxFractionDigits="2"/>
                    </div>
                    <p class="mt-1 text-sm text-white/90">พร้อมใช้งานสำหรับการชำระบริการซักรีด</p>
                    </div>

                    <div class="mt-5 flex items-center gap-2">
                    <span class="text-xs bg-white/15 px-2 py-1 rounded-md">สกุลเงิน: THB</span>
                    <span class="text-xs bg-white/15 px-2 py-1 rounded-md">ปลอดภัย • ทันที</span>
                    </div>
                </div>
                </div>

                
                <div class="bg-white rounded-2xl shadow p-6 sticky top-20">
                <h3 class="text-lg font-semibold text-slate-800">ชำระเงิน</h3>

                <div class="mt-4 space-y-2 text-sm text-slate-700">
                    <p>คำสั่ง # <span id="sel-id" class="font-medium">-</span></p>
                    <p>บริการ: <span id="sel-service" class="font-medium">-</span></p>
                    <p>แพ็กเกจ: <span id="sel-note" class="font-medium">-</span></p>
                    <p>รับผ้า: <span id="sel-pick" class="font-medium">-</span></p>
                    <p>ส่งคืน: <span id="sel-return" class="font-medium">-</span></p>
                    <p>ราคา: <span id="sel-price" class="font-semibold">-</span></p>
                </div>

                <form method="post" action="${pageContext.request.contextPath}/payment/process" class="mt-6 space-y-4">
                    <input type="hidden" name="bookingId" id="pay-booking-id"/>

                    <div>
                    <label class="text-sm text-slate-600">วิธีชำระ</label>
                    <select name="method" class="mt-1 w-full border rounded-md px-3 py-2 text-sm">
                        <option value="cash">เงินสด</option>
                        <option value="credit">credit</option>
                    </select>
                    <c:if test="${not empty param.error}">
                        <span class="inline-block px-3 py-2 rounded bg-red-100 text-red-700">
                            <c:out value="${param.error}"/>
                        </span>
                    </c:if>

                    
                    </div>

                    <button type="submit" id="pay-submit"
                            class="w-full px-4 py-2 rounded-lg bg-indigo-600 text-white hover:bg-indigo-700 disabled:opacity-50"
                            disabled>
                    ชำระเงิน
                    </button>
                    <p class="text-xs text-slate-500">* กด “เลือกชำระ” จากรายการทางซ้ายก่อน</p>
                </form>
                </div>
            </div>
            </div>
        </div>

        <script>
            let lastActive;

            function safe(v){ return (v===undefined || v===null || v==='' || v==='null') ? '-' : v; }

            function selectForPay(data, btn){

            if (lastActive) lastActive.classList.remove('ring-2','ring-indigo-300');
            const card = btn.closest('.bg-white');
            card.classList.add('ring-2','ring-indigo-300');
            lastActive = card;

            document.getElementById('sel-id').textContent = safe(data.id);
            document.getElementById('sel-service').textContent = safe(data.service);
            document.getElementById('sel-note').textContent = safe(data.note);
            document.getElementById('sel-pick').textContent = safe(data.pickupDate) + ' ' + safe(data.pickupTime);
            document.getElementById('sel-return').textContent = safe(data.returnDate) + ' ' + safe(data.returnTime);
            document.getElementById('sel-price').textContent = safe(data.price) === '-' ? '-' : (data.price + ' บาท');
            document.getElementById('pay-booking-id').value = data.id || '';
            document.getElementById('pay-submit').disabled = !data.id;
            }
        </script>
        </c:otherwise>

  </c:choose>
  <div>
        
  </div>
  
    <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>
