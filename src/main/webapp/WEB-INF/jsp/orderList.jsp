<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>คำสั่งซักผ้าของฉัน | WashMe+</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-50 min-h-screen  flex flex-col font-sans">
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

  <main class="max-w-4xl mx-auto px-4 py-10 min-h-[calc(100vh-4rem)]">
    <h1 class="text-2xl font-bold text-slate-800 mb-6">คำสั่งซักผ้าของฉัน</h1>

    <c:choose>
      <c:when test="${empty bookings}">
        <div class="text-center py-8 bg-white rounded-xl border border-slate-200 shadow-sm">
          <p class="text-slate-500">ยังไม่มีคำสั่งซักผ้าในระบบ</p>
        </div>
      </c:when>
      <c:otherwise>
        <div class="space-y-4">
          <c:forEach var="b" items="${bookings}">
            <form id="frm-${b.id}"
                  action="${pageContext.request.contextPath}/booking/tracking"
                  method="get" class="group">

              <input type="hidden" name="bookingId" value="${b.id}"/>
              <input type="hidden" name="userId" value="${UID}"/>

              <div class="block bg-white border border-slate-200 hover:border-blue-400 hover:shadow-md transition-all rounded-xl p-5 cursor-pointer"
                  onclick="document.getElementById('frm-${b.id}').submit();">

                <div class="flex justify-between items-center">
                  <div>
                    <h2 class="text-lg font-semibold text-slate-800">คำสั่งซื้อ #${b.id}</h2>
                    <p class="text-sm text-slate-500 mt-1">วันที่สั่ง: ${b.createdAt}</p>
                    <p class="text-sm text-slate-600 mt-1">บริการ: ${b.service}</p>
                  </div>

                  <span class="text-sm px-3 py-1.5 rounded-full font-medium
                    ${b.status eq 'รอชำระเงิน' ? 'bg-amber-100 text-amber-700' :
                      b.status eq 'สำเร็จ' ? 'bg-emerald-100 text-emerald-700' :
                      b.status eq 'รอรับผ้า' ? 'bg-blue-100 text-blue-700' :
                      b.status eq 'กำลังซัก' ? 'bg-blue-100 text-blue-700' :
                      b.status eq 'กำลังรีด' ? 'bg-blue-100 text-blue-700' :
                      b.status eq 'จัดส่งกลับ' ? 'bg-blue-100 text-blue-700' :
                      'bg-slate-100 text-slate-600'}">
                    ${b.status}
                  </span>
                </div>
              </div>
            </form>

          </c:forEach>
        </div>
      </c:otherwise>
    </c:choose>
  </main>
  
    <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>
