<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Giriş Yap - GlowBeauty</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #f8f9fa; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .login-container { background: white; padding: 40px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); width: 100%; max-width: 400px; }
        h2 { text-align: center; color: #333; margin-bottom: 30px; }
        .form-group { margin-bottom: 20px; }
        input { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; }
        .btn { width: 100%; padding: 12px; background-color: #007bff; color: white; border: none; border-radius: 6px; font-size: 16px; cursor: pointer; }
        .admin-link { display: block; text-align: center; margin-top: 20px; color: #666; text-decoration: none; font-size: 14px; }
        .admin-link:hover { color: #dc3545; font-weight: bold; }
    </style>
</head>
<body>
<div class="login-container">
    <h2>Müşteri Girişi</h2>
    <%-- Eğer adresten 'error=unauthorized' parametresi gelirse bu mesajı göster --%>
    <% if ("unauthorized".equals(request.getParameter("error"))) { %>
    <div style="background-color: #fff3cd; color: #856404; border: 1px solid #ffeeba; padding: 12px; border-radius: 6px; margin-bottom: 20px; text-align: center; font-weight: bold;">
        ⚠️ Sipariş oluşturabilmek için lütfen önce üye girişi yapın!
    </div>
    <% } %>
    <%-- Admin sayfasına yetkisiz girilmeye çalışılırsa bu uyarıyı göster --%>
    <% if ("admin_only".equals(request.getParameter("error"))) { %>
    <div style="background-color: #fff3cd; color: #856404; border: 1px solid #ffeeba; padding: 12px; border-radius: 6px; margin-bottom: 20px; text-align: center; font-weight: bold;">
        🛡️ Yönetici paneline erişmek için lütfen yetkili bir hesapla giriş yapın!
    </div>
    <% } %>
    <%-- Hatalı giriş uyarısı --%>
    <% if ("invalid".equals(request.getParameter("error"))) { %>
    <div style="background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; padding: 12px; border-radius: 6px; margin-bottom: 20px; text-align: center; font-weight: bold;">
        ❌ E-posta adresiniz veya şifreniz hatalı. Lütfen tekrar deneyin.
    </div>
    <% } %>
    <form action="login" method="post">
        <div class="form-group">
            <input type="email" name="email" placeholder="E-posta" required>
        </div>
        <div class="form-group">
            <input type="password" name="password" placeholder="Şifre" required>
        </div>
        <button type="submit" class="btn">Giriş Yap</button>
    </form>

    <hr style="margin: 25px 0; border: 0; border-top: 1px solid #eee;">

    <a href="admin-login.jsp" class="admin-link">🛡️ Yönetici misiniz? Buradan giriş yapın</a>

    <div style="text-align: center; margin-top: 15px;">
        <a href="register.jsp" style="color: #007bff; text-decoration: none; font-size: 14px;">Hesabınız yok mu? Kayıt Olun</a>
    </div>
</div>
</body>
</html>