package com.cafe.servlet;

import com.cafe.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

/**
 * One-time setup servlet to reset admin password.
 * Access: http://localhost:8081/cafe-app/setup
 * REMOVE or secure this servlet after first use in production.
 */
@WebServlet("/setup")
public class SetupServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter();

        out.println("<!DOCTYPE html><html><head><title>Cafe Setup</title>");
        out.println("<style>body{font-family:sans-serif;max-width:600px;margin:3rem auto;padding:2rem;background:#fff8ee;}");
        out.println("h2{color:#3E1C00;} .ok{color:green;} .err{color:red;} code{background:#f0e6dc;padding:0.2rem 0.5rem;border-radius:4px;}");
        out.println(".btn{background:#F5A623;color:#3E1C00;padding:0.6rem 1.5rem;border:none;border-radius:8px;font-weight:700;cursor:pointer;font-size:1rem;text-decoration:none;display:inline-block;margin-top:1rem;}");
        out.println("</style></head><body>");
        out.println("<h2>☕ Brew & Bliss — Setup</h2>");

        try (Connection con = DBConnection.getConnection()) {
            out.println("<p class='ok'>✅ Database connected successfully!</p>");

            // Check if admin exists
            PreparedStatement check = con.prepareStatement("SELECT id FROM users WHERE email=?");
            check.setString(1, "admin@gmail.com");
            ResultSet rs = check.executeQuery();

            String newHash = BCrypt.hashpw("admin123", BCrypt.gensalt(10));

            if (rs.next()) {
                // Update existing admin password
                PreparedStatement update = con.prepareStatement("UPDATE users SET password=?, role='ADMIN' WHERE email=?");
                update.setString(1, newHash);
                update.setString(2, "admin@gmail.com");
                update.executeUpdate();
                out.println("<p class='ok'>✅ Admin password reset to <code>admin123</code></p>");
            } else {
                // Insert fresh admin
                PreparedStatement insert = con.prepareStatement(
                    "INSERT INTO users (name, email, password, phone, role) VALUES (?,?,?,?,?)");
                insert.setString(1, "Admin");
                insert.setString(2, "admin@gmail.com");
                insert.setString(3, newHash);
                insert.setString(4, "9999999999");
                insert.setString(5, "ADMIN");
                insert.executeUpdate();
                out.println("<p class='ok'>✅ Admin account created!</p>");
            }

            // Show all tables
            out.println("<h3>Database Tables:</h3><ul>");
            ResultSet tables = con.getMetaData().getTables(null, "cafe_db", "%", new String[]{"TABLE"});
            boolean hasTables = false;
            while (tables.next()) {
                hasTables = true;
                out.println("<li>" + tables.getString("TABLE_NAME") + "</li>");
            }
            if (!hasTables) {
                out.println("<li class='err'>⚠️ No tables found — run cafe_db.sql first!</li>");
            }
            out.println("</ul>");

        } catch (SQLException e) {
            out.println("<p class='err'>❌ DB Error: " + e.getMessage() + "</p>");
            out.println("<p>Check your password in <code>DBConnection.java</code></p>");
        }

        out.println("<h3>Login Credentials:</h3>");
        out.println("<p>Email: <code>admin@gmail.com</code><br>Password: <code>admin123</code></p>");
        out.println("<a href='" + req.getContextPath() + "/login.jsp' class='btn'>Go to Login →</a>");
        out.println("</body></html>");
    }
}
