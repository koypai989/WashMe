<%@ page language="java" contentType="text/html; charset=UTF-8"
     pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>WashMe! | บริการซักรีดสะดวกสำหรับหอพัก/คอนโด</title>
<link rel="icon" href="${pageContext.request.contextPath}/favicon.ico" type="image/x-icon">
<script src="https://cdn.tailwindcss.com"></script>
<style>
    /* Custom style for the overlay to match the sample image's aesthetic */
    .hero-overlay {
        /* Darker overlay for text contrast and a gradient effect like WashXpress */
        background-color: rgba(0, 0, 0, 0.4); 
        background-image: linear-gradient(to right, rgba(0, 0, 0, 0.6) 30%, transparent 100%);
    }

    .slide-item {
        opacity: 0;
        transition: opacity 1.5s ease-in-out; 
    }
    .slide-item.active {
        opacity: 1;
    }
</style>
</head>
<body class="bg-slate-50 min-h-screen antialiased font-sans">
<c:if test="${not empty success}">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <script>
    window.addEventListener('DOMContentLoaded', () => {
      Swal.fire({
        title: 'สำเร็จ!',
        text: '${success}',
        icon: 'success',
        confirmButtonText: 'ตกลง',
        confirmButtonColor: '#4f46e5'
      });
    });
  </script>
</c:if>

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: { 'primary': '#4f46e5', 'primary-dark': '#4338ca' },
                }
            }
        }
    </script>
    
    <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>
     <main class="flex-grow min-h-[calc(100vh-4rem)]">
    <section class="relative w-full h-[700px] overflow-hidden">
        
        <div id="image-carousel" class="absolute inset-0">
            
            <div class="slide-item active absolute inset-0 bg-cover bg-center" 
                 style="background-image: url('${pageContext.request.contextPath}/assets/home/WashMe!.png');">
            </div>

            <div class="slide-item absolute inset-0 bg-cover bg-center" 
                 style="background-image: url('${pageContext.request.contextPath}/assets/home/Main1.png');">
            </div>

        </div>

        <div class="absolute inset-0 hero-overlay flex items-center justify-start">
            <div class="max-w-6xl mx-auto px-4 w-full">
                <div class="text-white pt-10">
                    <h1 class="text-6xl md:text-7xl font-extrabold leading-tight tracking-tighter">
                        WashMe!
                    </h1>
                    <p class="mt-2 text-2xl font-light text-primary-200">
                        Redefining Laundry Convenience for Condos & Dorms
                    </p>
                    
                    <div class="mt-8">
                         <a href="${pageContext.request.contextPath}/booking/new"
                            class="inline-flex items-center justify-center gap-2 rounded-xl bg-primary px-8 py-4 text-lg font-semibold text-white shadow-xl shadow-primary/40 transition duration-300 hover:bg-primary-dark transform hover:-translate-y-0.5">
                            เริ่มจองบริการซักรีด
                            <svg class="h-6 w-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14M12 5l7 7-7 7"/></svg>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const slides = document.querySelectorAll('.slide-item');
            let currentSlide = 0;

            function nextSlide() {
                // Check if there's more than one slide to run the carousel
                if (slides.length <= 1) return;

                // Hide current slide
                slides[currentSlide].classList.remove('active');
                
                // Move to the next slide, loop back to 0 if at the end
                currentSlide = (currentSlide + 1) % slides.length;
                
                // Show new current slide
                slides[currentSlide].classList.add('active');
            }

            // Start the carousel (change image every 6 seconds)
            if (slides.length > 1) {
                setInterval(nextSlide, 6000); 
            }
        });
    </script>
    
    <div class="max-w-6xl mx-auto px-4 pt-8 pb-16">
        <section class="mt-20 text-center">
            <h2 class="text-3xl font-bold text-slate-800 mb-4">
                เลือกบริการ และวัน เวลา รับ–ส่ง ซักรีดของคุณ
            </h2>
            <p class="text-lg text-slate-500 max-w-3xl mx-auto mb-12">
                WashMe พร้อมดูแลผ้าของคุณอย่างมืออาชีพ เรามีบริการที่หลากหลายเพื่อให้เหมาะกับความต้องการของคุณ
            </p>
    
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-5 gap-6 justify-center">
    
                <div class="bg-white border border-slate-200 rounded-3xl shadow-lg p-6 w-full transform hover:scale-[1.03] transition-all duration-300 group hover:shadow-xl hover:border-primary">
                    <h3 class="text-lg font-bold text-primary mb-2">ซักผ้าปกติ</h3>
                    <div class="text-2xl font-extrabold text-slate-900 mb-1">50 <span class="text-xl font-semibold">฿/</span></div>
                    <div class="text-sm font-medium">มากที่สุด5กิโลกรัม</div>
                    <p class="text-slate-500 text-sm mb-5 min-h-[40px]">เหมาะสำหรับผ้าทั่วไป</p>
                    <a href="${pageContext.request.contextPath}/booking/new"
                        class="inline-block bg-primary group-hover:bg-primary-dark text-white px-5 py-2 rounded-full text-sm font-medium shadow-md transition">
                        เลือกบริการ →
                    </a>
                </div>
    
                <div class="bg-white border border-slate-200 rounded-3xl shadow-lg p-6 w-full transform hover:scale-[1.03] transition-all duration-300 group hover:shadow-xl hover:border-primary">
                    <h3 class="text-lg font-bold text-primary mb-2">ซักผ้าด่วน</h3>
                    <div class="text-2xl font-extrabold text-slate-900 mb-1">80 <span class="text-xl font-semibold">฿</span></div>
                    <div class="text-sm font-medium">มากที่สุด5กิโลกรัม</div>
                    <p class="text-slate-500 text-sm mb-5 min-h-[40px]">รับ–ส่งภายในวันเดียว</p>
                    <a href="${pageContext.request.contextPath}/booking/new"
                        class="inline-block bg-primary group-hover:bg-primary-dark text-white px-5 py-2 rounded-full text-sm font-medium shadow-md transition">
                        เลือกบริการ →
                    </a>
                </div>
    
                <div class="bg-white border border-slate-200 rounded-3xl shadow-lg p-6 w-full transform hover:scale-[1.03] transition-all duration-300 group hover:shadow-xl hover:border-primary">
                    <h3 class="text-lg font-bold text-primary mb-2">ซักผ้าหนัก</h3>
                    <div class="text-2xl font-extrabold text-slate-900 mb-1">100 <span class="text-xl font-semibold">฿</span></div>
                    <div class="text-sm font-medium">มากที่สุด10กิโลกรัม</div>
                    <p class="text-slate-500 text-sm mb-5 min-h-[40px]">เหมาะกับผ้าห่ม / ผ้านวม</p>
                    <a href="${pageContext.request.contextPath}/booking/new"
                        class="inline-block bg-primary group-hover:bg-primary-dark text-white px-5 py-2 rounded-full text-sm font-medium shadow-md transition">
                        เลือกบริการ →
                    </a>
                </div>
    
                <div class="bg-white border border-slate-200 rounded-3xl shadow-lg p-6 w-full transform hover:scale-[1.03] transition-all duration-300 group hover:shadow-xl hover:border-primary">
                    <h3 class="text-lg font-bold text-primary mb-2">รีดผ้า</h3>
                    <div class="text-2xl font-extrabold text-slate-900 mb-1">30 <span class="text-xl font-semibold">฿</span></div>
                    <div class="text-sm font-medium">มากที่สุด5กิโลกรัม</div>
                    <p class="text-slate-500 text-sm mb-5 min-h-[40px]">บริการรีดเรียบ กลิ่นหอมสะอาด</p>
                    <a href="${pageContext.request.contextPath}/booking/new"
                        class="inline-block bg-primary group-hover:bg-primary-dark text-white px-5 py-2 rounded-full text-sm font-medium shadow-md transition">
                        เลือกบริการ →
                    </a>
                </div>
    
                <div class="bg-white border-2 border-primary rounded-3xl shadow-xl p-6 w-full transform scale-[1.05] hover:scale-[1.08] transition-all duration-300 group shadow-primary/20">
                    <span class="absolute top-0 right-0 -mt-3 -mr-3 px-3 py-1 bg-amber-500 text-white text-xs font-bold rounded-full shadow-lg transform rotate-3">แนะนำ!</span>
                    <h3 class="text-lg font-bold text-primary mb-2">ซักรีดพร้อมกัน</h3>
                    <div class="text-3xl font-extrabold text-primary mb-1">70 <span class="text-xl font-semibold">฿</span></div>
                    <div class="text-sm font-medium">มากที่สุด5กิโลกรัม</div>
                    <p class="text-slate-600 text-sm mb-5 min-h-[40px] font-medium">ครบทั้งซักและรีด พร้อมส่งถึงที่</p>
                    <a href="${pageContext.request.contextPath}/booking/new"
                        class="inline-block bg-primary group-hover:bg-primary-dark text-white px-6 py-2.5 rounded-full text-base font-semibold shadow-lg shadow-primary/40 transition">
                        เลือกบริการ →
                    </a>
                </div>
    
            </div>
        </section>

    </div><section class="mt-12 bg-white py-16">
        <div class="max-w-6xl mx-auto px-4 text-center">
            <h2 class="text-3xl font-bold text-slate-800 mb-3">
                ขั้นตอนการให้บริการ
            </h2>
            <p class="text-slate-500 text-lg max-w-2xl mx-auto mb-12">
                การให้บริการของเราถูกออกแบบมาเพื่อความสะดวกสบายและความรวดเร็ว ทำให้การใช้บริการซักอบรีดของคุณไม่ยุ่งยาก
            </p>

            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8">
                
                <div class="group relative rounded-2xl shadow-lg border border-slate-100 p-6 text-left transform transition duration-300 hover:shadow-xl">
                    <div class="absolute -top-4 -left-4 h-10 w-10 flex items-center justify-center bg-primary rounded-full text-white font-bold text-lg shadow-lg">1</div>
                    <img src="${pageContext.request.contextPath}/assets/home/1.jpg"
                            alt="สั่งจองออนไลน์" class="h-28 mx-auto mb-4 object-contain">
                    <h3 class="font-bold text-xl text-slate-800 mb-2">สั่งจองออนไลน์</h3>
                    <p class="text-sm text-slate-600 mb-4">
                        เลือกบริการและเวลาที่คุณสะดวกสำหรับบริการซักอบรีดผ่านระบบของเราได้ทันที
                    </p>
                    <a href="${pageContext.request.contextPath}/booking/new"
                        class="text-primary text-sm font-semibold hover:underline flex items-center">
                        สั่งจองตอนนี้
                        <svg class="h-4 w-4 ml-1" viewBox="0 0 24 24" fill="none"><path d="M5 12h14M13 5l7 7-7 7" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
                    </a>
                </div>

                <div class="group relative rounded-2xl shadow-lg border border-slate-100 p-6 text-left transform transition duration-300 hover:shadow-xl">
                    <div class="absolute -top-4 -left-4 h-10 w-10 flex items-center justify-center bg-primary rounded-full text-white font-bold text-lg shadow-lg">2</div>
                    <img src="${pageContext.request.contextPath}/assets/home/2.jpg"
                            alt="พนักงานเข้ารับผ้า" class="h-28 mx-auto mb-4 object-contain">
                    <h3 class="font-bold text-xl text-slate-800 mb-2">พนักงานเข้ารับผ้า</h3>
                    <p class="text-sm text-slate-600 mb-4">
                        พนักงานจะเข้ารับผ้าตามเวลาที่คุณนัดหมาย พร้อมออกใบรับผ้าให้คุณตรวจสอบ
                    </p>
                    <a href="${pageContext.request.contextPath}/service/delivery-detail"
                        class="text-primary text-sm font-semibold hover:underline flex items-center">
                        รายละเอียดการรับผ้า
                        <svg class="h-4 w-4 ml-1" viewBox="0 0 24 24" fill="none"><path d="M5 12h14M13 5l7 7-7 7" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
                    </a>
                </div>

                <div class="group relative rounded-2xl shadow-lg border border-slate-100 p-6 text-left transform transition duration-300 hover:shadow-xl">
                    <div class="absolute -top-4 -left-4 h-10 w-10 flex items-center justify-center bg-primary rounded-full text-white font-bold text-lg shadow-lg">3</div>
                    <img src="${pageContext.request.contextPath}/assets/home/3.jpg"
                            alt="ทำความสะอาด" class="h-28 mx-auto mb-4 object-contain">
                    <h3 class="font-bold text-xl text-slate-800 mb-2">ทำความสะอาด</h3>
                    <p class="text-sm text-slate-600 mb-4">
                        ทีมงานจะซักและรีดด้วยเครื่องซักรีดมาตรฐาน พร้อมตรวจสอบความเรียบร้อยก่อนจัดส่ง
                    </p>
                    <a href="${pageContext.request.contextPath}/service/clean-detail"
                        class="text-primary text-sm font-semibold hover:underline flex items-center">
                        รายละเอียดการซักอบรีด
                        <svg class="h-4 w-4 ml-1" viewBox="0 0 24 24" fill="none"><path d="M5 12h14M13 5l7 7-7 7" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
                    </a>
                </div>

                <div class="group relative rounded-2xl shadow-lg border border-slate-100 p-6 text-left transform transition duration-300 hover:shadow-xl">
                    <div class="absolute -top-4 -left-4 h-10 w-10 flex items-center justify-center bg-primary rounded-full text-white font-bold text-lg shadow-lg">4</div>
                    <img src="${pageContext.request.contextPath}/assets/home/4.jpg"
                            alt="จัดส่งคืน" class="h-28 mx-auto mb-4 object-contain">
                    <h3 class="font-bold text-xl text-slate-800 mb-2">ส่งผ้าคืน</h3>
                    <p class="text-sm text-slate-600 mb-4">
                        พนักงานจะจัดส่งผ้าที่ซักและรีดเรียบร้อยแล้วกลับถึงมือคุณตามเวลาที่นัดหมาย
                    </p>
                    <a href="${pageContext.request.contextPath}/service/return-detail"
                        class="text-primary text-sm font-semibold hover:underline flex items-center">
                        รายละเอียดการส่งคืนผ้า
                        <svg class="h-4 w-4 ml-1" viewBox="0 0 24 24" fill="none"><path d="M5 12h14M13 5l7 7-7 7" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
                    </a>
                </div>

            </div>
        </div>
    </section>

    <section class="relative overflow-hidden bg-primary/5 py-20 mt-16">
        <div class="absolute inset-0 overflow-hidden pointer-events-none">
            <div class="absolute top-10 left-10 w-48 h-48 bg-primary/10 rounded-full opacity-70 blur-2xl"></div>
            <div class="absolute bottom-0 right-0 w-64 h-64 bg-primary/15 rotate-12 rounded-full opacity-40 blur-3xl"></div>
            <div class="absolute top-1/3 right-10 w-28 h-28 bg-primary/20 rounded-xl rotate-45 opacity-70"></div>
        </div>

        <div class="relative max-w-5xl mx-auto text-center px-6">
            <h2 class="text-3xl md:text-4xl font-extrabold text-slate-900 mb-4">
                ทำไมต้องเลือก <span class="text-primary">WashMe</span>
            </h2>
            <p class="text-primary font-bold text-xl mb-4">
                บริการซักอบรีดครบวงจร รับถึงห้อง สะดวก สบาย และคุ้มค่า
            </p>
            <p class="text-slate-700 leading-relaxed text-base md:text-lg max-w-3xl mx-auto">
                ในยุคปัจจุบันที่เวลาเป็นสิ่งมีค่า การทำงานบ้านไม่ใช่เรื่องเล็กอีกต่อไป WashMe ช่วยให้คุณประหยัดเวลา
                และใช้ชีวิตอย่างมีความสุขมากขึ้น ด้วยบริการซักอบรีดแบบครบวงจรที่ให้คุณสามารถจองเวลา รับ–ส่ง
                และติดตามสถานะได้แบบเรียลไทม์ เหมาะสำหรับนักศึกษา คนทำงาน หรือผู้อยู่อาศัยในหอพักและคอนโด
                ที่ต้องการความสะดวกสบายและคุณภาพในการดูแลผ้าอย่างมืออาชีพ
            </p>
            <div class="mt-8">
                <a href="${pageContext.request.contextPath}/booking/new"
                    class="inline-flex items-center justify-center rounded-full bg-primary px-8 py-3 text-lg font-semibold text-white shadow-xl shadow-primary/30 transition duration-300 hover:bg-primary-dark">
                    เริ่มใช้บริการ WashMe
                </a>
            </div>
        </div>
    </section>
</main>
    <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
</body>
</html>