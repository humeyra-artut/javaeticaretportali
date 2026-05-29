<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <title>Yönetici Girişi - GlowBeauty</title>
  <style>
    body { font-family: 'Segoe UI', Tahoma, sans-serif; background-color: #212529; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
    .login-box { background: white; padding: 40px; border-radius: 8px; box-shadow: 0 10px 25px rgba(0,0,0,0.5); width: 100%; max-width: 400px; text-align: center; }
    h2 { color: #333; margin-top: 0; margin-bottom: 30px; }
    input { width: 100%; padding: 12px; margin-bottom: 20px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
    .btn { width: 100%; padding: 12px; background-color: #dc3545; color: white; border: none; border-radius: 4px; font-size: 16px; font-weight: bold; cursor: pointer; }
    .btn:hover { background-color: #c82333; }
    .error { color: red; margin-bottom: 15px; font-weight: bold; }
  </style>
</head>
<body>
<div class="login-box">
  <h2>🔒 Yönetici Paneli</h2>

  <%-- DÜZELTME: LoginServlet'ten gelen 'invalid' hata parametresini de yakalıyoruz --%>
  <% if ("true".equals(request.getParameter("error")) || "invalid".equals(request.getParameter("error"))) { %>
  <div class="error">Geçersiz yetki, e-posta veya şifre!</div>
  <% } %>

  <%-- DÜZELTME: Formu bizim akıllı ve birleşik merkezimize (LoginServlet) yönlendiriyoruz --%>
  <form action="${pageContext.request.contextPath}/login" method="post">
    <input type="email" name="email" placeholder="Yönetici E-posta" required>
    <input type="password" name="password" placeholder="Şifre" required>
    <button type="submit" class="btn">Sisteme Giriş Yap</button>
  </form>
  <div style="margin-top: 20px;">
    <a href="${pageContext.request.contextPath}/home" style="color: #666; text-decoration: none;">Vitrine Dön</a>
  </div>
</div>
</body>
</html>