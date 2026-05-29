<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>${product.name} - GlowBeauty</title>
  <style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; padding: 0; background-color: #f6f1eb; }
    .navbar { background-color: #6d5c54; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
    .navbar-brand { font-size: 24px; font-weight: bold; text-decoration: none; color: white; }
    .nav-links a { color: white; text-decoration: none; margin-left: 20px; font-size: 16px; }

    .detail-container { max-width: 1000px; margin: 50px auto; background: white; padding: 40px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); display: flex; gap: 40px; }
    .product-image { flex: 1; max-width: 450px; }
    .product-image img { width: 100%; border-radius: 8px; object-fit: cover; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }

    .product-info { flex: 1; display: flex; flex-direction: column; justify-content: center; }
    .category-badge { display: inline-block; background: #e9ecef; color: #495057; padding: 5px 12px; border-radius: 20px; font-size: 14px; font-weight: bold; width: fit-content; margin-bottom: 15px; }
    .product-title { font-size: 32px; color: #333; margin: 0 0 15px 0; }
    .product-desc { color: #666; font-size: 16px; line-height: 1.6; margin-bottom: 25px; }

    .meta-row { display: flex; justify-content: space-between; align-items: center; border-top: 1px solid #eee; border-bottom: 1px solid #eee; padding: 15px 0; margin-bottom: 25px; }
    .product-price { font-size: 28px; font-weight: bold; color: #b08968; }
    .stock-status { font-size: 15px; font-weight: bold; }
    .stock-in { color: #28a745; }
    .stock-out { color: #dc3545; }

    .btn-cart { display: block; text-align: center; background-color: #b08968; color: white; padding: 15px; text-decoration: none; border-radius: 6px; font-size: 18px; font-weight: bold; transition: background 0.3s; cursor: pointer; border: none; width: 100%; }
    .btn-cart:hover, .btn-cart:focus { background-color: #8d6e63; outline: 3px solid #8d6e63; outline-offset: 2px; }
    .btn-disabled { background-color: #6c757d; cursor: not-allowed; }
    .btn-disabled:hover { background-color: #6c757d; outline: none; }

    .back-link { display: inline-block; margin-top: 20px; color: #6c757d; text-decoration: none; font-weight: bold; }
    .back-link:hover { color: #333; }
  </style>
</head>
<body>

<nav class="navbar">
  <a href="home" class="navbar-brand">GlowBeauty</a>
  <div class="nav-links">
    <a href="home">Ana Sayfa</a>
    <a href="cart.jsp">Sepetim</a>
  </div>
</nav>

<div class="detail-container">
  <div class="product-image">
    <img src="${product.imageUrl}" alt="${product.name}" onerror="this.onerror=null; this.src='https://placehold.co/450x450/f8f9fa/a3a3a3?text=Gorsel+Yuklenemedi';">
  </div>

  <div class="product-info">
    <span class="category-badge">🏷️ ${category.name}</span>

    <h1 class="product-title">${product.name}</h1>

    <p class="product-desc">${product.description}</p>

    <div class="meta-row">
      <div class="product-price">
        <fmt:formatNumber value="${product.price}" type="number"/> TL
      </div>

      <div class="stock-status">
        <c:choose>
          <c:when test="${product.stock > 0}">
            <span class="stock-in">🟢 Stokta Var (${product.stock} Adet)</span>
          </c:when>
          <c:otherwise>
            <span class="stock-out">🔴 Stokta Yok</span>
          </c:otherwise>
        </c:choose>
      </div>
    </div>

    <c:choose>
      <c:when test="${product.stock > 0}">
        <form action="addToCart" method="post">
          <input type="hidden" name="productId" value="${product.id}">
          <button type="submit" class="btn-cart">🛒 Sepete Ekle</button>
        </form>
      </c:when>
      <c:otherwise>
        <button class="btn-cart btn-disabled" disabled>❌ Stok Tükendi</button>
      </c:otherwise>
    </c:choose>

    <div style="text-align: left;">
      <a href="home" class="back-link">⬅ Alışverişe Devam Et</a>
    </div>
  </div>
</div>

</body>
</html>