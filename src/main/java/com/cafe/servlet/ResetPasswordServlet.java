package com.cafe.servlet;

import com.cafe.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        try {
            if ("verify".equals(action)) {
                verifyEmail(req, resp);
            } else if ("reset".equals(action)) {
                resetPassword(req, resp);
            }
        } catch (Exception e) {
            req.setAttribute("error", "Something went wrong. Please try again.");
            req.getRequestDispatcher("/forgot-password.jsp").forward(req, resp);
        }
    }

    /**
     * Step 1 — check if email exists in DB
     */
    private void verifyEmail(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {

        String email = req.getParameter("email").trim().toLowerCase();

        String sql = "SELECT id FROM users WHERE LOWER(email) = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // Email found — forward to step 2
                resp.sendRedirect(req.getContextPath()
                        + "/forgot-password.jsp?step=2&email="
                        + java.net.URLEncoder.encode(email, "UTF-8"));
            } else {
                // Generic message — don't reveal if email exists
                req.setAttribute("error", "If that email is registered, you can reset your password.");
                req.getRequestDispatcher("/forgot-password.jsp").forward(req, resp);
            }
        }
    }

    /**
     * Step 2 — update password
     */
    private void resetPassword(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {

        String email       = req.getParameter("email").trim().toLowerCase();
        String newPassword = req.getParameter("newPassword");
        String confirmPass = req.getParameter("confirmPassword");

        // Server-side validation
        if (newPassword == null || newPassword.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            resp.sendRedirect(req.getContextPath()
                    + "/forgot-password.jsp?step=2&email="
                    + java.net.URLEncoder.encode(email, "UTF-8"));
            return;
        }

        if (!newPassword.equals(confirmPass)) {
            req.setAttribute("error", "Passwords do not match.");
            resp.sendRedirect(req.getContextPath()
                    + "/forgot-password.jsp?step=2&email="
                    + java.net.URLEncoder.encode(email, "UTF-8"));
            return;
        }

        String hashed = BCrypt.hashpw(newPassword, BCrypt.gensalt());

        String sql = "UPDATE users SET password = ? WHERE LOWER(email) = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, hashed);
            ps.setString(2, email);
            int rows = ps.executeUpdate();

            if (rows > 0) {
                req.setAttribute("success", "Password reset successfully! You can now login.");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
            } else {
                req.setAttribute("error", "Could not reset password. Please try again.");
                req.getRequestDispatcher("/forgot-password.jsp").forward(req, resp);
            }
        }
    }
}
