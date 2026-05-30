<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/" class="navbar-brand">☕ Brew &amp; <span>Bliss</span></a>
    <ul class="nav-links">
        <li><a href="${pageContext.request.contextPath}/user/home.jsp">Home</a></li>
        <li><a href="${pageContext.request.contextPath}/order?action=menu">Order</a></li>
        <li><a href="${pageContext.request.contextPath}/user/offers.jsp">Offers</a></li>
        <li><a href="${pageContext.request.contextPath}/auth?action=logout" class="btn-logout">Logout</a></li>
    </ul>
</nav>
