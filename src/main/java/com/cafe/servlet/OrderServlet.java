package com.cafe.servlet;

import com.cafe.dao.MenuDAO;
import com.cafe.dao.OrderDAO;
import com.cafe.model.MenuItem;
import com.cafe.model.Order;
import com.cafe.model.OrderItem;
import com.cafe.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();
    private final MenuDAO menuDAO = new MenuDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");
        User user = (User) session.getAttribute("user");

        try {
            if ("history".equals(action)) {
                List<Order> orders = orderDAO.getOrdersByUser(user.getId());
                req.setAttribute("orders", orders);
                req.getRequestDispatcher("/user/order-history.jsp").forward(req, resp);

            } else if ("detail".equals(action)) {
                int orderId = Integer.parseInt(req.getParameter("id"));
                Order order = orderDAO.getOrderById(orderId);
                req.setAttribute("order", order);
                req.getRequestDispatcher("/user/order-detail.jsp").forward(req, resp);

            } else if ("cancel".equals(action)) {
                int orderId = Integer.parseInt(req.getParameter("id"));
                orderDAO.cancelOrder(orderId, user.getId());
                resp.sendRedirect(req.getContextPath() + "/order?action=history");

            } else if ("menu".equals(action)) {
                List<MenuItem> items = menuDAO.getAvailableItems();
                req.setAttribute("menuItems", items);
                req.getRequestDispatcher("/user/order.jsp").forward(req, resp);

            } else if ("all".equals(action) && "ADMIN".equals(user.getRole())) {
                List<Order> orders = orderDAO.getAllOrders();
                req.setAttribute("orders", orders);
                req.getRequestDispatcher("/admin/orders.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");

        try {
            if ("place".equals(action)) {
                placeOrder(req, resp, user);
            } else if ("updateStatus".equals(action) && "ADMIN".equals(user.getRole())) {
                int orderId = Integer.parseInt(req.getParameter("orderId"));
                String status = req.getParameter("status");
                orderDAO.updateOrderStatus(orderId, status);
                resp.sendRedirect(req.getContextPath() + "/order?action=all");
            }
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
        }
    }

    private void placeOrder(HttpServletRequest req, HttpServletResponse resp, User user)
            throws Exception {
        String[] itemIds = req.getParameterValues("itemId");
        String[] quantities = req.getParameterValues("quantity");
        String instructions = req.getParameter("instructions");

        if (itemIds == null || itemIds.length == 0) {
            resp.sendRedirect(req.getContextPath() + "/order?action=menu&error=empty");
            return;
        }

        List<OrderItem> items = new ArrayList<>();
        BigDecimal total = BigDecimal.ZERO;

        for (int i = 0; i < itemIds.length; i++) {
            int qty = Integer.parseInt(quantities[i]);
            if (qty <= 0) continue;
            MenuItem menuItem = menuDAO.getItemById(Integer.parseInt(itemIds[i]));
            if (menuItem != null) {
                OrderItem oi = new OrderItem();
                oi.setMenuItemId(menuItem.getId());
                oi.setQuantity(qty);
                oi.setPrice(menuItem.getPrice());
                items.add(oi);
                total = total.add(menuItem.getPrice().multiply(BigDecimal.valueOf(qty)));
            }
        }

        Order order = new Order();
        order.setUserId(user.getId());
        order.setTotalAmount(total);
        order.setSpecialInstructions(instructions);
        order.setItems(items);

        int orderId = orderDAO.placeOrder(order);
        if (orderId > 0) {
            resp.sendRedirect(req.getContextPath() + "/order?action=detail&id=" + orderId + "&success=true");
        } else {
            resp.sendRedirect(req.getContextPath() + "/order?action=menu&error=failed");
        }
    }
}
