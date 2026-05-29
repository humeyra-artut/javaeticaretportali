<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Kullanıcı Yönetimi - GlowBeauty</title>
  <style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f8f9fa; padding: 40px; margin: 0; }
    .container { max-width: 1000px; margin: 0 auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
    h2 { color: #333; border-bottom: 2px solid #eee; padding-bottom: 15px; margin-top: 0; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th { background: #6f42c1; color: white; padding: 12px; text-align: left; }
    td { padding: 15px 12px; border-bottom: 1px solid #f1f1f1; vertical-align: middle; }
    .role-badge { padding: 6px 12px; border-radius: 20px; font-size: 13px; font-weight: bold; color: white; }
    .nav-back { display: inline-block; margin-top: 20px; color: #007bff; text-decoration: none; font-weight: bold; transition: 0.2s; }
    .nav-back:focus { outline: 2px solid #007bff; outline-offset: 2px; }
  </style>
</head>
<body>
<div class="container">
  <h2>👥 Sistem Kullanıcıları</h2>

  <c:choose>
    <c:when test="${empty userList}">
      <p style="text-align: center; color: #666; padding: 20px;">Sistemde kayıtlı kullanıcı bulunmuyor.</p>
    </c:when>
    <c:otherwise>
      <table>
        <thead>
        <tr>
          <th>ID</th>
          <th>Ad Soyad</th>
          <th>E-posta</th>
          <th>Telefon</th>
          <th>Kayıt Tarihi</th>
          <th>Rol</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="u" items="${userList}">
          <tr>
            <td><strong>#${u.id}</strong></td>
            <td>${u.fullName}</td>
            <td>${u.email}</td>
            <td>${empty u.phone ? '-' : u.phone}</td>
            <td><fmt:formatDate value="${u.createdAt}" pattern="dd.MM.yyyy HH:mm" timeZone="Europe/Istanbul"/></td>
            <td>
              <c:choose>
                <c:when test="${u.role == 'ADMIN'}">
                  <span class="role-badge" style="background-color: #dc3545;">YÖNETİCİ</span>
                </c:when>
                <c:otherwise>
                  <span class="role-badge" style="background-color: #17a2b8;">MÜŞTERİ</span>
                </c:otherwise>
              </c:choose>
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
    </c:otherwise>
  </c:choose>

  <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-back" tabindex="0">⬅ Kontrol Merkezine Dön</a>
</div>
</body>
</html>