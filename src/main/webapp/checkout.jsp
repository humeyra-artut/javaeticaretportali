<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Siparişi Onayla - GlowBeauty </title>
  <style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f8f9fa; margin: 0; }
    .navbar { background-color: #343a40; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
    .navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 16px; }
    .container { max-width: 700px; margin: 50px auto; background: white; padding: 40px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
    h2 { border-bottom: 2px solid #eee; padding-bottom: 15px; margin-top: 0; color: #333; }

    /* Özet Tablosu */
    .summary-table { width: 100%; border-collapse: collapse; margin-bottom: 30px; }
    .summary-table th, .summary-table td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; }
    .summary-table th { background-color: #f1f3f5; color: #495057; }
    .grand-total { text-align: right; font-size: 20px; font-weight: bold; color: #007bff; padding-top: 15px; }

    /* Form Alanları */
    .form-group { margin-bottom: 20px; }
    .form-group label { display: block; font-weight: bold; margin-bottom: 8px; color: #495057; }
    textarea { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; height: 100px; font-family: inherit; resize: none; }
    textarea:focus { border-color: #007bff; outline: none; }

    .btn-confirm { width: 100%; padding: 15px; background-color: #28a745; color: white; border: none; border-radius: 6px; font-size: 18px; font-weight: bold; cursor: pointer; transition: background 0.3s; }
    .btn-confirm:hover { background-color: #218838; }
  </style>
</head>
<body>

<nav class="navbar">
  <a href="home" style="font-size: 24px; font-weight: bold; color: white;">GlowBeauty </a>
  <div>
    <a href="home">Ana Sayfa</a>
    <a href="cart.jsp">Sepetime Dön</a>
  </div>
</nav>

<div class="container">
  <h2>📋 Sipariş Onayı ve Teslimat</h2>

  <table class="summary-table">
    <thead>
    <tr>
      <th>Ürün Adı</th>
      <th>Adet</th>
      <th>Toplam</th>
    </tr>
    </thead>
    <tbody>
    <c:set var="checkoutTotal" value="0" />
    <c:forEach var="item" items="${sessionScope.cart}">
      <c:set var="itemTotal" value="${item.product.price * item.quantity}" />
      <c:set var="checkoutTotal" value="${checkoutTotal + itemTotal}" />
      <tr>
        <td>${item.product.name}</td>
        <td>${item.quantity} Adet</td>
        <td><fmt:formatNumber value="${itemTotal}" type="number" currencySymbol="TL"/></td>
      </tr>
    </c:forEach>
    <tr>
      <td colspan="3" class="grand-total">
        Ödenecek Tutar: <fmt:formatNumber value="${checkoutTotal}" type="number" currencySymbol="TL"/>
      </td>
    </tr>
    </tbody>
  </table>

  <form action="checkout" method="post">
    <div class="form-group">
      <label for="address">Teslimat ve Fatura Adresi</label>
      <textarea id="address" name="address" placeholder="Lütfen siparişinizin teslim edilmesini istediğiniz açık adresi giriniz..." required></textarea>
    </div>

    <button type="submit" class="btn-confirm">🛒 Siparişi Onayla ve Bitir</button>
  </form>
</div>

</body>
</html>