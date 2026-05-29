<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Sipariş Yönetimi - GlowBeauty </title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; background: #f8f9fa; padding: 40px; margin: 0; }
    .container { max-width: 1000px; margin: 0 auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
    h2 { color: #333; border-bottom: 2px solid #eee; padding-bottom: 15px; margin-top: 0; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th { background: #fd7e14; color: white; padding: 12px; text-align: left; }
    td { padding: 15px 12px; border-bottom: 1px solid #f1f1f1; vertical-align: middle; }

    select { padding: 8px; border: 1px solid #ddd; border-radius: 4px; outline: none; transition: 0.2s; }
    select:focus { border-color: #fd7e14; box-shadow: 0 0 0 2px rgba(253,126,20,0.25); }
    .btn-update { background: #28a745; color: white; border: none; padding: 8px 15px; border-radius: 4px; cursor: pointer; font-weight: bold; margin-left: 10px; transition: 0.2s;}
    .btn-update:hover { background: #218838; }
    .btn-update:focus { outline: 2px solid #218838; outline-offset: 2px; }
    .nav-back { display: inline-block; margin-top: 20px; color: #007bff; text-decoration: none; font-weight: bold; transition: 0.2s; }
    .nav-back:focus { outline: 2px solid #007bff; outline-offset: 2px; }
  </style>
</head>
<body>
<div class="container">
  <h2>🛒 Müşteri Siparişleri Yönetimi</h2>

  <c:choose>
    <c:when test="${empty allOrders}">
      <p style="text-align: center; color: #666; padding: 30px; font-weight: bold;">Sistemde henüz hiç sipariş bulunmuyor.</p>
    </c:when>
    <c:otherwise>
      <table>
        <thead>
        <tr>
          <th>Sipariş No</th>
          <th>Tarih</th>
          <th>Toplam Tutar</th>
          <th>Mevcut Durum</th>
          <th>Durumu Güncelle</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="order" items="${allOrders}">
          <tr>
            <td><strong>#${order.id}</strong></td>
            <td><fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm" timeZone="Europe/Istanbul"/></td>
            <td><fmt:formatNumber value="${order.totalAmount} " type="number" currencySymbol="TL"/></td>
            <td>
                <span style="font-weight: bold; color: ${order.status == 'Beklemede' ? '#fd7e14' : (order.status == 'İptal Edildi' ? '#dc3545' : '#28a745')};">
                    ${order.status}
                </span>
            </td>
            <td>
              <c:choose>
                <c:when test="${order.status == 'İptal Edildi'}">
                  <span style="color: #6c757d; font-size: 14px; font-weight: bold; padding: 8px;">🚫 İşleme Kapatıldı</span>
                </c:when>
                <c:otherwise>
                  <form action="${pageContext.request.contextPath}/admin-orders" method="post" style="margin: 0; display: flex; align-items: center;">
                    <input type="hidden" name="orderId" value="${order.id}">
                    <select name="status" tabindex="0">
                      <option value="Beklemede" ${order.status == 'Beklemede' ? 'selected' : ''}>Beklemede</option>
                      <option value="Hazırlanıyor" ${order.status == 'Hazırlanıyor' ? 'selected' : ''}>Hazırlanıyor</option>
                      <option value="Kargoya Verildi" ${order.status == 'Kargoya Verildi' ? 'selected' : ''}>Kargoya Verildi</option>
                      <option value="Tamamlandı" ${order.status == 'Tamamlandı' ? 'selected' : ''}>Tamamlandı</option>
                      <option value="İptal Edildi" ${order.status == 'İptal Edildi' ? 'selected' : ''}>İptal Edildi</option>
                    </select>
                    <button type="submit" class="btn-update" tabindex="0">Güncelle</button>
                  </form>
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