<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>เข้าสู่ระบบ | WashMe</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-50">
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

  <div class="max-w-md mx-auto px-4 py-12">
    <div class="bg-white rounded-2xl shadow-xl p-8">
      <h1 class="text-2xl font-semibold text-slate-900">เข้าสู่ระบบ</h1>
      <p class="text-sm text-slate-500 mt-1">กรอกอีเมลและรหัสผ่านเพื่อเข้าใช้งาน</p>

      <c:if test="${not empty param.success}">
        <div class="mt-4 rounded-lg bg-emerald-50 text-emerald-700 px-4 py-3">${param.success}</div>
      </c:if>

      <form method="post" action="/doLogin" accept-charset="UTF-8" class="mt-8 space-y-6">
        <div>
          <label for="email" class="block text-sm font-medium text-slate-700">อีเมล</label>
          <input type="text" id="email" name="email" required maxlength="255"
                 class="mt-1 block w-full rounded-lg border border-slate-300 bg-white px-4 py-2
                        text-slate-900 placeholder-slate-400
                        focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500"/>
        </div>

        <div>
          <label for="password" class="block text-sm font-medium text-slate-700">รหัสผ่าน</label>
          <input type="password" id="password" name="password" required minlength="6" maxlength="72"
                 class="mt-1 block w-full rounded-lg border border-slate-300 bg-white px-4 py-2
                        text-slate-900 placeholder-slate-400
                        focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500"/>
        </div>

        <c:if test="${not empty error}">
          <div class="rounded-lg bg-red-50 text-red-700 px-4 py-3">${error}</div>
        </c:if>

        <button type="submit"
                class="w-full inline-flex items-center justify-center rounded-lg bg-indigo-600 px-5 py-2.5 text-white
                       hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-indigo-400">
          เข้าสู่ระบบ
        </button>
      </form>

      <p class="mt-6 text-sm text-slate-600">
        ยังไม่มีบัญชี? <a href="/register" class="font-medium text-indigo-600 hover:text-indigo-700">สมัครสมาชิก</a>
      </p>
    </div>
  </div>
  
    <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>
