<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>จัดการผู้ใช้ | WashMe</title>

  <script src="https://cdn.tailwindcss.com"></script>

  <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet"/>
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
</head>
<body class="bg-slate-50 min-h-screen" >

  <%@ include file="/WEB-INF/views/fragments/navbar.jspf" %>

  <main class="max-w-6xl mx-auto px-4 py-8 min-h-[calc(100vh-4rem)]">
    <header class="mb-6">
      <h1 class="text-2xl font-semibold text-slate-800">จัดการผู้ใช้</h1>
      <p class="text-slate-600 mt-1">แก้ไข/ยืนยัน/ลบข้อมูลผู้ใช้ในระบบ</p>
      <form method="get" action="${pageContext.request.contextPath}/adminManager"
            class="mt-4 flex items-center gap-2">
        <input type="text" name="q" placeholder="พิมพ์ชื่อผู้ใช้เพื่อค้นหา..."
              value="${fn:escapeXml(q)}"
              class="w-full md:w-80 rounded-lg border border-slate-300 px-3 py-2
                      focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        <button type="submit"
                class="rounded-lg bg-indigo-600 px-4 py-2 text-white hover:bg-indigo-700">
          ค้นหา
        </button>
        <c:if test="${not empty q}">
          <a href="${pageContext.request.contextPath}/adminManager"
            class="rounded-lg border border-slate-300 px-4 py-2 text-slate-700 hover:bg-slate-50">
            ล้างการค้นหา
          </a>
        </c:if>
      </form>
      <c:if test="${not empty q}">
        <div class="mt-2 text-sm text-slate-600">
          ผลการค้นหา: "<span class="font-medium">${fn:escapeXml(q)}</span>"
          — พบทั้งหมด <span class="font-medium">${resultCount}</span> รายการ
        </div>
      </c:if>
    </header>

    <c:forEach var="user" items="${userList}">
      <c:if test="${user.fullName ne 'Admin'}">
        <div class="bg-white border border-slate-200 rounded-xl shadow-sm p-5 mb-4">

          <c:choose>
            <c:when test="${editUserId eq user.userId}">
              <form method="post" action="<c:url value='/updateUser'/>" class="space-y-6">
                <c:if test="${not empty _csrf}">
                  <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                </c:if>
                <input type="hidden" name="userId" value="${user.userId}"/>

                <div>
                  <h3 class="text-sm font-semibold text-slate-700 mb-3">ข้อมูลบัญชี</h3>
                  <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div>
                      <label class="block text-sm text-slate-600 mb-1">ชื่อผู้ใช้</label>
                      <input type="text" name="fullName" value="${user.fullName}" maxlength="100" required
                             class="w-full rounded-xl border border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
                    </div>
                    <div>
                      <label class="block text-sm text-slate-600 mb-1">อีเมล</label>
                      <input type="email" name="email" value="${user.email}" maxlength="255" required
                             class="w-full rounded-xl border border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
                    </div>
                    <div>
                      <label class="block text-sm text-slate-600 mb-1">เบอร์โทรศัพท์</label>
                      <input type="text" name="phone" value="${user.phone}" minlength="10" maxlength="10"
                             class="w-full rounded-xl border border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
                    </div>
                    <div>
                      <label class="block text-sm text-slate-600 mb-1">เลขห้อง</label>
                      <input type="text" name="roomNumber" value="${user.roomNumber}" maxlength="20"
                             class="w-full rounded-xl border border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
                    </div>
                  </div>
                </div>

                <div>
                  <h3 class="text-sm font-semibold text-slate-700 mb-3">หอพัก &amp; เครดิต</h3>
                  <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div class="md:col-span-2">
                      <label class="block text-sm text-slate-600 mb-1">หอพัก</label>
                      <select id="dormId" name="dormId" class="js-dorm w-full">
                        <option value="">-- เลือกหอพัก --</option>
                        <c:forEach var="d" items="${dormList}">
                          <option value="${d.dormId}"
                                  data-img="<c:url value='/assets/dorm/${d.imgName}'/>"
                                  <c:if test="${d.dormId eq user.dormId}">selected</c:if>>
                            ${d.dormName}
                          </option>
                        </c:forEach>
                      </select>
                    </div>
                    <div>
                      <label class="block text-sm text-slate-600 mb-1">credit</label>
                      <input type="text" name="credit" value="${user.credit}" maxlength="20"
                             class="w-full rounded-xl border border-slate-300 focus:border-indigo-500 focus:ring-indigo-500"/>
                    </div>
                  </div>
                </div>

                <div class="flex flex-wrap gap-2 justify-end border-t border-slate-200 pt-4">
                  <button type="submit"
                          class="inline-flex items-center px-4 py-2 rounded-xl bg-indigo-600 text-white hover:bg-indigo-700">
                    บันทึก
                  </button>
                  <button type="button"
                          onclick="location.href='<c:url value='/adminManager'/>'"
                          class="inline-flex items-center px-4 py-2 rounded-xl border border-slate-300 text-slate-700 hover:bg-slate-50">
                    ยกเลิก
                  </button>
                </div>
              </form>
            </c:when>

            <c:otherwise>
              <div class="grid grid-cols-1 md:grid-cols-3 gap-3 text-sm">
                <p><span class="text-slate-500">UID:</span> <span class="text-slate-800">
                  ${empty user.fullName ? '-' : user.userId}</span></p>
                <p><span class="text-slate-500">ชื่อผู้ใช้:</span> <span class="text-slate-800">
                  ${empty user.fullName ? '-' : user.fullName}</span></p>
                <p><span class="text-slate-500">อีเมล:</span> <span class="text-slate-800">
                  ${empty user.email ? '-' : user.email}</span></p>
                <p><span class="text-slate-500">เบอร์:</span> <span class="text-slate-800">
                  ${empty user.phone ? '-' : user.phone}</span></p>
                <p><span class="text-slate-500">เลขห้อง:</span> <span class="text-slate-800">
                  ${empty user.roomNumber ? '-' : user.roomNumber}</span></p>
                <p><span class="text-slate-500">หอพัก:</span> <span class="text-slate-800">
                  ${empty user.dormId ? '-' : user.dormId}</span></p>
                <p><span class="text-slate-500">ยืนยันตัวตน:</span> <span class="text-slate-800">
                  ${user.verified ? 'ยืนยันแล้ว' : 'ยังไม่ได้ยืนยัน'}</span></p>
                <p><span class="text-slate-500">สิทธิ์:</span> <span class="text-slate-800">
                  ${empty user.role ? '-' : user.role}</span></p>
                  <p><span class="text-slate-500">credit:</span> <span class="text-slate-800">
                  ${empty user.credit ? '-' : user.credit}</span></p>
              </div>

              <div class="flex flex-wrap gap-2 mt-4">
                <form method="post" action="<c:url value='/deleteUser'/>" onsubmit="return confirm('ลบผู้ใช้รายนี้?');">
                  <c:if test="${not empty _csrf}">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                  </c:if>
                  <input type="hidden" name="userId" value="${user.userId}"/>
                  <button type="submit"
                          class="inline-flex items-center px-3 py-2 rounded-lg bg-red-50 text-red-700 hover:bg-red-100 border border-red-200">
                    ลบผู้ใช้
                  </button>
                </form>

                <c:choose>
                    <c:when test="${user.verified}">
                        <c:set var="confirmMsg" value="ยกเลิกการยืนยันผู้ใช้รายนี้?"/>
                    </c:when>
                    <c:otherwise>
                        <c:set var="confirmMsg" value="ยืนยันผู้ใช้รายนี้?"/>
                    </c:otherwise>
                </c:choose>
                <form method="post"
                    action="<c:url value='/changeUserVerify'/>"
                    onsubmit="return confirm('${confirmMsg}');">
                     <button type="submit"
                          class="inline-flex items-center px-3 py-2 rounded-lg border border-slate-300 text-green-700 hover:bg-slate-50">
                    <c:choose>
                        <c:when test="${user.verified}">ยกเลิกการยืนยัน</c:when>
                        <c:otherwise>ยืนยันผู้ใช้</c:otherwise>
                    </c:choose>

                  </button>
                <input type="hidden" name="userId" value="${user.userId}"/>
                </form>


                <form method="get" action="<c:url value='/adminManager'/>">
                  <input type="hidden" name="editUserId" value="${user.userId}"/>
                  <input type="hidden" name="q" value="${fn:escapeXml(q)}"/>
                  <button type="submit"
                          class="inline-flex items-center px-3 py-2 rounded-lg border border-slate-300 text-yellow-600 hover:bg-slate-50">
                    แก้ไขผู้ใช้
                  </button>
                </form>
                <form method="Post" action="<c:url value='/orderDetail' />">
                  <input type="hidden" name="userId" value="${user.userId}"/>
                  <button type="submit"
                          class="inline-flex items-center px-3 py-2 rounded-lg border border-slate-300 hover:bg-slate-50">
                    รายละเอียดคำสั่งจอง
                  </button>
                </form>
              </div>
            </c:otherwise>
          </c:choose>

        </div>
      </c:if>
    </c:forEach>
  </main>

    <%@ include file="/WEB-INF/views/fragments/footer.jspf" %>
  <script>
    function formatDorm (option) {
      if (!option.id) return option.text;
      var $el = $(option.element);
      var img = $el.data('img');
      var text = option.text;
      var $tpl = $(
        '<span class="flex items-center gap-2">' +
          (img ? '<img src="' + img + '" class="w-7 h-7 object-cover rounded-md" />' : '') +
          '<span class="text-slate-800">' + text + '</span>' +
        '</span>'
      );
      return $tpl;
    }

    $(function () {
      $('.js-dorm').select2({
        templateResult: formatDorm,
        templateSelection: formatDorm,
        escapeMarkup: function (m) { return m; },
        width: '100%',
        minimumResultsForSearch: 5
      });
    });
  </script>
</body>
</html>
