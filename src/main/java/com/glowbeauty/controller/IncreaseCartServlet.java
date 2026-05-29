package com.glowbeauty.controller;
import com.glowbeauty.model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
@WebServlet("/increase-cart")
public class IncreaseCartServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int productId = Integer.parseInt(request.getParameter("id"));

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart != null) {
            for (CartItem item : cart) {
                if (item.getProduct().getId() == productId) {
                    if(item.getQuantity() < item.getProduct().getStock()) {
                        item.setQuantity(item.getQuantity() + 1);
                    }
                    break;
                }
            }
        }
        response.sendRedirect("cart.jsp");
    }
}