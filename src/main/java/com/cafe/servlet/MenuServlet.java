package com.cafe.servlet;

import com.cafe.dao.MenuDAO;
import com.cafe.model.MenuItem;
import com.cafe.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    private final MenuDAO menuDAO = new MenuDAO();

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
            if ("edit".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                MenuItem item = menuDAO.getItemById(id);
                req.setAttribute("item", item);
                req.getRequestDispatcher("/admin/menu-form.jsp").forward(req, resp);
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                menuDAO.deleteItem(id);
                resp.sendRedirect(req.getContextPath() + "/admin/menu.jsp");
            } else {
                req.setAttribute("menuItems", menuDAO.getAllItems());
                req.getRequestDispatcher("/admin/menu.jsp").forward(req, resp);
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
            MenuItem item = new MenuItem();
            String idStr = req.getParameter("id");
            item.setName(req.getParameter("name"));
            item.setDescription(req.getParameter("description"));
            item.setPrice(new BigDecimal(req.getParameter("price")));
            item.setCategory(req.getParameter("category"));
            item.setImageUrl(req.getParameter("imageUrl"));
            item.setAvailable("on".equals(req.getParameter("available")));

            if (idStr != null && !idStr.isEmpty()) {
                item.setId(Integer.parseInt(idStr));
                menuDAO.updateItem(item);
            } else {
                menuDAO.addItem(item);
            }
            resp.sendRedirect(req.getContextPath() + "/admin/menu.jsp");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/error.jsp").forward(req, resp);
        }
    }
}
