<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Ürün Düzenle - GlowBeauty</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f8f9fa; padding: 40px; display: flex; justify-content: center; }
        .form-card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); width: 100%; max-width: 500px; }
        input, select, textarea { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ddd; border-radius: 6px; }
        .btn { background: #007bff; color: white; border: none; padding: 12px; width: 100%; border-radius: 6px; cursor: pointer; font-weight: bold; }
        .btn:hover, .btn:focus { background: #0056b3; outline: 2px solid #0056b3; outline-offset: 4px; }
    </style>
</head>
<body>
<div class="form-card">
    <h2>✏️ Ürün Düzenle</h2>
    <form action="${pageContext.request.contextPath}/admin/editProduct" method="post">
        <input type="hidden" name="id" value="${product.id}">

        <label>Ürün Adı</label>
        <input type="text" name="name" value="${product.name}" required>

        <label>Kategori</label>
        <select name="categoryId">
            <c:forEach var="c" items="${categories}">
                <option value="${c.id}" ${c.id == product.categoryId ? 'selected' : ''}>${c.name}</option>
            </c:forEach>
        </select>

        <label>Fiyat</label>
        <input type="number" step="0.01" name="price" value="${product.price}" required>

        <label>Stok</label>
        <input type="number" name="stock" value="${product.stock}" required>

        <label>Görsel URL</label>
        <input type="text" name="imageUrl" value="${product.imageUrl}">

        <label>Açıklama</label>
        <textarea name="description">${product.description}</textarea>

        <button type="submit" class="btn">Değişiklikleri Kaydet</button>
    </form>
</div>
</body>
</html>