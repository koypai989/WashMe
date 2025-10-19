<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>หน้าชำระเงิน | WashMe</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body class="bg-slate-50 min-h-screen flex flex-col font-sans">
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

  <!-- แจ้งเตือนเมื่อชำระเงินสำเร็จ -->
  <c:if test="${not empty success}">
    <script>
      window.addEventListener('DOMContentLoaded', () => {
        Swal.fire({
          toast: true,
          position: 'top-end',
          icon: 'success',
          title: 'ชำระเงินสำเร็จ!',
          showConfirmButton: false,
          timer: 2500,
          timerProgressBar: true
        });
      });
    </script>
  </c:if>

  <main class="flex-grow max-w-6xl mx-auto px-4 py-12">
    <h1 class="text-3xl font-bold text-center text-slate-800 mb-2">💰 หน้าชำระเงิน</h1>
    <p class="text-center text-slate-500 mb-10">
      ท่านค้างชำระทั้งหมด 
      <span class="font-semibold text-indigo-600"><c:out value="${total}"/></span> บาท
    </p>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">

      <!-- ซ้าย: รายการคำสั่งที่ต้องชำระ -->
      <div class="lg:col-span-2 space-y-4">
        <c:choose>
          <c:when test="${empty bookings}">
            <div class="bg-white rounded-2xl shadow p-8 text-center text-slate-600 border border-dashed">
              ไม่มีคำสั่งที่ต้องชำระเงิน
            </div>
          </c:when>
          <c:otherwise>
            <c:forEach var="booking" items="${bookings}">
              <div class="bg-white rounded-2xl shadow-md hover:shadow-xl transition p-6 border border-transparent hover:border-indigo-200">
                <div class="flex justify-between items-start">
                  <div>
                    <h3 class="text-lg font-bold text-indigo-700">
                      คำสั่งซักผ้า #<c:out value="${booking.bookingId}"/>
                    </h3>
                    <p class="text-sm text-slate-500 mt-1">
                      รับ: <c:out value="${booking.pickupDate}"/> <c:out value="${booking.pickupTime}"/>
                      · ส่งคืน: <c:out value="${booking.returnDate}"/> <c:out value="${booking.returnTime}"/>
                    </p>
                  </div>
                  <button type="button"
                          class="px-4 py-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700 transition shadow"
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

                <div class="mt-4 grid sm:grid-cols-2 text-sm text-slate-700 gap-1">
                  <p>บริการ: <span class="font-medium"><c:out value="${booking.service}"/></span></p>
                  <p>รายละเอียด: <span class="font-medium"><c:out value="${booking.note}"/></span></p>
                  <p class="sm:col-span-2">ราคา: 
                    <span class="font-semibold text-indigo-600">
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
          </c:otherwise>
        </c:choose>
      </div>

      <!-- ขวา: การ์ดสรุปและฟอร์มชำระ -->
      <div class="lg:col-span-1 space-y-6">
        <div class="bg-gradient-to-r from-emerald-500 to-teal-500 text-white rounded-2xl p-6 shadow-lg relative overflow-hidden">
          <div class="absolute -right-6 -top-6 opacity-20">
            <svg class="w-28 h-28" fill="currentColor" viewBox="0 0 24 24">
              <path d="M12 1C5.9 1 1 5.9 1 12s4.9 11 11 11 11-4.9 11-11S18.1 1 12 1zM13 18.5v1.25h-2V18.5A5.5 5.5 0 016.5 13h2A3.5 3.5 0 0012 16.5A3.5 3.5 0 0015.5 13h2A5.5 5.5 0 0113 18.5z" />
            </svg>
          </div>
          <p class="text-sm opacity-80 mb-1">เครดิตคงเหลือ</p>
          <div class="text-4xl font-bold drop-shadow">
            ฿ <fmt:formatNumber value="${credit}" type="number" minFractionDigits="2" maxFractionDigits="2"/>
          </div>
          <p class="text-sm mt-1 text-white/90">พร้อมใช้งานสำหรับการชำระบริการซักรีด</p>
        </div>

        <div class="bg-white rounded-2xl shadow-md p-6 border border-slate-100">
          <h3 class="text-lg font-semibold text-slate-800 mb-4">รายละเอียดการชำระเงิน</h3>

          <div class="space-y-2 text-sm text-slate-700 mb-4">
            <p>คำสั่ง # <span id="sel-id" class="font-medium">-</span></p>
            <p>บริการ: <span id="sel-service" class="font-medium">-</span></p>
            <p>แพ็กเกจ: <span id="sel-note" class="font-medium">-</span></p>
            <p>รับผ้า: <span id="sel-pick" class="font-medium">-</span></p>
            <p>ส่งคืน: <span id="sel-return" class="font-medium">-</span></p>
            <p>ราคา: <span id="sel-price" class="font-semibold text-indigo-600">-</span></p>
          </div>

          <form method="post" action="${pageContext.request.contextPath}/payment/process" class="space-y-4">
            <input type="hidden" name="bookingId" id="pay-booking-id"/>

            <div>
              <label class="text-sm text-slate-600">วิธีชำระ</label>
              <select name="method" class="mt-1 w-full border rounded-md px-3 py-2 text-sm focus:ring-2 focus:ring-indigo-400">
                <option value="cash">เงินสด</option>
                <option value="credit">เครดิต</option>
              </select>
            </div>

            <button type="submit" id="pay-submit"
                    class="w-full py-3 rounded-xl bg-indigo-600 text-white font-medium hover:bg-indigo-700 transition disabled:opacity-50"
                    disabled>
              ชำระเงิน
            </button>
            <p class="text-xs text-slate-500 text-center">* กรุณากด “เลือกชำระ” จากรายการทางซ้ายก่อน</p>
          </form>
        </div>
      </div>
    </div>
  </main>

  <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>

  <script>
    let lastActive;
    function safe(v){ return (v===undefined||v===null||v===''||v==='null')?'-':v; }
    function selectForPay(data, btn){
      if(lastActive) lastActive.classList.remove('ring-2','ring-indigo-300');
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
</body>
</html>
