<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    com.cafe.dao.OfferDAO offerDAO = new com.cafe.dao.OfferDAO();
    request.setAttribute("offers", offerDAO.getActiveOffers());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Offers – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/user-nav.jsp"/>
<div class="user-layout">
    <jsp:include page="/WEB-INF/includes/user-sidebar.jsp"/>
    <div class="user-content">
        <div class="page-header">
            <h1>🎁 Special Offers</h1>
            <p>Exclusive deals just for you</p>
        </div>

        <c:choose>
            <c:when test="${empty offers}">
                <div class="card" style="padding:3rem; text-align:center;">
                    <div style="font-size:4rem;">🎁</div>
                    <h3 style="color:#3E1C00; margin-top:1rem;">No active offers right now</h3>
                    <p style="color:#7A5C4A;">Check back soon for exciting deals!</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="grid-3">
                    <c:forEach var="offer" items="${offers}">
                        <div class="card offer-card">
                            <img src="${offer.imageUrl}" alt="${offer.title}" class="offer-img">
                            <div class="offer-badge">${offer.discountPercent}% OFF</div>
                            <div class="offer-body">
                                <div class="offer-title">${offer.title}</div>
                                <div class="offer-desc">${offer.description}</div>
                                <div style="margin-top:0.8rem; font-size:0.82rem; color:#FDD87A;">
                                    📅 Valid: ${offer.validFrom} – ${offer.validTo}
                                </div>
                                <a href="${pageContext.request.contextPath}/order?action=menu" class="btn btn-primary btn-sm" style="margin-top:0.8rem;">Order Now</a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>
</body>
</html>
