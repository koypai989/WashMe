<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8" />
  <title>ติดตามสถานะคำสั่งซักผ้า | WashMe+</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-50 min-h-screen flex flex-col font-sans">
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

   <main class="flex-grow min-h-[calc(100vh-4rem)]">
  <!-- Map status to step -->
  <c:set var="activeStep" value="0"/>
  <c:choose>
    <c:when test="${status == 'รอรับผ้า'}"><c:set var="activeStep" value="1"/></c:when>
    <c:when test="${status == 'กำลังซัก'}"><c:set var="activeStep" value="2"/></c:when>
    <c:when test="${status == 'กำลังรีด'}"><c:set var="activeStep" value="3"/></c:when>
    <c:when test="${status == 'จัดส่งกลับ'}"><c:set var="activeStep" value="4"/></c:when>
    <c:when test="${status == 'สำเร็จ'}"><c:set var="activeStep" value="5"/></c:when>

    <c:otherwise><c:set var="activeStep" value="0"/></c:otherwise>
  </c:choose>
  <c:choose>
    <c:when test="${activeStep == 5}">
      <c:set var="clsActiveCircle" value="bg-green-600 border-green-600 text-white"/>
      <c:set var="clsActiveLine"   value="bg-green-600"/>
      <c:set var="clsStatusBox"    value="border-green-200 bg-green-50"/>
      <c:set var="clsDot"          value="bg-green-600"/>
    </c:when>
    <c:otherwise>
      <c:set var="clsActiveCircle" value="bg-blue-600 border-blue-600 text-white"/>
      <c:set var="clsActiveLine"   value="bg-blue-600"/>
      <c:set var="clsStatusBox"    value="border-blue-200 bg-blue-50"/>
      <c:set var="clsDot"          value="bg-blue-600"/>
    </c:otherwise>
  </c:choose>


  <div class="max-w-3xl mx-auto px-4 py-10">
    <div class="bg-white rounded-2xl shadow-xl p-8">
      <h1 class="text-2xl font-semibold text-slate-800 text-center">ติดตามสถานะคำสั่งซักผ้า</h1>

      <!-- Steps -->
      <div class="mt-8">
        <div class="flex items-center justify-center">

          <!-- Step 1: รอรับผ้า -->
          <div class="flex flex-col items-center w-24 shrink-0">
            <div class="flex h-10 w-10 items-center justify-center rounded-full border-2
                        ${activeStep >= 1 ? clsActiveCircle : 'border-slate-300 text-slate-500 bg-white'}">
              1
            </div>
            <div class="mt-2 text-sm ${activeStep >= 1 ? 'text-slate-900 font-medium' : 'text-slate-600'}">รอรับผ้า</div>
          </div>

          <!-- Connector -->
          <div class="flex-1 h-0.5 mx-2 ${activeStep >= 2 ? 'bg-blue-600' : 'bg-slate-300'}"></div>

          <!-- Step 2: กำลังซัก -->
          <div class="flex flex-col items-center w-24 shrink-0">
            <div class="flex h-10 w-10 items-center justify-center rounded-full border-2
                        ${activeStep >= 2 ? clsActiveCircle : 'border-slate-300 text-slate-500 bg-white'}">
              2
            </div>
            <div class="mt-2 text-sm ${activeStep >= 2 ? 'text-slate-900 font-medium' : 'text-slate-600'}">กำลังซัก</div>
          </div>

          <!-- ถ้ามีบริการรีด -->
          <c:if test="${not empty service and fn:contains(service, 'รีด')}">
            <div class="flex-1 h-0.5 mx-2 ${activeStep >= 3 ? 'bg-blue-600' : 'bg-slate-300'}"></div>

            <!-- Step 3: รีดผ้า -->
            <div class="flex flex-col items-center w-24 shrink-0">
              <div class="flex h-10 w-10 items-center justify-center rounded-full border-2
                          ${activeStep >= 3 ? clsActiveCircle : 'border-slate-300 text-slate-500 bg-white'}">
                3
              </div>
              <div class="mt-2 text-sm ${activeStep >= 3 ? 'text-slate-900 font-medium' : 'text-slate-600'}">
                รีดผ้า
              </div>
            </div>
          </c:if>


          <!-- Connector to last -->
          <div class="flex-1 h-0.5 mx-2 ${activeStep >= 4 ? 'bg-blue-600' : 'bg-slate-300'}"></div>

          <!-- Step 4: จัดส่ง -->
            <div class="flex flex-col items-center w-28 shrink-0"> 
            <div class="flex h-10 w-10 items-center justify-center rounded-full border-2 
              ${activeStep >= 4 ? clsActiveCircle : 'border-slate-300 text-slate-500 bg-white'}"> 
              <c:choose> 
                <c:when test="${fn:contains(service, 'รีด')}">4</c:when> 
                <c:otherwise>3</c:otherwise> 
              </c:choose> 
            </div> 
            <div class="mt-2 text-sm ${activeStep >= 4 ? 'text-slate-900 font-medium' : 'text-slate-600'}">จัดส่งกลับ</div> 
          </div>

        </div>
      </div>

      <!-- Current Status Box -->
      <div class="mt-8">
        <div class="inline-flex items-center gap-2 rounded-lg border border-blue-200 bg-blue-50 px-4 py-3">
          <span class="h-2.5 w-2.5 rounded-full ${activeStep == 0 ? 'bg-slate-400' : 'bg-blue-600'}"></span>
          <span class="text-slate-800 font-medium">
            สถานะปัจจุบัน:
            <c:choose>
              <c:when test="${status == 'รอรับผ้า'}">รอรับผ้า</c:when>
              <c:when test="${status == 'กำลังซัก'}">กำลังซัก</c:when>
              <c:when test="${status == 'กำลังรีด'}">กำลังรีด</c:when>
              <c:when test="${status == 'จัดส่งกลับ'}">จัดส่งกลับ</c:when>
              <c:when test="${status == 'สำเร็จ'}">สำเร็จ</c:when>
              <c:otherwise>รออัปเดตสถานะ</c:otherwise>
            </c:choose>
          </span>
        </div>
      </div>

      
      <c:if test="${isAdmin}">
        <form method="post" action="${pageContext.request.contextPath}/booking/update" class="mt-8 text-center">
            <input type="hidden" value="${status}" name="status">
            <input type="hidden" value="${userId}" name="userId">
            <input type="hidden" value="${booking.id}" name="bookingId">
            <button type="submit"
                    class="inline-flex items-center rounded-lg bg-blue-600 px-5 py-2.5 text-white
                        hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-400">
            อัปเดตสถานะ
            </button>
        </form>
       </c:if>
      <c:choose>
        <c:when test="${empty UID}">
          <form method="get" action="<c:url value='/booking/history' />" class="mt-8 text-center">
            <button type="submit" class="inline-flex items-center rounded-lg bg-blue-600 px-5 py-2.5 text-white
              hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-400">
              ย้อนกลับ
            </button>
          </form>
        </c:when>
        <c:otherwise>
          <form method="post" action="<c:url value='/orderDetail' />" class="mt-8 text-center">
            <input type="hidden" name="status" value="${status}">
            <input type="hidden" name="userId" value="${UID}">
            <button type="submit" class="inline-flex items-center rounded-lg bg-blue-600 px-5 py-2.5 text-white
              hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-400">
              ย้อนกลับ
            </button>
          </form>
        </c:otherwise>
      </c:choose>
       
    </div>
  </div>
  </main>
    <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>
