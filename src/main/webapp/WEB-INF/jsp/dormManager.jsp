<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
  <meta charset="UTF-8" />
  <title>WashMe! | จัดการหอพัก</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-50 min-h-screen flex flex-col bg-slate-50 font-sans">
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>
<main class="flex-grow min-h-[calc(100vh-4rem)]">
  <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    <div class="flex items-center justify-between">
      <div>
        <h1 class="text-2xl sm:text-3xl font-semibold text-slate-800">จัดการหอพัก</h1>
        <p class="text-slate-500 mt-1">เพิ่ม/แก้ไข/ลบข้อมูลหอพักสำหรับระบบ WashMe</p>
      </div>
      <c:if test="${!isWannaAddDorm}">
        <button
          type="button"
          onclick="window.location.href='/checkAddDorm?check=${isWannaAddDorm}'"
          class="inline-flex items-center gap-2 rounded-lg bg-indigo-600 px-4 py-2 text-white hover:bg-indigo-700 shadow-sm">
          <svg class="h-5 w-5" viewBox="0 0 24 24" fill="none"><path d="M12 5v14M5 12h14" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
          เพิ่มหอพักใหม่
        </button>
      </c:if>

      <c:if test="${isWannaAddDorm}">
        <button
          type="button"
          onclick="window.location.href='/checkAddDorm?check=${isWannaAddDorm}'"
          class="inline-flex items-center gap-2 rounded-lg bg-slate-200 px-4 py-2 text-slate-700 hover:bg-slate-300">
          ปิด
        </button>
      </c:if>
    </div>

    <c:if test="${not empty dormAdd}">
      <div class="mt-4 rounded-lg border border-amber-200 bg-amber-50 px-4 py-3 text-amber-800">
        ${dormAdd}
      </div>
    </c:if>
    <c:if test="${isWannaAddDorm}">
      <div class="mt-6 rounded-2xl bg-white shadow p-6">
        <h2 class="text-lg font-semibold text-slate-800">เพิ่มหอพักใหม่</h2>
        <form method="post" action="/addDorm" accept-charset="UTF-8" enctype="multipart/form-data" class="mt-5">
          <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
            <div>
              <label for="name" class="block text-sm font-medium text-slate-700">ชื่อหอพัก</label>
              <input type="text" id="name" name="name" required maxlength="255"
                     class="mt-1 w-full rounded-lg border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
            </div>

            <div>
              <label for="managerName" class="block text-sm font-medium text-slate-700">ผู้ดูแล</label>
              <input type="text" id="managerName" name="managerName" maxlength="2000"
                     class="mt-1 w-full rounded-lg border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
            </div>

            <div class="md:col-span-2">
              <label for="address" class="block text-sm font-medium text-slate-700">ที่อยู่หอพัก</label>
              <input type="text" id="address" name="address" required maxlength="500"
                     class="mt-1 w-full rounded-lg border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
            </div>

            <div>
              <label for="contactNumber" class="block text-sm font-medium text-slate-700">เบอร์โทรของหอพัก</label>
              <input type="text" id="contactNumber" name="contactNumber" maxlength="10"
                     class="mt-1 w-full rounded-lg border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
            </div>

            <div>
              <label for="imgFile" class="block text-sm font-medium text-slate-700">รูปภาพหอพัก</label>
              <input type="file" id="imgFile" name="imgFile" accept="image/*" required
                     class="mt-1 w-full rounded-lg border-slate-300 file:mr-4 file:rounded-md file:border-0 file:bg-indigo-50 file:px-3 file:py-2 file:text-indigo-700 hover:file:bg-indigo-100"/>
            </div>
          </div>

          <div class="mt-6">
            <button type="submit"
                    class="inline-flex items-center rounded-lg bg-indigo-600 px-5 py-2.5 text-white hover:bg-indigo-700 shadow">
              บันทึกหอพัก
            </button>
          </div>
        </form>
      </div>
    </c:if>

    <div class="mt-8 space-y-4">
      <c:forEach var="dorm" items="${dormList}">
        <c:choose>
          <c:when test="${editId != null and dorm.dormId == editId}">
            <div class="rounded-2xl bg-white shadow p-6">
              <h3 class="text-base font-semibold text-slate-800">แก้ไข: ${dorm.dormName}</h3>

              <form method="post" action="/updateDorm" enctype="multipart/form-data" class="mt-4">
                <input type="hidden" name="dormId" value="${dorm.dormId}"/>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                  <div>
                    <label class="block text-sm font-medium text-slate-700">ชื่อหอพัก</label>
                    <input type="text" name="name" value="${dorm.dormName}" required maxlength="255"
                           class="mt-1 w-full rounded-lg border border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
                  </div>

                  <div>
                    <label class="block text-sm font-medium text-slate-700">ผู้ดูแล</label>
                    <input type="text" name="managerName" value="${dorm.managerName}" maxlength="2000"
                           class="mt-1 w-full rounded-lg border border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
                  </div>

                  <div class="md:col-span-2">
                    <label class="block text-sm font-medium text-slate-700">ที่อยู่หอพัก</label>
                    <input type="text" name="address" value="${dorm.address}" required maxlength="500"
                           class="mt-1 w-full rounded-lg border border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
                  </div>

                  <div>
                    <label class="block text-sm font-medium text-slate-700">เบอร์โทรของหอพัก</label>
                    <input type="text" name="contactNumber" value="${dorm.contactNumber}" maxlength="10"
                           class="mt-1 w-full rounded-lg border border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
                  </div>

                  <div>
                    <label class="block text-sm font-medium text-slate-700">รูปปัจจุบัน</label>
                    <img src="<c:url value='/assets/dorm/${dorm.imgName}'/>"
                         alt="${dorm.dormName}"
                         class="mt-1 h-20 w-54 rounded-md object-cover ring-1 ring-slate-200"/>
                  </div>

                  <div>
                    <label class="block text-sm font-medium text-slate-700">อัปโหลดรูปใหม่ (ถ้าต้องการ)</label>
                    <input type="file" name="imgFile" accept="image/*"
                           class="mt-1 w-full rounded-lg border border-slate-300 file:mr-4 file:rounded-md file:border-0 file:bg-indigo-50 file:px-3 file:py-2 file:text-indigo-700 hover:file:bg-indigo-100"/>
                  </div>
                </div>

                <div class="mt-6 flex items-center gap-3">
                  <button type="submit"
                          class="inline-flex items-center rounded-lg bg-emerald-600 px-4 py-2.5 text-white hover:bg-emerald-700">
                    บันทึก
                  </button>
                  <button type="button" onclick="location.href='/dormManager'"
                          class="inline-flex items-center rounded-lg bg-slate-200 px-4 py-2.5 text-slate-700 hover:bg-slate-300">
                    ยกเลิก
                  </button>
                </div>
              </form>
            </div>
          </c:when>

          <c:otherwise>
            <div class="rounded-2xl bg-white shadow p-5 flex items-center gap-5">
              <img src="<c:url value='/assets/dorm/${dorm.imgName}'/>"
                   alt="${dorm.dormName}"
                   class="h-20 w-28 rounded-md object-cover ring-1 ring-slate-200"/>

              <div class="flex-1">
                <p class="text-base font-semibold text-slate-900">${dorm.dormName}</p>
                <p class="text-sm text-slate-600 mt-1"><span class="font-medium text-slate-700">ที่อยู่:</span> ${dorm.address}</p>
                <div class="mt-1 grid grid-cols-1 sm:grid-cols-2 gap-1 text-sm text-slate-600">
                  <span><span class="font-medium text-slate-700">ผู้ดูแล:</span> ${dorm.managerName}</span>
                  <span><span class="font-medium text-slate-700">โทร:</span> ${dorm.contactNumber}</span>
                </div>
              </div>

              <div class="flex items-center gap-2">
                <form method="post" action="/deleteDorm" onsubmit="return confirm('ลบหอพักนี้?');">
                  <input type="hidden" name="dormId" value="${dorm.dormId}"/>
                  <button type="submit"
                          class="inline-flex items-center rounded-lg bg-red-600 px-3 py-2 text-white hover:bg-red-700">
                    ลบ
                  </button>
                </form>

                <button type="button"
                        onclick="location.href='/dormManager?editId=${dorm.dormId}'"
                        class="inline-flex items-center rounded-lg bg-indigo-600 px-3 py-2 text-white hover:bg-indigo-700">
                  แก้ไข
                </button>
              </div>
            </div>
          </c:otherwise>
        </c:choose>
      </c:forEach>
    </div>
  </div>
  </main>
    <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>
