<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.glowbeauty.model.User" %>
<%
    // Güvenlik Duvarı Düzeltildi: "user" session'ı kontrol ediliyor
    User admin = (User) session.getAttribute("user");
    if(admin == null || !"ADMIN".equals(admin.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp?error=unauthorized");
        return;
    }
%>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Admin Panel - GlowBeauty</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f7f6; margin: 0; display: flex; }
        .sidebar { width: 250px; background-color: #343a40; color: white; min-height: 100vh; padding-top: 30px; }
        .sidebar h2 { text-align: center; margin-bottom: 30px; font-size: 22px; }
        .sidebar a { display: block; color: #ddd; padding: 15px 25px; text-decoration: none; font-size: 16px; transition: 0.3s; }
        .sidebar a:hover, .sidebar a:focus { background-color: #495057; color: white; outline: 2px solid #17a2b8; outline-offset: -2px; }
        .main-content { flex: 1; padding: 40px; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 40px; }
        .header h1 { color: #333; margin: 0; }
        .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; }
        .stat-card { background: white; padding: 25px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); text-align: center; }
        .stat-card h3 { margin: 0 0 10px 0; color: #666; font-size: 16px; }
        .stat-card .number { font-size: 32px; font-weight: bold; color: #007bff; }
    </style>
</head>
<body>

<div class="sidebar">
    <h2>GlowBeauty Admin</h2>
    <%-- Menü linkleri servlet adreslerine göre düzenlendi --%>
    <a href="${pageContext.request.contextPath}/admin/dashboard">📊 Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin-categories">📑 Kategoriler</a>
    <a href="${pageContext.request.contextPath}/admin-products">📦 Ürünleri Yönet</a>
    <a href="${pageContext.request.contextPath}/admin-orders">🛒 Siparişler</a>
    <a href="${pageContext.request.contextPath}/admin-users">👥 Kullanıcılar</a>
    <a href="${pageContext.request.contextPath}/home" style="margin-top: 50px; color: #17a2b8;">⬅ Vitrine Dön</a>
</div>

<div class="main-content">
    <div class="header">
        <h1>Kontrol Merkezi</h1>
        <div style="background: white; padding: 10px 20px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
            👤 ${sessionScope.user.fullName} <%-- Adminin ismini dinamik yazdırıyoruz --%>
        </div>
    </div>

    <%-- Kılavuz Madde 6.2: Tüm 5 istatistik kartı eklendi --%>
    <div class="stats-grid">
        <div class="stat-card">
            <h3>Toplam Ürün</h3>
            <div class="number" style="color: #17a2b8;">${stats.totalProducts}</div>
        </div>
        <div class="stat-card">
            <h3>Toplam Kategori</h3>
            <div class="number" style="color: #28a745;">${stats.totalCategories}</div>
        </div>
        <div class="stat-card">
            <h3>Kayıtlı Müşteri</h3>
            <div class="number" style="color: #6f42c1;">${stats.totalUsers}</div>
        </div>
        <div class="stat-card">
            <h3>Toplam Sipariş</h3>
            <div class="number" style="color: #fd7e14;">${stats.totalOrders}</div>
        </div>
        <div class="stat-card">
            <h3>Bekleyen Sipariş</h3>
            <div class="number" style="color: #dc3545;">${stats.pendingOrders}</div>
        </div>
    </div>
</div>

</body>
</html>