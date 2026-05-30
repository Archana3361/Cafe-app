package com.cafe.servlet;

import com.cafe.dao.*;
import com.cafe.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final OrderDAO orderDAO = new OrderDAO();
    private final MenuDAO menuDAO = new MenuDAO();
    private final OfferDAO offerDAO = new OfferDAO();
    private final FeedbackDAO feedbackDAO = new FeedbackDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");
        try {
            if ("users".equals(action)) {
                req.setAttribute("users", userDAO.getAllUsers());
                req.getRequestDispatcher("/admin/users.jsp").forward(req, resp);
            } else {
                // Dashboard stats
                req.setAttribute("totalUsers", userDAO.getAllUsers().size());
                req.setAttribute("totalOrders", orderDAO.getAllOrders().size());
                req.setAttribute("totalMenuItems", menuDAO.getAllItems().size());
                req.setAttribute("recentOrders", orderDAO.getAllOrders().subList(0, Math.min(5, orderDAO.getAllOrders().size())));
                req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
        }
    }
}
