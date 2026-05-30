package com.cafe.servlet;

import com.cafe.dao.OfferDAO;
import com.cafe.model.Offer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/offer")
public class OfferServlet extends HttpServlet {

    private final OfferDAO offerDAO = new OfferDAO();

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
            if ("delete".equals(action)) {
                offerDAO.deleteOffer(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/admin/offers.jsp");
            } else if ("edit".equals(action)) {
                // load offer for editing - handled in JSP via getAllOffers
                resp.sendRedirect(req.getContextPath() + "/admin/offers.jsp");
            } else {
                req.setAttribute("offers", offerDAO.getAllOffers());
                req.getRequestDispatcher("/admin/offers.jsp").forward(req, resp);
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
        if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {
            Offer offer = new Offer();
            String idStr = req.getParameter("id");
            offer.setTitle(req.getParameter("title"));
            offer.setDescription(req.getParameter("description"));
            offer.setDiscountPercent(Integer.parseInt(req.getParameter("discountPercent")));
            offer.setImageUrl(req.getParameter("imageUrl"));
            offer.setValidFrom(Date.valueOf(req.getParameter("validFrom")));
            offer.setValidTo(Date.valueOf(req.getParameter("validTo")));
            offer.setActive("on".equals(req.getParameter("active")));

            if (idStr != null && !idStr.isEmpty()) {
                offer.setId(Integer.parseInt(idStr));
                offerDAO.updateOffer(offer);
            } else {
                offerDAO.addOffer(offer);
            }
            resp.sendRedirect(req.getContextPath() + "/admin/offers.jsp");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
        }
    }
}
