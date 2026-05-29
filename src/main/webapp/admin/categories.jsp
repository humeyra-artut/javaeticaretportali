<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Kategori Yönetimi - GlowBeauty</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; background: #f8f9fa; padding: 40px; }
    .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
    h2 { color: #333; border-bottom: 2px solid #eee; padding-bottom: 15px; }
    .add-section { margin-bottom: 30px; display: flex; gap: 10px; }
    input[type="text"] { flex: 1; padding: 12px; border: 1px solid #ddd; border-radius: 6px; transition: border 0.3s; }
    input:focus { border-color: #007bff; outline: 2px solid #007bff; outline-offset: 2px; }
    .btn-add { background: #28a745; color: white; border: none; padding: 12px 25px; border-radius: 6px; cursor: pointer; font-weight: bold; transition: 0.2s; }
    .btn-add:hover, .btn-add:focus { background: #218838; outline: 2px solid #218838; outline-offset: 2px;}
    .btn-update { background: #ffc107; border: none; padding: 10px 15px; border-radius: 4px; cursor: pointer; font-size: 13px; font-weight: bold; }
    .btn-del { color: #dc3545; text-decoration: none; font-weight: bold; font-size: 13px; padding: 10px; }
    table { width: 100%; border-collapse: collapse; }
    td { padding: 15px; border-bottom: 1px solid #f1f1f1; }
    .nav-back { display: inline-block; margin-top: 20px; color: #007bff; text-decoration: none; font-weight: bold; }
  </style>
</head>
<body>
<div class="container">
  <h2>📑 Kategori Yönetimi</h2>

  <%-- DÜZELTME 1: Ekleme formu yeni Servlet adresimize (admin-categories) gidiyor --%>
  <form class="add-section" action="${pageContext.request.contextPath}/admin-categories" method="post">
    <input type="text" name="name" placeholder="Yeni Kategori Adı" required>
    <button type="submit" class="btn-add">Ekle</button>
  </form>

  <table>
    <%-- DÜZELTME 2: Servlet'te veriyi "categories" ismiyle yollamıştık, burada da o isimle karşılıyoruz --%>
    <c:forEach var="c" items="${categories}">
      <tr>
        <td>
            <%-- DÜZELTME 3: Güncelleme formu da aynı Servlet'e gidiyor --%>
          <form action="${pageContext.request.contextPath}/admin-categories" method="post" style="display: flex; gap: 10px; align-items: center; margin: 0;">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="${c.id}">
            <input type="text" name="name" value="${c.name}" required>
            <button type="submit" class="btn-update">Güncelle</button>
          </form>
        </td>
        <td style="text-align: right;">
            <%-- DÜZELTME 4: Silme linki Servlet ile eşleştirildi --%>
          <a href="${pageContext.request.contextPath}/admin-categories?action=delete&id=${c.id}" class="btn-del" onclick="return confirm('Bu kategoriyi silmek istediğinize emin misiniz?')">Sil</a>
        </td>
      </tr>
    </c:forEach>
  </table>

  <%-- DÜZELTME 5: Gösterge paneline dönüş adresi düzeltildi --%>
  <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-back">⬅ Kontrol Merkezine Dön</a>
</div>
</body>
</html>