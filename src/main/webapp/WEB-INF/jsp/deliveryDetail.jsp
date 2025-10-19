<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>รายละเอียดบริการรับผ้า | WashMe+</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-white text-slate-800 min-h-screen flex flex-col bg-slate-50 font-sans">

  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

  <!-- Breadcrumb -->
  <nav class="max-w-6xl mx-auto px-6 mt-6 text-sm text-slate-500">
    <a href="${pageContext.request.contextPath}/home" class="hover:text-indigo-600">หน้าหลัก</a>
    <span class="mx-2">/</span>
    <span class="text-slate-700 font-medium">บริการรับผ้า</span>
  </nav>

  <!-- Header -->
  <section class="text-center py-10 bg-gradient-to-b from-indigo-50 to-white">
    <img src="${pageContext.request.contextPath}/assets/home/2.jpg"
             alt="พนักงานเข้ารับผ้า" class="h-28 mx-auto mb-4 object-contain">
    <h1 class="text-2xl font-bold text-indigo-700">
      เกี่ยวกับบริการรับผ้าของเรา
    </h1>
    <p class="text-slate-500 mt-2 max-w-3xl mx-auto">
      WashMe ให้บริการรับผ้าซัก อบ รีด ถึงหน้าห้องพักและคอนโด  
      สะดวก ประหยัดเวลา และมั่นใจในความสะอาดทุกขั้นตอน
    </p>
  </section>

  <!-- Main content -->
  <main class="max-w-5xl mx-auto px-6 py-10 space-y-12 leading-relaxed min-h-[calc(100vh-4rem)]">

    <!-- ขั้นตอนการรับผ้า -->
    <section>
      <h2 class="text-xl font-semibold text-indigo-700 mb-3">ขั้นตอนการเข้ารับผ้า</h2>
      <p>
        หลังจากที่คุณทำการจองบริการผ่านระบบ WashMe  
        พนักงานของเราจะเดินทางไปยังสถานที่ที่คุณระบุไว้ เช่น หอพัก คอนโด หรือบ้านพัก  
        ภายในเวลาที่คุณเลือกไว้ในระบบ เพื่อรับผ้าที่ต้องการซัก อบ หรือรีด
      </p>
      <p class="mt-2">
        พนักงานจะตรวจนับจำนวนผ้าเบื้องต้น พร้อมออกใบรับผ้าให้ลูกค้าตรวจสอบและยืนยันรายการ  
        เพื่อความถูกต้องและโปร่งใส โดยลูกค้าจะได้รับสำเนาใบรับผ้าฉบับหนึ่งเพื่อเก็บไว้ตรวจสอบสถานะได้ภายหลัง
      </p>
    </section>

    <!-- การดูแลผ้าขณะรับ -->
    <section>
      <h2 class="text-xl font-semibold text-indigo-700 mb-3">การดูแลผ้าขณะเข้ารับ</h2>
      <p>
        พนักงานของเราผ่านการอบรมให้สามารถตรวจแยกประเภทผ้าเบื้องต้น  
        เช่น เสื้อผ้าทั่วไป ผ้าขนหนู ผ้าปูที่นอน หรือผ้าละเอียดอ่อน  
        เพื่อให้สามารถจัดการแยกซักตามประเภทได้อย่างถูกต้อง  
        ลดความเสี่ยงในการเกิดความเสียหายระหว่างกระบวนการซัก
      </p>
      <p class="mt-2">
        ทุกออเดอร์จะได้รับรหัสอ้างอิงเฉพาะ เพื่อให้ลูกค้าสามารถติดตามการซักได้ง่าย  
        ผ้าที่รับทุกชิ้นจะถูกใส่ในถุงเฉพาะของลูกค้าและปิดผนึกอย่างปลอดภัย  
        เพื่อป้องกันการปะปนหรือสูญหายระหว่างขนส่ง
      </p>
    </section>

    <!-- จุดเด่นของบริการ -->
    <section>
      <h2 class="text-xl font-semibold text-indigo-700 mb-3">จุดเด่นของบริการรับผ้า WashMe+</h2>
      <ul class="list-disc ml-6 space-y-2 text-slate-700">
        <li>สะดวกสำหรับผู้พักอาศัยในหอพัก คอนโด และอพาร์ตเมนต์</li>
        <li>พนักงานเข้ารับผ้าตรงเวลาตามที่ลูกค้านัดไว้</li>
        <li>รับผ้าทั้งแบบรายครั้งและแบบรายเดือน</li>
        <li>มีการตรวจสอบและบันทึกข้อมูลออเดอร์ก่อนเข้าสู่ระบบซักจริง</li>
        <li>รับประกันความปลอดภัยของผ้าในทุกขั้นตอนการจัดเก็บและขนส่ง</li>
      </ul>
    </section>

    <!-- หมายเหตุ -->
    <section>
      <h2 class="text-lg font-semibold text-indigo-700 mb-2">หมายเหตุเพิ่มเติม</h2>
      <ul class="list-disc ml-6 space-y-2 text-slate-700">
        <li>กรุณาเตรียมผ้าไว้ล่วงหน้าอย่างน้อย 10 นาที ก่อนเวลานัดหมาย</li>
        <li>หากต้องการเปลี่ยนเวลารับ สามารถแจ้งผ่านระบบได้ก่อนถึงเวลาอย่างน้อย 1 ชั่วโมง</li>
        <li>กรณีลูกค้าต้องการบริการด่วนภายในวันเดียว สามารถเลือกแพ็กเกจ “Express 6 ชม.” ได้</li>
      </ul>
    </section>

  </main>

  <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>

</body>
</html>
