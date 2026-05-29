<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Ürün Yönetimi - GlowBeauty</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; background: #f8f9fa; padding: 40px; margin: 0; }
    .container { max-width: 1000px; margin: 0 auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
    h2 { color: #333; border-bottom: 2px solid #eee; padding-bottom: 15px; margin-top: 0; }

    /* Form Stilleri */
    .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 40px; background: #f1f3f5; padding: 20px; border-radius: 8px; }
    .form-group.full-width { grid-column: span 2; }
    input[type="text"], input[type="number"], select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; }
    input:focus, select:focus { border-color: #007bff; outline: 2px solid #007bff; outline-offset: 2px; }
    .btn-add { background: #17a2b8; color: white; border: none; padding: 12px 25px; border-radius: 6px; cursor: pointer; font-weight: bold; width: 100%; transition: 0.2s; }
    .btn-add:hover { background: #138496; }

    /* Tablo Stilleri */
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th { background: #17a2b8; color: white; padding: 12px; text-align: left; }
    td { padding: 15px 12px; border-bottom: 1px solid #f1f1f1; vertical-align: middle; }
    .nav-back { display: inline-block; margin-top: 20px; color: #007bff; text-decoration: none; font-weight: bold; }
  </style>
</head>
<body>
<div class="container">
  <h2>📦 Ürün Yönetimi</h2>

  <%-- Form Hatalarını Yakalama (Kılavuz Madde 6.4) --%>
  <c:if test="${param.error == 'validation'}">
    <div style="background: #f8d7da; color: #721c24; padding: 12px; border-radius: 6px; margin-bottom: 20px; font-weight: bold;">
      ❌ Lütfen zorunlu alanları (Ad, Kategori, Fiyat, Stok) eksiksiz ve geçerli değerlerle doldurun!
    </div>
  </c:if>

  <%-- ÜRÜN EKLEME FORMU --%>
  <form class="form-grid" action="${pageContext.request.contextPath}/admin-products" method="post">
    <div class="form-group">
      <input type="text" name="name" placeholder="Ürün Adı" required>
    </div>
    <div class="form-group">
      <select name="categoryId" required>
        <option value="">-- Kategori Seçin --</option>
        <%-- Kategori listesini döngüyle form içine alıyoruz --%>
        <c:forEach var="cat" items="${categories}">
          <option value="${cat.id}">${cat.name}</option>
        </c:forEach>
      </select>
    </div>
    <div class="form-group full-width">
      <input type="text" name="description" placeholder="Ürün Kısa Açıklaması">
    </div>
    <div class="form-group">
      <input type="text" name="price" placeholder="Fiyat (Örn: 150,50)" required>
    </div>
    <div class="form-group">
      <input type="number" name="stock" placeholder="Stok Adedi" required min="0">
    </div>
    <div class="form-group full-width">
      <input type="text" name="imageUrl" placeholder="Görsel Linki (Opsiyonel)">
    </div>
    <div class="form-group full-width">
      <button type="submit" class="btn-add">Sisteme Ürün Ekle</button>
    </div>
  </form>

  <%-- ÜRÜN LİSTELEME TABLOSU --%>
  <table>
    <thead>
    <tr>
      <th>Görsel</th>
      <th>Ürün Adı</th>
      <th>Fiyat</th>
      <th>Stok</th>
      <th>Durum</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="p" items="${products}">
      <tr>
        <td>
          <img src="${p.imageUrl}" width="50" height="50" style="object-fit: cover; border-radius: 6px;" onerror="this.src='https://placehold.co/50x50/f8f9fa/a3a3a3?text=Yok';">
        </td>
        <td><strong>${p.name}</strong></td>
        <td><fmt:formatNumber value="${p.price}" type="number" currencySymbol="TL"/></td>
        <td>
          <c:choose>
            <c:when test="${p.stock == 0}">
              <span style="color: #dc3545; font-weight: bold;">Tükendi</span>
            </c:when>
            <c:otherwise>
              ${p.stock} Adet
            </c:otherwise>
          </c:choose>
        </td>
        <td>
          <c:choose>
            <c:when test="${p.active}"><span style="color: #28a745; font-weight: bold;">Aktif</span></c:when>
            <c:otherwise><span style="color: #6c757d; font-weight: bold;">Pasif</span></c:otherwise>
          </c:choose>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>

  <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-back">⬅ Kontrol Merkezine Dön</a>
</div>
</body>
</html>