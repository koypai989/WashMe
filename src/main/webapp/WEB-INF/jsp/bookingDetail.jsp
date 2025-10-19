<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8" />
<title>รายละเอียดคำสั่งซื้อ | WashMe</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 font-sans min-h-screen flex flex-col bg-slate-50">
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>
  <main class="flex-grow min-h-[calc(100vh-4rem)]">
<div class="max-w-3xl mx-auto mt-10 bg-white rounded-2xl shadow-md p-8">
  <h2 class="text-2xl font-semibold border-l-4 border-blue-600 pl-3 mb-5">รายละเอียดคำสั่งซื้อ</h2>
  <div class="space-y-3 text-slate-700">
    <p><b>รหัสคำสั่งซื้อ:</b> ${booking.id}</p>
    <p><b>บริการ:</b> ${booking.service}</p>
    <p><b>ชื่อผู้ใช้:</b> ${booking.name}</p>
    <p><b>รับผ้า:</b> ${booking.pickupDate} (${booking.pickupTime})</p>
    <p><b>ส่งคืน:</b> ${booking.returnDate} (${booking.returnTime})</p>
    <p><b>หมายเหตุ:</b> ${booking.note}</p>
    <p><b>สถานะ:</b> ${booking.status}</p>
  </div>
  <div class="mt-6 text-right">
    <a href="${pageContext.request.contextPath}/me/profile" class="text-blue-600 hover:underline">ย้อนกลับ</a>
  </div>
</div>
  </main>
    <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>
