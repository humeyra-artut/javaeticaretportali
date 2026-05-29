package com.glowbeauty.controller;

import com.glowbeauty.dao.OrderDAO;
import com.glowbeauty.model.CartItem;
import com.glowbeauty.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    //  Siparişi Onaylama Sayfasına (checkout.jsp) Geçiş Kontrolü
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        // Giriş yapılmadan sipariş adımlarına geçilmesini engelle
        if (session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp?error=unauthorized");
            return;
        }
        // Sepet kontrolü: Sepet boşsa onay sayfasına gitmeye gerek yok, sepete geri gönder
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }
        // Kullanıcı giriş yapmış ve sepet doluysa onay sayfasına güvenle geçebilir
        request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }
    //  "Siparişi Onayla" Butonuna Basıldığında Veritabanına Kaydetme
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        // Post isteği geldiğinde de güvenlik duvarını koruyoruz
        if (user == null) {
            response.sendRedirect("login.jsp?error=unauthorized");
            return;
        }
        // Sepet boşsa işlem yapmayı engelle
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }
        double totalAmount = 0;
        for (CartItem item : cart) {
            totalAmount += item.getProduct().getPrice() * item.getQuantity();
        }
        //  Sipariş bilgisini ve ürünlerini veritabanına kaydetme (Stok azaltımı DAO içindedir)
        OrderDAO orderDAO = new OrderDAO();
        boolean isSuccess = orderDAO.placeOrder(user.getId(), totalAmount, cart);
        if (isSuccess) {
            // Sipariş başarılıysa sepeti session'dan tamamen temizle
            session.removeAttribute("cart");
            // Başarılı sayfasına yönlendir (Kullanıcıya sipariş alındı mesajı göstermek için)
            response.sendRedirect("order-success.jsp");
        } else {
            // Veritabanı aşamasında bir hata oluştuysa sepete hata parametresiyle geri at
            response.sendRedirect("cart.jsp?error=true");
        }
    }
}