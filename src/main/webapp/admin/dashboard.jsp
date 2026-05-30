<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null || !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    com.cafe.dao.UserDAO userDAO = new com.cafe.dao.UserDAO();
    com.cafe.dao.OrderDAO orderDAO = new com.cafe.dao.OrderDAO();
    com.cafe.dao.MenuDAO menuDAO = new com.cafe.dao.MenuDAO();
    java.util.List<com.cafe.model.Order> allOrders = orderDAO.getAllOrders();
    request.setAttribute("totalUsers", userDAO.getAllUsers().size());
    request.setAttribute("totalOrders", allOrders.size());
    request.setAttribute("totalMenuItems", menuDAO.getAllItems().size());
    long pending = allOrders.stream().filter(o -> "PENDING".equals(o.getStatus())).count();
    request.setAttribute("pendingOrders", pending);
    request.setAttribute("recentOrders", allOrders.subList(0, Math.min(5, allOrders.size())));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/admin-nav.jsp"/>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/includes/admin-sidebar.jsp"/>
    <div class="admin-content">
        <div class="page-header">
            <h1>📊 Admin Dashboard</h1>
            <p>Welcome back, ${sessionScope.user.name}! Here's what's happening.</p>
        </div>

        <!-- Stats -->
        <div style="display:grid; grid-template-columns: repeat(auto-fit, minmax(200px,1fr)); gap:1.2rem; margin-bottom:2rem;">
            <div class="stat-card">
                <div class="stat-icon">👥</div>
                <div><div class="stat-value">${totalUsers}</div><div class="stat-label">Total Users</div></div>
            </div>
            <div class="stat-card" style="border-left-color:#27ae60;">
                <div class="stat-icon">📦</div>
                <div><div class="stat-value">${totalOrders}</div><div class="stat-label">Total Orders</div></div>
            </div>
            <div class="stat-card" style="border-left-color:#e67e22;">
                <div class="stat-icon">⏳</div>
                <div><div class="stat-value">${pendingOrders}</div><div class="stat-label">Pending Orders</div></div>
            </div>
            <div class="stat-card" style="border-left-color:#8e44ad;">
                <div class="stat-icon">🍽️</div>
                <div><div class="stat-value">${totalMenuItems}</div><div class="stat-label">Menu Items</div></div>
            </div>
        </div>

        <!-- Quick Actions -->
        <div style="display:grid; grid-template-columns: repeat(auto-fit, minmax(150px,1fr)); gap:1rem; margin-bottom:2rem;">
            <a href="${pageContext.request.contextPath}/order?action=all" class="btn btn-primary">📦 View Orders</a>
            <a href="${pageContext.request.contextPath}/admin/menu.jsp" class="btn btn-secondary">🍽️ Manage Menu</a>
            <a href="${pageContext.request.contextPath}/admin/offers.jsp" class="btn btn-secondary">🎁 Manage Offers</a>
            <a href="${pageContext.request.contextPath}/admin?action=users" class="btn btn-secondary">👥 View Users</a>
            <a href="${pageContext.request.contextPath}/feedback" class="btn btn-secondary">⭐ Feedback</a>
        </div>

        <!-- Recent Orders -->
        <h2 class="section-title" style="margin-bottom:1rem;">Recent Orders</h2>
        <div class="table-container">
            <table>
                <thead>
                    <tr><th>Order ID</th><th>Customer</th><th>Amount</th><th>Status</th><th>Date</th><th>Action</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="order" items="${recentOrders}">
                        <tr>
                            <td><strong>#${order.id}</strong></td>
                            <td>${order.userName}</td>
                            <td><strong style="color:#F5A623;">₹${order.totalAmount}</strong></td>
                            <td><span class="badge badge-${order.status.toLowerCase()}">${order.status}</span></td>
                            <td>${order.createdAt}</td>
                            <td>
                                <form action="${pageContext.request.contextPath}/order" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="updateStatus">
                                    <input type="hidden" name="orderId" value="${order.id}">
                                    <select name="status" onchange="this.form.submit()" style="padding:0.3rem; border-radius:6px; border:1px solid #e8d5c4;">
                                        <option value="PENDING" ${order.status=='PENDING'?'selected':''}>Pending</option>
                                        <option value="OK" ${order.status=='OK'?'selected':''}>Confirm</option>
                                        <option value="CANCELLED" ${order.status=='CANCELLED'?'selected':''}>Cancel</option>
                                    </select>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026 – Admin Panel</p></footer>
</body>
</html>
