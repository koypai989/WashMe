<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8">
<title>WashMe!</title>
<script src="https://cdn.tailwindcss.com"></script>

<script>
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
    pickupDate.value = formatDate(today);

    const tomorrow = new Date(today);
    tomorrow.setDate(today.getDate() + 1);
    returnDate.min = formatDate(tomorrow);
    returnDate.max = formatDate(new Date(today.getFullYear(), today.getMonth(), today.getDate() + 5));
    returnDate.value = formatDate(tomorrow);

    // เมื่อเปลี่ยนวันรับ → ปรับวันส่งคืนได้แค่ +1 ถึง +5 วันจากวันรับ
    pickupDate.addEventListener("change", function() {
        const d = new Date(pickupDate.value);
        const minR = new Date(d); minR.setDate(d.getDate() + 1);
        const maxR = new Date(d); maxR.setDate(d.getDate() + 5);
        returnDate.min = formatDate(minR);
        returnDate.max = formatDate(maxR);
        returnDate.value = formatDate(minR);
    });

    const timeMap = {
        '8-9 AM': 8, '9-10 AM': 9, '10-11 AM': 10, '12-1 PM': 12,
        '1-2 PM': 13, '2-3 PM': 14, '5-6 PM': 17, '7-8 PM': 19
    };

    window.selectTime = function(group, element) {
        const color = group === "pickup" ? "bg-blue-700" : "bg-green-600";
        document.querySelectorAll("." + group + " .time-slot").forEach(e => {
            e.classList.remove("text-white", "bg-blue-700", "bg-green-600", "ring-2", "ring-offset-2", "ring-blue-300", "ring-green-300");
        });

        element.classList.add(color, "text-white", "ring-2", "ring-offset-2",
            group === "pickup" ? "ring-blue-300" : "ring-green-300");

        document.querySelector("input[name='" + group + "Time']").value = element.innerText;

        if (group === "pickup") {
            const pickupTime = element.innerText;
            const pickupDay = new Date(pickupDate.value);
            const pickupHour = timeMap[pickupTime];
            returnTimes.forEach(slot => {
                const hour = timeMap[slot.innerText];
                const returnDay = new Date(returnDate.value);
                const diff = (returnDay - pickupDay) / (1000 * 60 * 60) + (hour - pickupHour);
                if (diff < 24) {
                    slot.classList.add("opacity-40", "cursor-not-allowed");
                    slot.onclick = null;
                } else {
                    slot.classList.remove("opacity-40", "cursor-not-allowed");
                    slot.setAttribute("onclick", "selectTime('return', this)");
                }
            });

            const sameTimeSlot = Array.from(returnTimes).find(slot => slot.innerText === pickupTime && !slot.classList.contains("opacity-40"));
            if (sameTimeSlot) {
                sameTimeSlot.click();
            }
        }
    };
});
</script>
</head>

<%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

<body class="bg-gray-50 text-gray-800 font-[Poppins]">
<div class="max-w-3xl mx-auto bg-white shadow-lg rounded-2xl mt-10 p-8">
    <h1 class="text-2xl font-bold text-blue-600 text-center mb-8">
        เลือกบริการ และวัน เวลา รับ-ส่ง ซักรีดของคุณ
    </h1>

    <form method="post" action="${pageContext.request.contextPath}/booking/save" class="space-y-10">

        <fieldset>
    <legend class="text-lg font-semibold border-l-4 border-blue-600 pl-3 mb-4">เลือกบริการ</legend>
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
        <!-- ซักผ้าปกติ -->
        <label class="cursor-pointer">
            <input type="radio" name="service" value="ซักผ้าปกติ" class="hidden peer" checked>
            <div class="p-5 border-2 border-gray-200 rounded-2xl bg-white peer-checked:border-blue-600 peer-checked:bg-blue-600 peer-checked:text-white transition-all duration-300 hover:border-blue-400 hover:shadow-md text-center">
                <div class="text-lg font-bold mb-1">ซักผ้าปกติ</div>
                <div class="text-sm font-medium">50 บาท</div>
                <div class="text-sm font-medium">มากที่สุด5กิโลกรัม</div>
                <div class="text-xs mt-1 opacity-80">เหมาะสำหรับผ้าทั่วไป</div>
            </div>
        </label>

        <!-- ซักผ้าด่วน -->
        <label class="cursor-pointer">
            <input type="radio" name="service" value="ซักผ้าด่วน" class="hidden peer">
            <div class="p-5 border-2 border-gray-200 rounded-2xl bg-white peer-checked:border-blue-600 peer-checked:bg-blue-600 peer-checked:text-white transition-all duration-300 hover:border-blue-400 hover:shadow-md text-center">
                <div class="text-lg font-bold mb-1">ซักผ้าด่วน</div>
                <div class="text-sm font-medium">80 บาท</div>
                <div class="text-sm font-medium">มากที่สุด5กิโลกรัม</div>
                <div class="text-xs mt-1 opacity-80">รับ-ส่งภายในวันเดียว</div>
            </div>
        </label>

        <!-- ซักผ้าหนัก -->
        <label class="cursor-pointer">
            <input type="radio" name="service" value="ซักผ้าหนัก" class="hidden peer">
            <div class="p-5 border-2 border-gray-200 rounded-2xl bg-white peer-checked:border-blue-600 peer-checked:bg-blue-600 peer-checked:text-white transition-all duration-300 hover:border-blue-400 hover:shadow-md text-center">
                <div class="text-lg font-bold mb-1">ซักผ้าหนัก</div>
                <div class="text-sm font-medium">100 บาท </div>
                <div class="text-sm font-medium">มากที่สุด10กิโลกรัม</div>
                <div class="text-xs mt-1 opacity-80">เหมาะกับผ้าหนา` / ผ้านวม</div>
            </div>
        </label>

        <!-- รีดผ้า -->
        <label class="cursor-pointer">
            <input type="radio" name="service" value="รีดผ้า" class="hidden peer">
            <div class="p-5 border-2 border-gray-200 rounded-2xl bg-white peer-checked:border-blue-600 peer-checked:bg-blue-600 peer-checked:text-white transition-all duration-300 hover:border-blue-400 hover:shadow-md text-center">
                <div class="text-lg font-bold mb-1">รีดผ้า</div>
                <div class="text-sm font-medium">30 บาท</div>
                <div class="text-sm font-medium">มากที่สุด5กิโลกรัม</div>
                <div class="text-xs mt-1 opacity-80">บริการรีดเรียบ ผ้าหอม</div>
            </div>
        </label>

        <label class="cursor-pointer sm:col-span-2 lg:col-span-4">
            <input type="radio" name="service" value="ซักรีดพร้อมกัน" class="hidden peer">
            <div class="p-5 border-2 border-gray-200 rounded-2xl bg-white peer-checked:border-blue-600 peer-checked:bg-blue-600 peer-checked:text-white transition-all duration-300 hover:border-blue-400 hover:shadow-md text-center">
                <div class="text-lg font-bold mb-1">ซักรีดพร้อมกัน</div>
                <div class="text-sm font-medium">70 บาท</div>
                <div class="text-sm font-medium">มากที่สุด5กิโลกรัม</div>
                <div class="text-xs mt-1 opacity-80">บริการครบทั้งซักและรีด พร้อมส่งถึงที่</div>
            </div>
        </label>
    </div>
</fieldset>


<fieldset>
    <legend class="text-lg font-semibold border-l-4 border-blue-600 pl-3 mb-4">วัน และเวลา เข้ารับผ้า</legend>
    <label class="font-medium">วันเข้ารับ</label>
    <input type="date" name="pickupDate" required class="border border-gray-300 rounded-lg p-2 w-full mb-4">

    <div class="grid grid-cols-4 gap-3 pickup">
        <c:forEach var="t" items="${['8-9 AM','9-10 AM','10-11 AM','12-1 PM','1-2 PM','2-3 PM','5-6 PM','7-8 PM']}">
            <div class="time-slot bg-gray-100 hover:bg-blue-100 text-center py-3 rounded-xl cursor-pointer font-semibold shadow-sm transition-all duration-200"
                 onclick="selectTime('pickup', this)">
                 ${t}
            </div>
        </c:forEach>
    </div>
    <input type="hidden" name="pickupTime">
</fieldset>

<!-- วันเวลาส่ง -->
<fieldset>
    <legend class="text-lg font-semibold border-l-4 border-green-600 pl-3 mb-4">วัน และเวลา ส่งคืนผ้า</legend>
    <label class="font-medium">วันส่งคืน</label>
    <input type="date" name="returnDate" required class="border border-gray-300 rounded-lg p-2 w-full mb-4">

    <div class="grid grid-cols-4 gap-3 return">
        <c:forEach var="t" items="${['8-9 AM','9-10 AM','10-11 AM','12-1 PM','1-2 PM','2-3 PM','5-6 PM','7-8 PM']}">
            <div class="time-slot bg-gray-100 hover:bg-green-100 text-center py-3 rounded-xl cursor-pointer font-semibold shadow-sm transition-all duration-200"
                 onclick="selectTime('return', this)">
                 ${t}
            </div>
        </c:forEach>
    </div>
    <input type="hidden" name="returnTime">
    <c:if test="${!(timeErr==null)}"> 
        
    </c:if>
    
</fieldset>


<fieldset class="mt-6">
    <legend class="text-lg font-semibold border-l-4 border-yellow-500 pl-3 mb-3">รายละเอียดเพิ่มเติม</legend>
    <textarea name="note"
        rows="3"
        placeholder="กรุณากรอกรายละเอียดเพิ่มเติม เช่น ผ้าที่ต้องการดูแลเป็นพิเศษ หรือคำแนะนำอื่นๆ..."
        class="w-full border border-gray-300 rounded-xl p-3 focus:ring-2 focus:ring-yellow-400 focus:border-yellow-400 transition text-gray-700 placeholder-gray-400"></textarea>
</fieldset>

        <!-- ข้อมูลติดต่อ -->
        <fieldset>
            <legend class="text-lg font-semibold border-l-4 border-gray-500 pl-3 mb-4">ข้อมูลการติดต่อ</legend>
            <label>ชื่อ</label>
            <input type="text" name="name" value="${user.fullName}" required class="border border-gray-300 rounded-lg p-2 w-full mb-3">
            <label>อีเมล</label>
            <input type="email" name="email" value="${user.email}" required class="border border-gray-300 rounded-lg p-2 w-full mb-3">
            <label>เบอร์โทร</label>
            <input type="text" name="phone" value="${user.phone}" required class="border border-gray-300 rounded-lg p-2 w-full">
        </fieldset>
        <c:if test="${IsUnVerified}">
            <button type="submit" class="w-full bg-red-600 hover:bg-red-700 text-white font-semibold py-3 rounded-lg transition" disabled>ยังไม่ได้ยืนยันตัวตน กรุณาติดต่อที่เคาน์เตอร์</button>
        </c:if>
        <c:if test="${!IsUnVerified}">
            <button type="submit" class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 rounded-lg transition" >สั่งจอง</button>
        </c:if>
    </form>
</div>

    <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>
