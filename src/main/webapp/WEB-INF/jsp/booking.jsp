<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>จองบริการซักรีด | WashMe</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<script src="https://cdn.tailwindcss.com"></script>

<script>
  tailwind.config = {
    theme: {
      extend: {
        fontFamily: {
          sans: ['Poppins', 'sans-serif'],
        },
        colors: {
          'primary': '#4f46e5', // สีม่วง Indigo
          'primary-dark': '#4338ca',
          'pickup': '#3b82f6', // Blue-500
          'return': '#10b981', // Emerald-500
          'note': '#f59e0b', // Amber-500
          'accent': '#10b981', // Emerald-500 สำหรับ Checkmark
        },
        boxShadow: {
            'custom': '0 10px 30px rgba(0, 0, 0, 0.08), 0 4px 10px rgba(0, 0, 0, 0.05)',
            'card-hover': '0 15px 40px rgba(0, 0, 0, 0.15)',
        }
      }
    }
  }
</script>

<style>
  /* สไตล์พื้นหลังที่เข้ากันกับหน้าอื่น */
  .fancy-bg {
    background: linear-gradient(135deg, #e0f2f1 0%, #dbeafe 100%);
  }
  .card-shadow {
    box-shadow: 0 10px 25px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
  }
  /* สไตล์สำหรับ input date/text/email */
  .custom-input {
    @apply mt-1 block w-full rounded-xl border border-slate-300 bg-white px-4 py-3
           text-slate-900 placeholder-slate-400 appearance-none transition duration-150
           focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary;
  }
  /* สไตล์สำหรับ textarea (ปรับปรุงใหม่) */
  .custom-textarea {
    @apply w-full border-2 border-slate-300 rounded-xl p-4 focus:ring-2 focus:ring-note focus:border-note transition text-slate-700 placeholder-slate-500 resize-y;
  }

  /* **สไตล์สำหรับ Service Card ที่ปรับปรุงใหม่ (Minimalist)** */
  .service-card-div {
    @apply p-5 border-2 border-slate-200 rounded-2xl bg-white transition-all duration-300 hover:border-slate-400 hover:shadow-custom h-full flex flex-col justify-between;
  }
  .peer:checked + .service-card-div {
    @apply border-primary bg-primary text-white shadow-xl shadow-primary/30 transform scale-[1.03] z-10;
  }
  .peer:checked + .service-card-div .detail-text {
     @apply text-indigo-200;
  }
  .peer:checked + .service-card-div .price-text,
  .peer:checked + .service-card-div .title-text {
     @apply text-white;
  }
  .price-text {
      @apply text-primary font-black;
  }
  .title-text {
      @apply text-slate-800 font-extrabold;
  }
</style>

<script>
// JavaScript ส่วน Date/Time ที่คุณแจ้งว่าโอเคแล้ว (คงไว้)
document.addEventListener("DOMContentLoaded", function() {
    const formatDate = (d) => d.toISOString().split('T')[0];
    const pickupDate = document.querySelector("input[name='pickupDate']");
    const returnDate = document.querySelector("input[name='returnDate']");
    const pickupTimes = document.querySelectorAll(".pickup .time-slot");
    const returnTimes = document.querySelectorAll(".return .time-slot");
    const today = new Date();
    const maxDate = new Date();
    maxDate.setDate(today.getDate() + 5);

    pickupDate.min = formatDate(today);
    pickupDate.max = formatDate(maxDate);
    if (!pickupDate.value) pickupDate.value = formatDate(today);

    const tomorrow = new Date(today);
    tomorrow.setDate(today.getDate() + 1);
    
    returnDate.min = formatDate(tomorrow);
    returnDate.max = formatDate(new Date(today.getFullYear(), today.getMonth(), today.getDate() + 5));
    if (!returnDate.value) returnDate.value = formatDate(tomorrow);
    
    pickupDate.addEventListener("change", function() {
        const d = new Date(pickupDate.value);
        const minR = new Date(d); minR.setDate(d.getDate() + 1);
        const maxR = new Date(d); maxR.setDate(d.getDate() + 5);
        returnDate.min = formatDate(minR);
        returnDate.max = formatDate(maxR);
        if (new Date(returnDate.value) < minR || new Date(returnDate.value) > maxR) {
            returnDate.value = formatDate(minR);
        }
        updateReturnTimeAvailability(); 
    });
    
    returnDate.addEventListener("change", updateReturnTimeAvailability);

    const timeMap = {
        '8-9 AM': 8, '9-10 AM': 9, '10-11 AM': 10, '11-12 AM': 11,
        '12-1 PM': 12, '1-2 PM': 13, '2-3 PM': 14, '3-4 PM': 15,
        '4-5 PM': 16, '5-6 PM': 17, '6-7 PM': 18, '7-8 PM': 19
    };
    
    const pickupTimeInput = document.querySelector("input[name='pickupTime']");
    const returnTimeInput = document.querySelector("input[name='returnTime']");
    
    function updateReturnTimeAvailability() {
        const pickupTimeText = pickupTimeInput.value;
        const pickupHour = timeMap[pickupTimeText];
        const pickupDay = new Date(pickupDate.value);
        const returnDay = new Date(returnDate.value);
        if (!pickupTimeText) return; 

        let firstAvailableSlot = null;
        let isCurrentReturnTimeInvalid = true;

        returnTimes.forEach(slot => {
            const hour = timeMap[slot.innerText];
            const diff = (returnDay - pickupDay) / (1000 * 60 * 60) + (hour - pickupHour);
            
            if (diff < 24) {
                slot.classList.add("opacity-40", "cursor-not-allowed", "bg-red-50", "text-red-400");
                slot.classList.remove("hover:bg-return/10", "bg-gray-100");
                slot.onclick = null;
            } else {
                slot.classList.remove("opacity-40", "cursor-not-allowed", "bg-red-50", "text-red-400");
                slot.classList.add("hover:bg-return/10", "bg-gray-100");
                slot.setAttribute("onclick", "selectTime('return', this)");
                
                if (!firstAvailableSlot) {
                    firstAvailableSlot = slot;
                }
                
                if (returnTimeInput.value === slot.innerText) {
                    isCurrentReturnTimeInvalid = false;
                }
            }
        });
        
        if (isCurrentReturnTimeInvalid && firstAvailableSlot) {
             selectTime('return', firstAvailableSlot);
        }
    }


    window.selectTime = function(group, element) {
        if (element.classList.contains("cursor-not-allowed")) return; 

        const color = group === "pickup" ? "bg-pickup" : "bg-return";
        const ringColor = group === "pickup" ? "ring-pickup" : "ring-return";

        document.querySelectorAll("." + group + " .time-slot").forEach(e => {
            e.classList.remove("text-white", "bg-pickup", "bg-return", "ring-2", "ring-offset-2", "ring-pickup", "ring-return");
            if (group === "pickup") {
                e.classList.add("bg-gray-100", "hover:bg-pickup/10");
            } else {
                e.classList.add("bg-gray-100", "hover:bg-return/10");
            }
        });

        element.classList.add(color, "text-white", "ring-2", "ring-offset-2", ringColor);
        element.classList.remove("bg-gray-100", "hover:bg-pickup/10", "hover:bg-return/10");


        document.querySelector("input[name='" + group + "Time']").value = element.innerText;

        if (group === "pickup") {
             updateReturnTimeAvailability();
        }
    };
    
    // Initial selection logic
    const initialPickupSlot = document.querySelector(".pickup .time-slot");
    if (initialPickupSlot && !pickupTimeInput.value) {
        selectTime('pickup', initialPickupSlot);
    } else if (pickupTimeInput.value) {
        const selectedSlot = Array.from(pickupTimes).find(slot => slot.innerText === pickupTimeInput.value);
        if (selectedSlot) selectTime('pickup', selectedSlot);
    }
    
    if (returnTimeInput.value) {
        const selectedSlot = Array.from(returnTimes).find(slot => slot.innerText === returnTimeInput.value);
        if (selectedSlot) selectTime('return', selectedSlot);
    } else {
        updateReturnTimeAvailability();
    }
});
</script>

</head>
<body class="fancy-bg text-slate-800 font-sans min-h-screen flex flex-col antialiased" >
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>
<main class="flex-grow flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8">
  <div class="w-full max-w-4xl bg-white card-shadow rounded-3xl p-10 sm:p-12 transition duration-500 hover:shadow-custom">
    <h1 class="text-3xl font-extrabold text-primary text-center mb-10">
      <span class="inline-flex items-center p-3 rounded-full bg-primary/10">
        <svg class="w-8 h-8 text-primary" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
      </span>
      <span class="ml-3">ยืนยันการจองบริการซักรีด</span>
    </h1>

    <form method="post" action="${pageContext.request.contextPath}/booking/save" class="space-y-12">

      <fieldset>
        <legend class="text-xl font-bold border-l-4 border-primary pl-4 mb-6">1. เลือกประเภทบริการ</legend>
        <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-5 gap-4">
          
          <c:set var="serviceList" value="${[
            ['ซักผ้าปกติ', '50 บาท', 'มากที่สุด5กิโลกรัม', 'เหมาะสำหรับผ้าทั่วไป', ''],
            ['ซักผ้าด่วน', '80 บาท', 'มากที่สุด5กิโลกรัม', 'รับ-ส่งภายในวันเดียว', ''],
            ['ซักผ้าหนัก', '100 บาท', 'มากที่สุด10กิโลกรัม', 'เหมาะกับผ้าหนา / ผ้านวม', ''],
            ['รีดผ้า', '30 บาท', 'มากที่สุด5กิโลกรัม', 'บริการรีดเรียบ ผ้าหอม', ''],
            ['ซักรีดพร้อมกัน', '70 บาท', 'มากที่สุด5กิโลกรัม', 'ครบทั้งซักและรีด', 'col-span-2 md:col-span-3 lg:col-span-1']
          ]}"/>

          <c:forEach var="service" items="${serviceList}" varStatus="loop">
            <label class="cursor-pointer ${service[4]} relative">
              <input type="radio" name="service" value="${service[0]}" class="hidden peer" ${loop.index eq 0 ? 'checked' : ''}>
              <div class="service-card-div text-center">
                  <div class="title-text text-lg font-extrabold mb-1">${service[0]}</div>
                  <div class="price-text text-2xl font-black">${service[1]}</div>
                  
                  <div class="mt-2 space-y-0.5">
                    <div class="text-sm font-medium detail-text text-slate-600">${service[2]}</div>
                    <div class="text-xs opacity-90 detail-text text-slate-500">${service[3]}</div>
                  </div>
              </div>
               <div class="absolute top-3 right-3 w-6 h-6 rounded-full border-2 border-slate-300 bg-white flex items-center justify-center transition duration-300 peer-checked:border-white peer-checked:bg-accent peer-checked:shadow-md">
                 <svg class="w-4 h-4 text-white opacity-0 transition duration-300 peer-checked:opacity-100" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7"></path></svg>
              </div>
            </label>
          </c:forEach>
          
        </div>
      </fieldset>

      <fieldset>
        <legend class="text-xl font-bold border-l-4 border-pickup pl-4 mb-6">2. วันและเวลา <span class="text-pickup">เข้ารับผ้า</span></legend>
        <label for="pickupDate" class="font-medium block mb-2">วันเข้ารับ <span class="text-red-500">*</span></label>
        <input type="date" id="pickupDate" name="pickupDate" required class="custom-input">

        <p class="font-medium mt-6 mb-3">ช่วงเวลาเข้ารับ <span class="text-red-500">*</span></p>
        <div class="grid grid-cols-4 sm:grid-cols-6 lg:grid-cols-6 xl:grid-cols-6 gap-3 pickup">
          <c:forEach var="t" items="${['8-9 AM','9-10 AM','10-11 AM','11-12 AM','12-1 PM','1-2 PM','2-3 PM','3-4 PM','4-5 PM','5-6 PM','6-7 PM','7-8 PM']}">
            <div class="time-slot bg-gray-100 hover:bg-pickup/10 text-center py-2.5 rounded-xl cursor-pointer font-medium shadow-sm transition-all duration-200"
              onclick="selectTime('pickup', this)">
              ${t}
            </div>
          </c:forEach>
        </div>
        <input type="hidden" name="pickupTime">
      </fieldset>

      <fieldset>
        <legend class="text-xl font-bold border-l-4 border-return pl-4 mb-6">3. วันและเวลา <span class="text-return">ส่งคืนผ้า</span></legend>
        <label for="returnDate" class="font-medium block mb-2">วันส่งคืน <span class="text-red-500">*</span></label>
        <input type="date" id="returnDate" name="returnDate" required class="custom-input">

        <p class="font-medium mt-6 mb-3">ช่วงเวลาส่งคืน <span class="text-red-500">*</span> <span class="text-sm text-slate-500">(ต้องห่างจากเวลารับอย่างน้อย 24 ชม.)</span></p>
        <div class="grid grid-cols-4 sm:grid-cols-6 lg:grid-cols-6 xl:grid-cols-6 gap-3 return">
          <c:forEach var="t" items="${['8-9 AM','9-10 AM','10-11 AM','11-12 AM','12-1 PM','1-2 PM','2-3 PM','3-4 PM','4-5 PM','5-6 PM','6-7 PM','7-8 PM']}">
            <div class="time-slot bg-gray-100 hover:bg-return/10 text-center py-2.5 rounded-xl cursor-pointer font-medium shadow-sm transition-all duration-200"
              onclick="selectTime('return', this)">
              ${t}
            </div>
          </c:forEach>
        </div>
        <input type="hidden" name="returnTime">
      </fieldset>

      <fieldset>
        <legend class="text-xl font-bold border-l-4 border-note pl-4 mb-6">4. รายละเอียดเพิ่มเติม</legend>
        <input type="text" id="note" name="note" value="${note}"
            placeholder="เช่น ผ้าที่ต้องการดูแลพิเศษ / แพ้น้ำยา / คำแนะนำอื่นๆ"
            maxlength="200"
            class="w-full rounded-lg border border-gray-300/70 bg-white/70
                    px-4 py-3 text-sm text-slate-800 placeholder-slate-400 shadow-sm
                    focus:outline-none focus:ring-2 focus:ring-gray-500 focus:border-gray-500
                    hover:border-gray-400 transition"
            />
            <p class="mt-1 text-xs text-slate-500">
            ใส่ได้สูงสุด 200 ตัวอักษร
            </p>
        <p class="text-sm text-slate-500 mt-2">ข้อมูลนี้จะช่วยให้พนักงานดูแลผ้าของคุณได้ดียิ่งขึ้น</p>
      </fieldset>

        <fieldset>
            <legend class="text-xl font-bold border-l-4 border-slate-500 pl-4 mb-6">
                5. ข้อมูลการติดต่อ (แก้ไขได้)
            </legend>

            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                <!-- ชื่อ–นามสกุล -->
                 <label for="name">
                    <div class="rounded-xl border border-slate-200 bg-white p-5 shadow-sm hover:shadow-md transition ">
                    <label for="name" class="font-medium block mb-2 text-slate-700">ชื่อ–นามสกุล</label>
                    <input type="text" id="name" name="name" value="${user.fullName}" required
                            class="custom-input"/>
                    </div>
                </label>

                <!-- อีเมล -->
                 <label for="email">
                    <div class="rounded-xl border border-slate-200 bg-white p-5 shadow-sm hover:shadow-md transition">
                    <label for="email" class="font-medium block mb-2 text-slate-700">อีเมล</label>
                    <input type="email" id="email" name="email" value="${user.email}" required
                            class="custom-input"/>
                    </div>
                </label>

                <!-- เบอร์โทร -->
                 <label for="phone">
                    <div class="rounded-xl border border-slate-200 bg-white p-5 shadow-sm hover:shadow-md transition">
                    <label for="phone" class="font-medium block mb-2 text-slate-700">เบอร์โทร</label>
                    <input type="text" id="phone" name="phone" value="${user.phone}" required
                            class="custom-input"/>
                    </div>
                </label>
            </div>

            <p class="text-sm text-slate-500 mt-3 flex items-start">
                <svg class="w-4 h-4 mr-2 mt-0.5 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
                ข้อมูลนี้ถูกดึงมาจากบัญชีผู้ใช้ แต่คุณสามารถแก้ไขข้อมูลติดต่อสำหรับงานจองนี้ได้โดยตรง
            </p>
            </fieldset>


      <div class="pt-4">
        <c:if test="${IsUnVerified}">
          <button type="button" class="w-full bg-red-600/90 text-white font-bold py-4 rounded-xl transition cursor-not-allowed text-lg shadow-xl shadow-red-600/30" disabled>
            <svg class="w-6 h-6 inline mr-2 -mt-1" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 18.364A9 9 0 0012 3c-1.637 0-3.185.421-4.512 1.157M4.51 4.51l15 15M4.51 19.49A9 9 0 0012 21c1.637 0 3.185-.421 4.512-1.157"></path></svg>
            บัญชียังไม่ได้รับการยืนยันตัวตน กรุณาติดต่อที่เคาน์เตอร์
          </button>
        </c:if>
        <c:if test="${!IsUnVerified}">
          <button type="submit" 
                  class="w-full inline-flex items-center justify-center rounded-2xl bg-primary px-5 py-4 text-2xl font-black text-white
                         shadow-2xl shadow-primary/50 transition duration-300 ease-in-out
                         hover:bg-primary-dark hover:shadow-primary-dark/60 focus:outline-none focus:ring-4 focus:ring-primary/50 transform hover:scale-[1.005]">
            ยืนยันการสั่งจอง
            <svg class="w-7 h-7 ml-3" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7"></path></svg>
          </button>
        </c:if>
      </div>
    </form>
  </div>
</main>
  <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>