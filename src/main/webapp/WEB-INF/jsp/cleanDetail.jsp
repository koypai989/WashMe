<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>รายละเอียดบริการซักอบรีด | WashMe+</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-white text-slate-800 font-sans">

  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

  <!-- Breadcrumb -->
  <nav class="max-w-6xl mx-auto px-6 mt-6 text-sm text-slate-500 flex items-center gap-1">
    <a href="${pageContext.request.contextPath}/home" class="hover:text-indigo-600">หน้าหลัก</a>
    <span class="mx-2">/</span>
    <span class="text-slate-700 font-medium">บริการซักอบรีด</span>
  </nav>

  <!-- Header -->
  <section class="text-center py-10 bg-gradient-to-b from-indigo-50 to-white">
    <img src="${pageContext.request.contextPath}/assets/home/3.jpg"
             alt="ทำความสะอาด" class="h-28 mx-auto mb-4 object-contain">
    <h1 class="text-2xl font-bold text-indigo-700">
      เกี่ยวกับบริการซักอบรีดของเรา
    </h1>
    <p class="text-slate-500 mt-2 max-w-3xl mx-auto">
      WashMe ให้บริการซัก อบ รีด และรับผ้าถึงห้องในตัวเมืองเชียงใหม่  
      มุ่งเน้นคุณภาพ ความสะอาด และความสะดวกสำหรับผู้พักอาศัยในหอพักและคอนโด
    </p>
  </section>

  <!-- Main Content -->
  <main class="max-w-5xl mx-auto px-6 py-10 space-y-12 leading-relaxed min-h-[calc(100vh-4rem)]">

    <!-- แนะนำบริการ -->
    <section>
      <h2 class="text-xl font-semibold text-indigo-700 mb-3">บริการซักอบรีด WashMe+</h2>
      <p>
        WashMe มอบความสะดวกให้คุณด้วยการบริการซักอบรีดครบวงจร  
        ตั้งแต่รับผ้าถึงห้อง พับเรียบ ส่งคืนสะอาด หอม และพร้อมใช้งานในทุกวัน  
        เหมาะสำหรับลูกค้าหอพัก คอนโด หรือผู้ที่ไม่มีเวลาทำความสะอาดผ้าด้วยตัวเอง
      </p>
      <p class="mt-2">
        ทุกออเดอร์ได้รับการดูแลด้วยระบบติดตามสถานะอัตโนมัติ ลูกค้าสามารถเช็กขั้นตอนของผ้าได้แบบเรียลไทม์  
        เพื่อความมั่นใจและความโปร่งใสในทุกขั้นตอน
      </p>
    </section>

    <!-- ขั้นตอนการทำความสะอาด -->
    <section>
      <h2 class="text-xl font-semibold text-indigo-700 mb-3">ขั้นตอนการทำความสะอาดของ WashMe+</h2>
      <p>
        บริการของเราผ่านขั้นตอนมาตรฐานเดียวกันทุกครั้ง เพื่อให้ผ้าทุกชิ้นสะอาด หอม และถนอมใยผ้ามากที่สุด  
        โดยทีมงานจะดำเนินงานด้วยเครื่องจักรและผลิตภัณฑ์ที่ผ่านการรับรองคุณภาพ
      </p>

      <div class="mt-6 space-y-6">
        <div>
          <h3 class="text-lg font-semibold text-slate-800">1. ตรวจเช็กและคัดแยกผ้า</h3>
          <p class="text-slate-700">
            พนักงานตรวจสอบผ้าทุกชิ้นก่อนเข้าสู่กระบวนการซัก แยกตามประเภท เช่น ผ้าขาว–สี  
            ผ้าขนหนู ผ้าปูที่นอน และผ้าละเอียดอ่อน เพื่อเลือกสูตรน้ำยาและอุณหภูมิที่เหมาะสม  
            พร้อมบันทึกรายการผ้าลงระบบเพื่อติดตามต่อได้ตลอดขั้นตอน
          </p>
        </div>

        <div>
          <h3 class="text-lg font-semibold text-slate-800">2. ซักผ้าด้วยระบบควบคุมคุณภาพ</h3>
          <p class="text-slate-700">
            ใช้เครื่องซักมาตรฐานอุตสาหกรรมและน้ำยาซักสูตรเฉพาะของ WashMe  
            ที่ช่วยขจัดคราบสกปรกและฆ่าเชื้อแบคทีเรียโดยไม่ทำลายใยผ้า  
            ระบบซักอัตโนมัติจะควบคุมเวลาและแรงปั่นให้เหมาะสมกับเนื้อผ้าแต่ละประเภท
          </p>
        </div>

        <div>
          <h3 class="text-lg font-semibold text-slate-800">3. อบแห้งในอุณหภูมิควบคุม</h3>
          <p class="text-slate-700">
            หลังซักเสร็จ ผ้าจะถูกอบในระบบลมร้อนควบคุมอุณหภูมิ  
            เพื่อให้ผ้าแห้งสนิทโดยไม่ทำลายเนื้อผ้า และลดกลิ่นอับชื้น  
            ระบบตรวจจับความชื้นอัตโนมัติของเราช่วยให้ผ้าแห้งพอดีทุกครั้ง
          </p>
        </div>

        <div>
          <h3 class="text-lg font-semibold text-slate-800">4. รีดและพับอย่างประณีต</h3>
          <p class="text-slate-700">
            ขั้นตอนการรีดใช้เตารีดไอน้ำแรงดันสูง รีดเรียบทุกชิ้นพร้อมพับตามมาตรฐาน  
            และจัดเก็บลงถุงสะอาดเฉพาะของลูกค้า พร้อมติดป้ายรหัสสำหรับการตรวจสอบก่อนจัดส่ง
          </p>
        </div>

        <div>
          <h3 class="text-lg font-semibold text-slate-800">5. ตรวจสอบคุณภาพก่อนส่งต่อ</h3>
          <p class="text-slate-700">
            ก่อนออกจากร้าน ทีม QC จะตรวจเช็กสภาพผ้า ความสะอาด กลิ่น และความเรียบ  
            เพื่อให้มั่นใจว่าทุกชุดผ่านมาตรฐาน WashMe+ ก่อนเข้าสู่ขั้นตอนจัดส่งให้ลูกค้า
          </p>
        </div>
      </div>
    </section>

    <!-- หมายเหตุ -->
    <section>
      <h2 class="text-lg font-semibold text-indigo-700 mb-2">หมายเหตุเพิ่มเติม</h2>
      <ul class="list-disc ml-6 space-y-2 text-slate-700">
        <li>บริการรับผ้าครอบคลุมเฉพาะพื้นที่ตัวเมืองเชียงใหม่และบริเวณใกล้เคียง</li>
        <li>สามารถนัดเวลารับผ้าได้ผ่านระบบออนไลน์ล่วงหน้า</li>
        <li>หากต้องการบริการเร่งด่วนภายในวันเดียว สามารถเลือกแพ็กเกจ Express 6 ชั่วโมง</li>
      </ul>
    </section>
  </main>
  <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>

</body>
</html>
