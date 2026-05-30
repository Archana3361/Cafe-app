<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    com.cafe.dao.MenuDAO menuDAO = new com.cafe.dao.MenuDAO();
    com.cafe.dao.OfferDAO offerDAO = new com.cafe.dao.OfferDAO();
    request.setAttribute("menuItems", menuDAO.getAvailableItems());
    request.setAttribute("offers", offerDAO.getActiveOffers());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Brew & Bliss Cafe</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .features { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1.5rem; margin-top: 2rem; }
        .feature-box { text-align: center; padding: 2rem 1rem; background: #fff; border-radius: 14px; box-shadow: 0 4px 18px rgba(62,28,0,0.1); }
        .feature-box .icon { font-size: 2.5rem; margin-bottom: 0.8rem; }
        .feature-box h3 { color: #3E1C00; font-size: 1.1rem; margin-bottom: 0.4rem; }
        .feature-box p { color: #7A5C4A; font-size: 0.88rem; }
        .menu-preview { display: grid; grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap: 1.5rem; }
        .testimonial-section { background: linear-gradient(135deg, #3E1C00, #6B3A2A); padding: 3rem 2rem; color: #fff; }
        .testimonial-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1.5rem; max-width: 1200px; margin: 0 auto; }
        .testimonial-card { background: rgba(255,255,255,0.1); border-radius: 12px; padding: 1.5rem; }
        .testimonial-card p { font-style: italic; color: #FDD87A; margin-bottom: 0.8rem; }
        .testimonial-card .author { font-weight: 700; color: #F5A623; }
        .gallery { display: grid; grid-template-columns: repeat(4, 1fr); gap: 0.5rem; }
        .gallery img { width: 100%; height: 180px; object-fit: cover; border-radius: 8px; transition: transform 0.2s; }
        .gallery img:hover { transform: scale(1.03); }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/" class="navbar-brand">☕ Brew &amp; <span>Bliss</span></a>
    <ul class="nav-links">
        <li><a href="#menu">Menu</a></li>
        <li><a href="#offers">Offers</a></li>
        <li><a href="#about">About</a></li>
        <c:choose>
            <c:when test="${not empty sessionScope.user}">
                <c:if test="${sessionScope.role == 'ADMIN'}">
                    <li><a href="${pageContext.request.contextPath}/admin/dashboard.jsp">Dashboard</a></li>
                </c:if>
                <c:if test="${sessionScope.role == 'USER'}">
                    <li><a href="${pageContext.request.contextPath}/user/home.jsp">My Account</a></li>
                </c:if>
                <li><a href="${pageContext.request.contextPath}/auth?action=logout" class="btn-logout">Logout</a></li>
            </c:when>
            <c:otherwise>
                <li><a href="${pageContext.request.contextPath}/login.jsp">Login</a></li>
                <li><a href="${pageContext.request.contextPath}/register.jsp" class="btn btn-primary btn-sm">Sign Up</a></li>
            </c:otherwise>
        </c:choose>
    </ul>
</nav>

<!-- HERO -->
<section class="hero">
    <div>
        <h1>☕ Welcome to Brew &amp; Bliss</h1>
        <p>Where every sip tells a story. Artisan coffee, fresh bakes &amp; warm vibes.</p>
        <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-primary" style="font-size:1.1rem; padding: 0.8rem 2.5rem; margin-right: 1rem;">Order Now</a>
        <a href="#menu" class="btn btn-secondary" style="font-size:1.1rem; padding: 0.8rem 2.5rem;">View Menu</a>
    </div>
</section>

<!-- FEATURES -->
<div class="section">
    <div class="features">
        <div class="feature-box"><div class="icon">☕</div><h3>Premium Coffee</h3><p>Sourced from the finest beans around the world</p></div>
        <div class="feature-box"><div class="icon">🥐</div><h3>Fresh Bakery</h3><p>Baked fresh every morning with love</p></div>
        <div class="feature-box"><div class="icon">🚀</div><h3>Fast Service</h3><p>Quick preparation, no long waits</p></div>
        <div class="feature-box"><div class="icon">🎁</div><h3>Daily Offers</h3><p>Exciting deals and discounts every day</p></div>
    </div>
</div>

<!-- GALLERY -->
<div class="section" id="about">
    <h2 class="section-title">Our Cafe</h2>
    <p class="section-subtitle">A cozy corner for coffee lovers</p>
    <div class="gallery">
        <img src="https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=400" alt="Cafe interior">
        <img src="https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=400" alt="Coffee">
        <img src="https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=400" alt="Latte art">
        <img src="https://images.unsplash.com/photo-1521017432531-fbd92d768814?w=400" alt="Cafe ambiance">
    </div>
</div>

<!-- SPECIAL OFFERS -->
<div class="section" id="offers">
    <h2 class="section-title">Special Offers</h2>
    <p class="section-subtitle">Grab the best deals before they expire!</p>
    <div class="grid-3">
        <c:forEach var="offer" items="${offers}">
            <div class="card offer-card">
                <img src="${offer.imageUrl}" alt="${offer.title}" class="offer-img">
                <div class="offer-badge">${offer.discountPercent}% OFF</div>
                <div class="offer-body">
                    <div class="offer-title">${offer.title}</div>
                    <div class="offer-desc">${offer.description}</div>
                    <div style="margin-top:0.6rem; font-size:0.8rem; color:#FDD87A;">Valid: ${offer.validFrom} – ${offer.validTo}</div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<!-- MENU PREVIEW -->
<div class="section" id="menu">
    <h2 class="section-title">Our Menu</h2>
    <p class="section-subtitle">Crafted with passion, served with love</p>
    <div class="menu-preview">
        <c:forEach var="item" items="${menuItems}" end="7">
            <div class="card">
                <img src="${item.imageUrl}" alt="${item.name}" class="card-img">
                <div class="card-body">
                    <div class="card-title">${item.name}</div>
                    <div class="card-text">${item.description}</div>
                    <div style="display:flex; justify-content:space-between; align-items:center;">
                        <span class="card-price">₹${item.price}</span>
                        <span style="background:#f0e6dc; color:#6B3A2A; padding:0.2rem 0.7rem; border-radius:12px; font-size:0.78rem; font-weight:600;">${item.category}</span>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
    <div style="text-align:center; margin-top:2rem;">
        <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-primary">Order Now →</a>
    </div>
</div>

<!-- TESTIMONIALS -->
<div class="testimonial-section">
    <div style="text-align:center; margin-bottom:2rem;">
        <h2 style="color:#F5A623; font-size:2rem; font-weight:800;">What Our Customers Say</h2>
    </div>
    <div class="testimonial-grid">
        <div class="testimonial-card"><p>"Best cappuccino in town! The ambiance is so cozy and warm."</p><div class="author">— Priya S. ⭐⭐⭐⭐⭐</div></div>
        <div class="testimonial-card"><p>"The croissants are absolutely divine. I come here every morning!"</p><div class="author">— Rahul M. ⭐⭐⭐⭐⭐</div></div>
        <div class="testimonial-card"><p>"Great service, amazing food. My go-to place for weekend brunch."</p><div class="author">— Ananya K. ⭐⭐⭐⭐⭐</div></div>
    </div>
</div>

<!-- FOOTER -->
<footer>
    <p>☕ Brew &amp; Bliss Cafe &copy; 2026 | Made with ❤️ | <a href="mailto:hello@brewbliss.com">hello@brewbliss.com</a></p>
</footer>

</body>
</html>
