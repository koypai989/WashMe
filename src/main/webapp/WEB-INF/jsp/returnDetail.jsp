<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>รายละเอียดบริการส่งคืนผ้า | WashMe+</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-white text-slate-800 min-h-screen flex flex-col bg-slate-50 font-sans">

  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>
<main class="flex-grow min-h-[calc(100vh-4rem)]">
  <!-- Breadcrumb -->
  <nav class="max-w-6xl mx-auto px-6 mt-6 text-sm text-slate-500">
    <a href="${pageContext.request.contextPath}/home" class="hover:text-indigo-600">หน้าหลัก</a>
    <span class="mx-2">/</span>
    <span class="text-slate-700 font-medium">บริการส่งคืนผ้า</span>
  </nav>

  <!-- Header -->
  <section class="text-center py-10 bg-gradient-to-b from-indigo-50 to-white">
    <img src="${pageContext.request.contextPath}/assets/home/4.jpg"
             alt="จัดส่งคืน" class="h-28 mx-auto mb-4 object-contain">
    <h1 class="text-2xl font-bold text-indigo-700">
      เกี่ยวกับบริการส่งคืนผ้าของเรา
    </h1>
    <p class="text-slate-500 mt-2 max-w-3xl mx-auto">
      เรามุ่งมั่นส่งคืนผ้าที่สะอาด หอม และพับเรียบสวยงามให้ถึงมือคุณ  
      ด้วยความตรงต่อเวลาและความปลอดภัยทุกขั้นตอน
    </p>
  </section>

  <!-- Main content -->
  <main class="max-w-5xl mx-auto px-6 py-10 space-y-12 leading-relaxed">

    <!-- การจัดเตรียมผ้าส่งคืน -->
    <section>
      <h2 class="text-xl font-semibold text-indigo-700 mb-3">กระบวนการส่งคืนผ้า</h2>
      <p>
        หลังจากเสร็จสิ้นขั้นตอนการซัก อบ รีด ผ้าทุกชิ้นจะถูกตรวจสอบคุณภาพโดยเจ้าหน้าที่  
        เพื่อให้แน่ใจว่าไม่มีรอยเปื้อนหรือรอยยับ ก่อนจะพับใส่ถุงซิปล็อกสะอาด  
        และจัดเรียงตามรายการลูกค้าอย่างเรียบร้อย เพื่อเตรียมสำหรับจัดส่งคืน
      </p>
      <p class="mt-2">
        เราใช้ถุงเฉพาะสำหรับแต่ละลูกค้าเพื่อป้องกันการปะปนของผ้า  
        พร้อมติดป้ายชื่อและหมายเลขออร์เดอร์ไว้ชัดเจน  
        และพนักงานจัดส่งจะยืนยันข้อมูลกับลูกค้าก่อนส่งมอบทุกครั้ง
      </p>
    </section>

    <!-- การส่งคืนถึงมือ -->
    <section>
      <h2 class="text-xl font-semibold text-indigo-700 mb-3">การส่งคืนถึงมือคุณ</h2>
      <p>
        พนักงานของเราจะนำผ้าที่จัดเตรียมไว้มาส่งถึงห้องพักหรือคอนโดของคุณ  
        ตามเวลาที่นัดหมายล่วงหน้า โดยจะแจ้งเตือนล่วงหน้าทางโทรศัพท์หรือแอปพลิเคชัน  
        เพื่อความสะดวกของลูกค้าในการรับผ้าอย่างราบรื่น
      </p>
      <p class="mt-2">
        ในกรณีที่ลูกค้าไม่สะดวกรับในเวลานั้น สามารถเปลี่ยนเวลาส่งคืนได้ภายในวันเดียวกัน  
        โดยไม่มีค่าใช้จ่ายเพิ่มเติม (หากอยู่ในพื้นที่ให้บริการ)
      </p>
    </section>

    <!-- หมายเหตุ -->
    <section>
      <h2 class="text-lg font-semibold text-indigo-700 mb-2">หมายเหตุสำคัญ</h2>
      <ul class="list-disc ml-6 space-y-2 text-slate-700">
        <li>กรุณาตรวจสอบผ้าให้ครบถ้วนทันทีหลังจากรับคืน</li>
        <li>หากพบข้อผิดพลาดในการจัดส่ง กรุณาแจ้งภายใน 24 ชั่วโมง</li>
        <li>ลูกค้าสามารถให้ความคิดเห็นหรือประเมินบริการผ่านระบบหลังการส่งคืนได้</li>
      </ul>
    </section>
  </main>

  <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</main>
</body>
</html>
