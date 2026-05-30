package com.cafe.servlet;

import com.cafe.dao.FeedbackDAO;
import com.cafe.dao.MenuDAO;
import com.cafe.model.Feedback;
import com.cafe.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/feedback")
public class FeedbackServlet extends HttpServlet {

    private final FeedbackDAO feedbackDAO = new FeedbackDAO();
    private final MenuDAO menuDAO = new MenuDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        try {
            if ("ADMIN".equals(user.getRole())) {
                req.setAttribute("feedbacks", feedbackDAO.getAllFeedback());
                req.getRequestDispatcher("/admin/feedback.jsp").forward(req, resp);
            } else {
                req.setAttribute("feedbacks", feedbackDAO.getFeedbackByUser(user.getId()));
                req.setAttribute("menuItems", menuDAO.getAvailableItems());
                req.getRequestDispatcher("/user/feedback.jsp").forward(req, resp);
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
        try {
            Feedback fb = new Feedback();
            fb.setUserId(user.getId());
            fb.setMenuItemId(Integer.parseInt(req.getParameter("menuItemId")));
            fb.setRating(Integer.parseInt(req.getParameter("rating")));
            fb.setComment(req.getParameter("comment"));
            feedbackDAO.addFeedback(fb);
            resp.sendRedirect(req.getContextPath() + "/feedback?success=true");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
        }
    }
}
