<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<div class="user-sidebar">
    <div class="user-info">
        <div class="user-avatar">${sessionScope.user.name.substring(0,1).toUpperCase()}</div>
        <div class="user-name">${sessionScope.user.name}</div>
        <div class="user-email">${sessionScope.user.email}</div>
    </div>
    <ul class="user-menu">
        <li><a href="${pageContext.request.contextPath}/user/home.jsp"><span>🏠</span> Home</a></li>
        <li><a href="${pageContext.request.contextPath}/profile"><span>👤</span> My Profile</a></li>
        <li><a href="${pageContext.request.contextPath}/order?action=menu"><span>🛒</span> Place Order</a></li>
        <li><a href="${pageContext.request.contextPath}/order?action=history"><span>📋</span> Order History</a></li>
        <li><a href="${pageContext.request.contextPath}/user/offers.jsp"><span>🎁</span> Offers</a></li>
        <li><a href="${pageContext.request.contextPath}/feedback"><span>⭐</span> Feedback</a></li>
        <li><a href="${pageContext.request.contextPath}/auth?action=logout" style="color:#c0392b;"><span>🚪</span> Logout</a></li>
    </ul>
</div>
