<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>GlowBeauty - Ana Sayfa</title>
  <style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; padding: 0; background-color: #f6f1eb; }
    .navbar { background-color: #6d5c54; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
    .navbar-brand { font-size: 24px; font-weight: bold; text-decoration: none; color: white; transition: 0.2s; }
    .navbar-brand:focus { outline: 2px dashed #17a2b8; outline-offset: 4px; }
    .nav-links a { color: white; text-decoration: none; margin-left: 20px; font-size: 16px; transition: color 0.3s; }
    .nav-links a:hover, .nav-links a:focus { color: #17a2b8; outline: 2px dashed #17a2b8; outline-offset: 4px; }
    .hero { background: linear-gradient(to right, #f6f1eb, #efe4d8);
      border-radius: 0 0 30px 30px;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      min-height: 220px;}
    .hero h1 { letter-spacing: 2px;
      font-weight: 700;
      color: #6d5c54;
      font-size: 56px;
      margin-bottom: 10px;
    }
    .hero p { font-size: 18px; color: #666; }

    /* Kategori Filtre Barı */
    .category-bar { text-align: center; margin: 30px 0; border-bottom: 1px solid #eee; padding-bottom: 20px; }
    .category-link { display: inline-block; margin: 0 15px; text-decoration: none; transition: 0.2s; padding: 5px 10px; border-radius: 4px; }
    .category-link:focus { outline: 2px solid #b08968; outline-offset: 2px; background-color: #e9ecef; }

    .product-container { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 30px; padding: 50px; max-width: 1200px; margin: 0 auto; }
    .product-card { border: 1px solid #ede0d4;
      background: #fff; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); padding: 20px; text-align: center; transition: transform 0.3s; }
    .product-card:hover { transform: translateY(-8px);
      box-shadow: 0 10px 25px rgba(0,0,0,0.08); }
    .product-card img { width: 100%; border-radius: 8px; margin-bottom: 15px; height: 200px; object-fit: cover; }
    .product-card h3 { color: #333; margin: 10px 0; font-size: 18px; }
    .desc { color: #666; font-size: 14px; height: 40px; overflow: hidden; margin-bottom: 15px; }
    .price { font-size: 22px; font-weight: bold; color: #b08968; margin-bottom: 15px; }
    .btn { letter-spacing: 0.5px;
      display: inline-block; width: 100%; padding: 12px 0; background-color: #b08968; color: white; text-decoration: none; border-radius: 5px; font-weight: bold; transition: background-color 0.3s; box-sizing: border-box; }
    .btn:hover, .btn:focus { background-color: #8d6e63; outline: 3px solid #8d6e63; outline-offset: 2px; }
  </style>
</head>
<body>

<nav class="navbar">
  <%-- Navbar linkleri Servlet'lere yönlendirildi --%>
  <a href="${pageContext.request.contextPath}/home" class="navbar-brand">GlowBeauty</a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/home">Ana Sayfa</a>
    <a href="cart.jsp">Sepetim</a>

    <c:choose>
      <c:when test="${not empty sessionScope.user}">
        <a href="my-orders">Siparişlerim</a>
        <a href="LogoutServlet">Çıkış Yap</a>
      </c:when>
      <c:otherwise>
        <a href="login.jsp">Giriş Yap</a>
        <a href="register.jsp">Kayıt Ol</a>
      </c:otherwise>
    </c:choose>
  </div>
</nav>

<div class="hero">
  <h1>GlowBeauty</h1>
  <p>Doğal güzelliğinizi ortaya çıkaran premium kozmetik ürünleri.</p>
</div>

<%-- Kategori Filtreleme Alanı --%>
<div class="category-bar">
  <a href="home" class="category-link" style="font-weight: ${empty param.category ? 'bold' : 'normal'}; color: ${empty param.category ? '#b08968' : '#555'};">
    Tüm Ürünler
  </a>

  <c:forEach var="c" items="${categories}">
    <a href="home?category=${c.id}" class="category-link" style="font-weight: ${param.category == c.id ? 'bold' : 'normal'}; color: ${param.category == c.id ? '#007bff' : '#555'};">
        ${c.name}
    </a>
  </c:forEach>
</div>

<%-- Ürün Listeleme Alanı --%>
<div class="product-container">
  <c:choose>
    <c:when test="${empty products}">
      <div style="grid-column: 1 / -1; text-align: center; padding: 50px; color: #666; font-size: 18px;">
        Bu kategoride henüz ürün bulunmuyor.
      </div>
    </c:when>
    <c:otherwise>
      <c:forEach var="p" items="${products}">
        <div class="product-card">
          <img src="${p.imageUrl}" alt="${p.name}" onerror="this.onerror=null; this.src='https://placehold.co/400x300/f8f9fa/a3a3a3?text=Gorsel+Yuklenemedi';">
          <h3>${p.name}</h3>
          <p class="desc">${p.description}</p>
            <%-- Fiyat JSTL formatı ile düzeltildi --%>
          <div class="price"><fmt:formatNumber value="${p.price}" type="number"/> TL</div>
          <a href="product-detail?id=${p.id}" class="btn">Detayları İncele</a>
        </div>
      </c:forEach>
    </c:otherwise>
  </c:choose>
</div>

</body>
</html>