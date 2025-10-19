<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>สมัครสมาชิก | WashMe</title>
  <script src="https://cdn.tailwindcss.com"></script>

  <!-- select2 (ตามของเดิม) -->
  <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet"/>
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

  <!-- ทำให้ select2 ดูเป็นกรอบ input ชัดเจน -->
  <style>
    .select2-container--default .select2-selection--single{
      height: 42px; border:1px solid #cbd5e1; border-radius: .5rem; /* slate-300 */
    }
    .select2-container--default .select2-selection--single .select2-selection__rendered{
      line-height: 42px; padding-left: .75rem; color:#0f172a; /* slate-900 */
    }
    .select2-container--default .select2-selection--single .select2-selection__arrow{
      height:42px; right:.5rem;
    }
    .select2-container--default.select2-container--focus .select2-selection--single{
      outline: 2px solid rgba(99,102,241,.5); /* indigo-500/50 */
      border-color:#6366f1;
    }
  </style>

  <script>
    function formatDorm(option) {
      if (!option.id) return option.text;
      var $el = $(option.element);
      var img = $el.data('img');
      var text = option.text;
      return $('<span style="display:flex;align-items:center;gap:8px;">'
        + (img ? '<img src="'+img+'" style="width:28px;height:28px;object-fit:cover;border-radius:4px;">' : '')
        + '<span>'+text+'</span></span>');
    }
    $(function(){
      $('.js-dorm').select2({
        templateResult: formatDorm,
        templateSelection: formatDorm,
        escapeMarkup: function(m){ return m; },
        width: '100%',
        minimumResultsForSearch: 5
      });
    });
  </script>
</head>
<body class="bg-slate-50">
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

  <div class="max-w-3xl mx-auto px-4 py-10">
    <div class="bg-white rounded-2xl shadow-xl p-8">
      <h1 class="text-2xl font-semibold text-slate-900">สมัครสมาชิก</h1>
      <p class="text-sm text-slate-500 mt-1">ลงทะเบียนเพื่อเริ่มใช้บริการ WashMe</p>

      <c:set var="user" value="${sessionScope.user}" />
      <c:set var="errors" value="${sessionScope.errors}" />

      <form method="post" action="/doRegister" accept-charset="UTF-8" class="mt-8 space-y-6">
        <!-- email -->
        <div>
          <label for="email" class="block text-sm font-medium text-slate-700">อีเมล (ใช้สำหรับ Login)</label>
          <input type="email" id="email" name="email" required maxlength="255"
                 value="${user.email}"
                 class="mt-1 block w-full rounded-lg border border-slate-300 bg-white px-4 py-2
                        text-slate-900 placeholder-slate-400
                        focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500"/>
          <c:if test="${not empty errors.email}">
            <p class="mt-1 text-sm text-red-600">${errors.email}</p>
          </c:if>
        </div>

        <!-- fullName -->
        <div>
          <label for="fullName" class="block text-sm font-medium text-slate-700">ชื่อ–นามสกุล</label>
          <input type="text" id="fullName" name="fullName" maxlength="100"
                 value="${user.fullName}"
                 class="mt-1 block w-full rounded-lg border border-slate-300 bg-white px-4 py-2
                        text-slate-900 placeholder-slate-400
                        focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500"/>
          <c:if test="${not empty errors.fullName}">
            <p class="mt-1 text-sm text-red-600">${errors.fullName}</p>
          </c:if>
        </div>

        <!-- phone -->
        <div>
          <label for="phone" class="block text-sm font-medium text-slate-700">โทรศัพท์</label>
          <input type="text" id="phone" name="phone" maxlength="20"
                 value="${user.phone}"
                 class="mt-1 block w-full rounded-lg border border-slate-300 bg-white px-4 py-2
                        text-slate-900 placeholder-slate-400
                        focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500"/>
          <c:if test="${not empty errors.phone}">
            <p class="mt-1 text-sm text-red-600">${errors.phone}</p>
          </c:if>
        </div>

        <!-- dorm + room: 2 columns -->
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
          <div>
            <label for="dormId" class="block text-sm font-medium text-slate-700">หอพัก</label>
            <select id="dormId" name="dormId" required class="js-dorm w-full mt-1"></select>
            <c:if test="${not empty errors.dormId}">
              <p class="mt-1 text-sm text-red-600">${errors.dormId}</p>
            </c:if>
            <!-- options ของเดิม -->
            <select id="__seed" class="hidden">
              <option value="">-- เลือกหอพัก --</option>
              <c:forEach var="d" items="${dormList}">
                <option value="${d.dormId}" data-img="<c:url value='/assets/dorm/${d.imgName}'/>"
                  <c:if test="${d.dormId eq dormIdOnError}">selected</c:if>>${d.dormName}</option>
              </c:forEach>
            </select>
            <script>
              // ย้าย options จาก select ซ่อน ไปเข้า .js-dorm เพื่อคงข้อมูลเดิมทั้งหมด
              (function(){
                const hidden = document.getElementById('__seed');
                const target = document.getElementById('dormId');
                target.innerHTML = hidden.innerHTML;
              })();
            </script>
          </div>

          <div>
            <label for="roomNumber" class="block text-sm font-medium text-slate-700">เลขห้อง</label>
            <input type="text" id="roomNumber" name="roomNumber" maxlength="20"
                   value="${user.roomNumber}"
                   class="mt-1 block w-full rounded-lg border border-slate-300 bg-white px-4 py-2
                          text-slate-900 placeholder-slate-400
                          focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500"/>
            <c:if test="${not empty errors.roomNumber}">
              <p class="mt-1 text-sm text-red-600">${errors.roomNumber}</p>
            </c:if>
          </div>
        </div>

        <!-- password -->
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
          <div>
            <label for="password" class="block text-sm font-medium text-slate-700">รหัสผ่าน</label>
            <input type="password" id="password" name="password" required minlength="6" maxlength="72"
                   class="mt-1 block w-full rounded-lg border border-slate-300 bg-white px-4 py-2
                          text-slate-900 placeholder-slate-400
                          focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500"/>
          </div>
          <div>
            <label for="confirmPassword" class="block text-sm font-medium text-slate-700">ยืนยันรหัสผ่าน</label>
            <input type="password" id="confirmPassword" name="confirmPassword" required minlength="6" maxlength="72"
                   class="mt-1 block w-full rounded-lg border border-slate-300 bg-white px-4 py-2
                          text-slate-900 placeholder-slate-400
                          focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500"/>
          </div>
        </div>
        <c:if test="${not empty errors.password}">
          <p class="text-sm text-red-600">${errors.password}</p>
        </c:if>

        <!-- global error (ถ้ามี) -->
        <c:if test="${not empty error}">
          <div class="rounded-lg bg-red-50 text-red-700 px-4 py-3">${error}</div>
        </c:if>

        <div class="pt-2">
          <button type="submit"
                  class="inline-flex items-center rounded-lg bg-indigo-600 px-5 py-2.5 text-white
                         hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-indigo-400">
            สมัครสมาชิก
          </button>
        </div>
      </form>

      <p class="mt-6 text-sm text-slate-600">
        มีบัญชีอยู่แล้ว? <a href="/login" class="font-medium text-indigo-600 hover:text-indigo-700">เข้าสู่ระบบ</a>
      </p>
    </div>
  </div>

  <!-- เคลียร์ session ตามของเดิม -->
  <c:remove var="user" scope="session" />
  <c:remove var="errors" scope="session" />
  <c:remove var="error" scope="session" />

  <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>
