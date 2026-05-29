<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Siparişlerim - GlowBeauty</title>
  <style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f8f9fa; margin: 0; }
    .navbar { background-color: #343a40; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
    .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 16px; }
    .container { max-width: 900px; margin: 50px auto; background: white; padding: 40px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { padding: 15px; text-align: left; border-bottom: 1px solid #ddd; }
    th { background-color: #f1f3f5; }
    .status-badge { padding: 6px 12px; border-radius: 20px; font-size: 14px; font-weight: bold; color: white; }
    .btn-detail { padding: 8px 15px; background-color: #17a2b8; color: white; text-decoration: none; border-radius: 4px; font-size: 14px; }
  </style>
</head>
<body>

<nav class="navbar">
  <a href="home" style="font-size: 24px; font-weight: bold;">GlowBeauty Store</a>
  <div>
    <a href="home">Ana Sayfa</a>
    <a href="cart.jsp">Sepetim</a>
    <a href="LogoutServlet">Çıkış Yap</a>
  </div>
</nav>

<div class="container">
  <h2>Sipariş Geçmişim</h2>

  <c:choose>
    <%-- Sipariş listesi boşsa çalışacak kısım --%>
    <c:when test="${empty orders}">
      <div style="text-align: center; padding: 40px; color: #666;">
        Henüz hiç sipariş vermemişsiniz. <br><br>
        <a href="home" style="color: #007bff; text-decoration: none; font-weight: bold;">Alışverişe Başla</a>
      </div>
    </c:when>

    <%-- Siparişler varsa tabloyu oluştur --%>
    <c:otherwise>
      <table>
        <thead>
        <tr>
          <th>Sipariş No</th>
          <th>Tarih</th>
          <th>Toplam Tutar</th>
          <th>Durum</th>
          <th>İşlem</th> <%-- YENİ EKLENEN: İşlem Sütunu --%>
        </tr>
        </thead>
        <tbody>
          <%-- Kılavuz Madde 9: Döngü ile siparişleri listeleme --%>
        <c:forEach var="order" items="${orders}">
          <tr>
            <td>#${order.id}</td>

              <%-- Kılavuz Madde 9: Tarihi düzgün bir formata çevirme. DÜZELTME: Türkiye saati (Europe/Istanbul) eklendi --%>
            <td><fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm" timeZone="Europe/Istanbul"/></td>

              <%-- Kılavuz Madde 9: Fiyatı TL formatında yazdırma --%>
            <td><fmt:formatNumber value="${order.totalAmount}" type="number" currencySymbol="TL"/></td>

            <td>
                <%-- Kılavuz Madde 9 & 14: Duruma göre farklı renklerde Badge gösterme --%>
              <c:choose>
                <c:when test="${order.status == 'Beklemede' || order.status == 'PENDING'}">
                  <span class="status-badge" style="background-color: #fd7e14;">Beklemede</span>
                </c:when>
                <%-- YENİ EKLENEN: İptal edildi rengi --%>
                <c:when test="${order.status == 'İptal Edildi'}">
                  <span class="status-badge" style="background-color: #dc3545;">İptal Edildi</span>
                </c:when>
                <c:when test="${order.status == 'Hazırlanıyor'}">
                  <span class="status-badge" style="background-color: #007bff;">Hazırlanıyor</span>
                </c:when>
                <c:when test="${order.status == 'Kargoya Verildi'}">
                  <span class="status-badge" style="background-color: #6f42c1;">Kargoya Verildi</span>
                </c:when>
                <c:otherwise>
                  <span class="status-badge" style="background-color: #28a745;">${order.status}</span>
                </c:otherwise>
              </c:choose>
            </td>

              <%-- YENİ EKLENEN: İptal Et Butonu (Sadece Beklemede olanlar için) --%>
            <td>
              <c:if test="${order.status == 'Beklemede' || order.status == 'PENDING'}">
                <form action="cancel-order" method="post" style="display:inline;">
                  <input type="hidden" name="orderId" value="${order.id}">
                  <button type="submit" class="btn-detail" style="background-color: #dc3545; border: none; cursor: pointer;" onclick="return confirm('Siparişi iptal etmek istediğinize emin misiniz?');">İptal Et</button>
                </form>
              </c:if>
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
    </c:otherwise>
  </c:choose>
</div>

</body>
</html>