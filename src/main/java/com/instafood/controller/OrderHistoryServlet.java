package com.instafood.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.instafood.daoimpl.OrderTableDAOImpl;
import com.instafood.daoimpl.OrderItemDAOImpl;
import com.instafood.daoimpl.MenuDAOImpl;
import com.instafood.daoimpl.RestaurantDAOImpl;
import com.instafood.model.OrderTable;
import com.instafood.model.OrderItem;
import com.instafood.model.Menu;
import com.instafood.model.Restaurant;
import com.instafood.model.User;

@WebServlet("/orders")
public class OrderHistoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

        // Check if user is logged in
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            res.sendRedirect("login.html");
            return;
        }

        // Fetch user's orders
        OrderTableDAOImpl orderDAO = new OrderTableDAOImpl();
        List<OrderTable> userOrders = orderDAO.getOrdersByUserId(user.getUserId());

        // Fetch order items for each order
        OrderItemDAOImpl orderItemDAO = new OrderItemDAOImpl();
        MenuDAOImpl menuDAO = new MenuDAOImpl();
        RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();

        // We'll pass all the DAOs as request attributes so the JSP can look up details
        req.setAttribute("userOrders", userOrders);
        req.setAttribute("orderItemDAO", orderItemDAO);
        req.setAttribute("menuDAO", menuDAO);
        req.setAttribute("restaurantDAO", restaurantDAO);

        // Forward to orderhistory.jsp
        RequestDispatcher rd = req.getRequestDispatcher("orderhistory.jsp");
        rd.forward(req, res);
    }
}
