<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Sepetim - GlowBeauty</title>
  <style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f6f1eb; margin: 0; }
    .navbar { background-color: #6d5c54; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
    .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 16px; }
    .container { max-width: 900px; margin: 50px auto; background: white; padding: 40px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
    table { width: 100%; border-collapse: collapse; }
    th, td { padding: 15px; text-align: left; border-bottom: 1px solid #ddd; }
    .total { text-align: right; font-size: 24px; font-weight: bold; color: #b08968; margin-top: 30px; }
    .btn { padding: 12px 25px; background-color: #b08968; color: white; text-decoration: none; border-radius: 5px; display: inline-block; border: none; cursor: pointer; font-weight: bold; font-size: 16px;transition: 0.3s;}
    .btn:hover {
      background-color: #8d6e63;
    }

  </style>
</head>
<body>
<nav class="navbar">
  <a href="home" style="font-size: 24px; font-weight: bold;">GlowBeauty</a>
  <div>
    <a href="home">Ana Sayfa</a>
    <c:if test="${not empty sessionScope.user}">
      <a href="LogoutServlet">Çıkış Yap</a>
    </c:if>
  </div>
</nav>
<div class="container">
  <h2>Alışveriş Sepetim</h2>
  <c:choose>
    <c:when test="${empty sessionScope.cart}">
      <div style="text-align: center; padding: 40px; color: #666;">Sepetiniz boş.</div>
    </c:when>
    <c:otherwise>
      <table>
        <thead>
        <tr>
          <th>Ürün</th>
          <th>Fiyat</th>
          <th>Adet</th>
          <th>Toplam</th>
          <th>İşlem</th>
        </tr>
        </thead>
        <tbody>
        <c:set var="grandTotal" value="0" />
        <c:forEach var="item" items="${sessionScope.cart}">
          <c:set var="subTotal" value="${item.product.price * item.quantity}" />
          <c:set var="grandTotal" value="${grandTotal + subTotal}" />
          <tr>
            <td>${item.product.name}</td>
            <td><fmt:formatNumber value="${item.product.price}" type="number" currencySymbol="TL"/></td>
            <td>
              <a href="decrease-cart?id=${item.product.id}"
                 style="padding:6px 10px;background:#d8c3b5;
       color:black;text-decoration:none;border-radius:5px;">-</a>

              <span style="margin:0 10px;">${item.quantity}</span>

              <a href="increase-cart?id=${item.product.id}"
                 style="padding:6px 10px;background:#b08968;
       color:white;text-decoration:none;border-radius:5px;">+</a>
            </td>
            <td><fmt:formatNumber value="${subTotal}" type="number" currencySymbol="TL"/>TL
            </td>
            <td>
              <a href="remove-from-cart?id=${item.product.id}"
                 style="background:#c97c5d;color:white;padding:8px 12px;
       border-radius:6px;text-decoration:none;">
                Sil
              </a>
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>

      <div class="total">Genel Toplam: <fmt:formatNumber value="${grandTotal}" type="number" currencySymbol="TL"/>TL
      </div>

      <div style="text-align: right; margin-top: 20px;">
        <a href="checkout" class="btn">Siparişi Tamamla</a>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>