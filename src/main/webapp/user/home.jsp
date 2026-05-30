<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    com.cafe.dao.OfferDAO offerDAO = new com.cafe.dao.OfferDAO();
    com.cafe.dao.MenuDAO menuDAO = new com.cafe.dao.MenuDAO();
    request.setAttribute("offers", offerDAO.getActiveOffers());
    request.setAttribute("menuItems", menuDAO.getAvailableItems());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Home – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/user-nav.jsp"/>
<div class="user-layout">
    <jsp:include page="/WEB-INF/includes/user-sidebar.jsp"/>
    <div class="user-content">
        <div class="page-header">
            <h1>Welcome back, ${sessionScope.user.name}! ☕</h1>
            <p>What would you like today?</p>
        </div>

        <!-- Quick Actions -->
        <div style="display:grid; grid-template-columns: repeat(auto-fit, minmax(160px,1fr)); gap:1rem; margin-bottom:2rem;">
            <a href="${pageContext.request.contextPath}/order?action=menu" class="card" style="text-decoration:none; text-align:center; padding:1.5rem;">
                <div style="font-size:2.5rem;">🛒</div>
                <div style="font-weight:700; color:#3E1C00; margin-top:0.5rem;">Order Now</div>
            </a>
            <a href="${pageContext.request.contextPath}/order?action=history" class="card" style="text-decoration:none; text-align:center; padding:1.5rem;">
                <div style="font-size:2.5rem;">📋</div>
                <div style="font-weight:700; color:#3E1C00; margin-top:0.5rem;">My Orders</div>
            </a>
            <a href="${pageContext.request.contextPath}/feedback" class="card" style="text-decoration:none; text-align:center; padding:1.5rem;">
                <div style="font-size:2.5rem;">⭐</div>
                <div style="font-weight:700; color:#3E1C00; margin-top:0.5rem;">Feedback</div>
            </a>
            <a href="${pageContext.request.contextPath}/profile" class="card" style="text-decoration:none; text-align:center; padding:1.5rem;">
                <div style="font-size:2.5rem;">👤</div>
                <div style="font-weight:700; color:#3E1C00; margin-top:0.5rem;">Profile</div>
            </a>
        </div>

        <!-- Active Offers -->
        <h2 class="section-title" style="margin-bottom:1rem;">Today's Offers</h2>
        <div class="grid-3" style="margin-bottom:2rem;">
            <c:forEach var="offer" items="${offers}">
                <div class="card offer-card">
                    <img src="${offer.imageUrl}" alt="${offer.title}" class="offer-img">
                    <div class="offer-badge">${offer.discountPercent}% OFF</div>
                    <div class="offer-body">
                        <div class="offer-title">${offer.title}</div>
                        <div class="offer-desc">${offer.description}</div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <!-- Featured Menu -->
        <h2 class="section-title" style="margin-bottom:1rem;">Featured Items</h2>
        <div class="grid-4">
            <c:forEach var="item" items="${menuItems}" end="3">
                <div class="card">
                    <img src="${item.imageUrl}" alt="${item.name}" class="card-img">
                    <div class="card-body">
                        <div class="card-title">${item.name}</div>
                        <div class="card-price">₹${item.price}</div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>
</body>
</html>
