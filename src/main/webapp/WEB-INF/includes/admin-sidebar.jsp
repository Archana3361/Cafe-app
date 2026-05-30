<%@ page contentType="text/html;charset=UTF-8" %>
<div class="sidebar">
    <ul class="sidebar-menu">
        <li><a href="${pageContext.request.contextPath}/admin/dashboard.jsp"><span class="icon">📊</span> Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/admin?action=users"><span class="icon">👥</span> All Users</a></li>
        <li><a href="${pageContext.request.contextPath}/order?action=all"><span class="icon">📦</span> Orders</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/menu.jsp"><span class="icon">🍽️</span> Menu</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/offers.jsp"><span class="icon">🎁</span> Offers</a></li>
        <li><a href="${pageContext.request.contextPath}/feedback"><span class="icon">⭐</span> Feedback</a></li>
        <li><a href="${pageContext.request.contextPath}/auth?action=logout" style="color:#f8a5a5;"><span class="icon">🚪</span> Logout</a></li>
    </ul>
</div>
