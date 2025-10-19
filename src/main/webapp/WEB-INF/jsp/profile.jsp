<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>โปรไฟล์ของฉัน | WashMe</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
  <style>
    body { font-family: 'Poppins', sans-serif; }
  </style>
</head>
<body class="bg-slate-50 min-h-screen flex flex-col font-sans">
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

  <c:set var="isEdit" value="${param.edit eq '1' or param.edit eq 'true'}" />

  <main class="flex-grow flex justify-center items-start py-10 px-4 min-h-[calc(100vh-4rem)]">
    <div class="bg-white rounded-2xl shadow-xl border border-slate-200 w-full max-w-3xl p-8">

      <!-- ส่วนหัว -->
      <div class="flex items-center justify-between mb-6">
        <h1 class="text-2xl font-semibold text-slate-800">
          โปรไฟล์ของฉัน
          <c:if test="${isEdit}">
            <span class="ml-2 text-sm text-indigo-600">(โหมดแก้ไข)</span>
          </c:if>
        </h1>

        <!-- Badge -->
        <span class="inline-flex items-center gap-2 rounded-full px-3 py-1 text-sm border
                     ${user.verified ? 'bg-emerald-50 text-emerald-700 border-emerald-200' : 'bg-amber-50 text-amber-800 border-amber-200'}">
          <span class="h-2 w-2 rounded-full ${user.verified ? 'bg-emerald-600' : 'bg-amber-500'}"></span>
          <c:choose>
            <c:when test="${user.verified}">ยืนยันแล้ว</c:when>
            <c:otherwise>ยังไม่ได้ยืนยัน</c:otherwise>
          </c:choose>
        </span>
      </div>

      <!-- ฟอร์มโปรไฟล์ -->
      <form method="post" action="${pageContext.request.contextPath}/me/profile/update" class="space-y-5">
        <c:if test="${not empty _csrf}">
          <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        </c:if>

        <input type="hidden" name="userId" value="${user.userId}"/>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
          <div>
            <label class="block text-sm font-medium text-slate-700 mb-1">ชื่อ-นามสกุล</label>
            <input type="text" name="fullName" value="${user.fullName}" maxlength="100"
                   class="w-full px-4 py-2.5 rounded-lg border border-slate-300 text-slate-800
                          focus:outline-none focus:ring-2 focus:ring-indigo-500
                          ${isEdit ? 'bg-white' : 'bg-slate-50'}"
                   <c:if test="${!isEdit}">readonly</c:if> />
          </div>

          <div>
            <label class="block text-sm font-medium text-slate-700 mb-1">อีเมล</label>
            <input type="text" value="${user.email}" readonly
                   class="w-full px-4 py-2.5 rounded-lg border border-slate-300 bg-slate-50 text-slate-800"/>
          </div>

          <div>
            <label class="block text-sm font-medium text-slate-700 mb-1">เบอร์โทรศัพท์</label>
            <input type="text" name="phone" value="${user.phone}" minlength="10" maxlength="10"
                   class="w-full px-4 py-2.5 rounded-lg border border-slate-300 text-slate-800
                          focus:outline-none focus:ring-2 focus:ring-indigo-500
                          ${isEdit ? 'bg-white' : 'bg-slate-50'}"
                   <c:if test="${!isEdit}">readonly</c:if> />
          </div>

          <div>
            <label class="block text-sm font-medium text-slate-700 mb-1">เลขห้อง</label>
            <input type="text" name="roomNumber" value="${user.roomNumber}" maxlength="20"
                   class="w-full px-4 py-2.5 rounded-lg border border-slate-300 text-slate-800
                          focus:outline-none focus:ring-2 focus:ring-indigo-500
                          ${isEdit ? 'bg-white' : 'bg-slate-50'}"
                   <c:if test="${!isEdit}">readonly</c:if> />
          </div>

          <div>
            <label class="block text-sm font-medium text-slate-700 mb-1">รหัสผู้ใช้ (ID)</label>
            <input type="text" value="${user.userId}" readonly
                   class="w-full px-4 py-2.5 rounded-lg border border-slate-300 bg-slate-50 text-slate-800"/>
          </div>

          <div>
            <label class="block text-sm font-medium text-slate-700 mb-1">สถานะยืนยัน</label>
            <input type="text" value="${user.verified ? 'ยืนยันแล้ว' : 'ยังไม่ได้ยืนยัน'}" readonly
                   class="w-full px-4 py-2.5 rounded-lg border border-slate-300 bg-slate-50 text-slate-800"/>
          </div>

          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-slate-700 mb-1">หอพัก</label>
            <input type="text" value="${empty dorm.dormName ? '-' : dorm.dormName}" readonly
                   class="w-full px-4 py-2.5 rounded-lg border border-slate-300 bg-slate-50 text-slate-800"/>
          </div>
        </div>

        <!-- ปุ่ม -->
        <div class="flex justify-between items-center mt-8">
          <div class="flex gap-3">
            <c:choose>
              <c:when test="${isEdit}">
                <button type="submit"
                        class="px-5 py-2.5 rounded-lg bg-indigo-600 text-white hover:bg-indigo-700">
                  บันทึกข้อมูล
                </button>
                <a href="${pageContext.request.contextPath}/profile?userId=${user.userId}"
                   class="px-5 py-2.5 rounded-lg border border-slate-300 text-slate-700 hover:bg-slate-50">
                  ยกเลิก
                </a>
              </c:when>
              <c:otherwise>
                <a href="${pageContext.request.contextPath}/me/profile?edit=1"
                   class="px-5 py-2.5 rounded-lg bg-indigo-600 text-white hover:bg-indigo-700">
                   แก้ไขโปรไฟล์
                </a>
                <a href="${pageContext.request.contextPath}/booking/history"
                   class="px-5 py-2.5 rounded-lg border border-slate-300 text-slate-700 hover:bg-slate-50">
                   ดูคำสั่งของฉัน
                </a>
              </c:otherwise>
            </c:choose>
          </div>
          <div class="text-slate-700 text-sm">
            Credit: <span class="font-semibold text-indigo-600">${user.credit} </span> <span class="text-indigo-600">
          </div>
        </div>
      </form>
 
      <!-- เส้นคั่น -->
      <hr class="my-8 border-slate-200">

      <!-- ประวัติการใช้บริการ -->
      <section>
        <h2 class="text-lg font-semibold text-slate-800 border-l-4 border-indigo-500 pl-3 mb-4">
          ประวัติการใช้บริการ
        </h2>

        <c:choose>
          <c:when test="${empty bookings}">
            <div class="text-center py-8 bg-slate-50 rounded-lg border border-slate-200">
              <p class="text-slate-500">ยังไม่มีประวัติการใช้บริการ</p>
            </div>
          </c:when>

          <c:otherwise>
            <div class="space-y-3">
              <c:forEach var="b" items="${bookings}">
                <a href="${pageContext.request.contextPath}/booking/detail/${b.id}"
                    class="block bg-slate-50 border border-slate-200 rounded-lg p-4 
                            hover:bg-indigo-50 hover:border-indigo-300 hover:shadow-md 
                            transition-all duration-200 cursor-pointer">
                    <div class="flex justify-between items-center">
                    <div>
                        <p class="text-indigo-600 font-semibold text-lg">
                        คำสั่งซื้อ #${b.id}
                        </p>
                        <p class="text-slate-500 text-sm mt-1 flex items-center gap-1">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4 text-slate-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                                d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                        </svg>
                        ${b.createdAt}
                        </p>
                        <p class="text-slate-600 text-sm mt-0.5">
                        บริการ: <span class="font-medium text-slate-700">${b.service}</span>
                        </p>
                    </div>

                    <span class="text-sm px-3 py-1 rounded-full font-medium
                            ${b.status eq 'รอชำระเงิน' ? 'bg-amber-100 text-amber-700' :
                            b.status eq 'สำเร็จ' ? 'bg-emerald-100 text-emerald-700' :
                            'bg-slate-100 text-slate-600'}">
                        ${b.status}
                    </span>
                    </div>
                </a>
                </c:forEach>

            </div>
          </c:otherwise>
        </c:choose>
      </section>
    </div>
  </main>
  
  <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>
