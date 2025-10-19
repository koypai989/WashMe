<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>เข้าสู่ระบบ | WashMe</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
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
            'accent': '#10b981',  // สีเขียว Emerald สำหรับเน้น
            'background': '#f1f5f9', // สีฟ้าอ่อน Slate-100
          }
        }
      }
    }
  </script>
  <style>
    /* เพิ่มสไตล์สำหรับพื้นหลังและเอฟเฟกต์ */
    .fancy-bg {
      background: linear-gradient(135deg, #e0f2f1 0%, #dbeafe 100%); /* ไล่เฉดสีฟ้า-เขียวอ่อน */
    }
    .card-shadow {
      box-shadow: 0 10px 25px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05); /* เงาที่ดูดีและลอย */
    }
    .input-focus-ring:focus {
      --tw-ring-color: #4f46e5; /* สีม่วง Primary */
    }
  </style>
</head>
<body class="fancy-bg min-h-screen flex flex-col font-sans antialiased">
  
  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>
 
  <main class="flex-grow flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8 min-h-[calc(100vh-4rem)]">
    <div class="w-full max-w-md">
      
      <div class="bg-white rounded-3xl card-shadow overflow-hidden p-10 sm:p-12 transition duration-500 hover:shadow-2xl">
        <div class="text-center">
          <div class="mx-auto w-16 h-16 bg-primary/10 rounded-full flex items-center justify-center">
            <svg class="w-8 h-8 text-primary" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 13h6m-3-3v6m5 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
          </div>
          <h1 class="mt-6 text-3xl font-bold text-slate-900">เข้าสู่ระบบ WashMe</h1>
          <p class="mt-2 text-base text-slate-500">จัดการการซักผ้าของคุณได้ง่ายๆ</p>
        </div>

        <c:if test="${not empty param.success}">
          <div class="mt-6 rounded-xl bg-accent/10 text-accent px-4 py-3 font-medium border border-accent/30" role="alert">
            <p>${param.success}</p>
          </div>
        </c:if>

        <form method="post" action="/doLogin" accept-charset="UTF-8" class="mt-8 space-y-7">
          
          <div>
            <label for="email" class="block text-sm font-medium text-slate-700">อีเมล</label>
            <input type="email" id="email" name="email" required maxlength="255" placeholder="เช่น yourname@example.com"
                   class="mt-1 block w-full rounded-xl border border-slate-300 bg-slate-50 px-4 py-3
                          text-slate-900 placeholder-slate-400 appearance-none transition duration-150
                          focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary input-focus-ring"/>
          </div>

          <div>
            <label for="password" class="block text-sm font-medium text-slate-700">รหัสผ่าน</label>
            <input type="password" id="password" name="password" required minlength="6" maxlength="72" placeholder="กรอกรหัสผ่านของคุณ"
                   class="mt-1 block w-full rounded-xl border border-slate-300 bg-slate-50 px-4 py-3
                          text-slate-900 placeholder-slate-400 appearance-none transition duration-150
                          focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary input-focus-ring"/>
          </div>

          <c:if test="${not empty error}">
            <div class="rounded-xl bg-red-50 text-red-700 px-4 py-3 font-medium border border-red-200" role="alert">
              <p>${error}</p>
            </div>
          </c:if>

          <button type="submit"
                  class="w-full inline-flex items-center justify-center rounded-xl bg-primary px-5 py-3.5 text-lg font-semibold text-white
                         shadow-md shadow-primary/30 transition duration-300 ease-in-out
                         hover:bg-primary-dark hover:shadow-lg hover:shadow-primary/40 focus:outline-none focus:ring-4 focus:ring-primary/50">
            เข้าสู่ระบบ
          </button>
        </form>

        <p class="mt-8 text-center text-base text-slate-600">
          ยังไม่มีบัญชี? 
          <a href="/register" class="font-semibold text-primary hover:text-primary-dark transition duration-150 underline-offset-4 hover:underline">
            สมัครสมาชิกใหม่
          </a>
        </p>
      </div>
    </div>
  </main>
  
  <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>