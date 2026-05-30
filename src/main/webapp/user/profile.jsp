<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    com.cafe.model.User u = (com.cafe.model.User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Profile – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/user-nav.jsp"/>
<div class="user-layout">
    <jsp:include page="/WEB-INF/includes/user-sidebar.jsp"/>
    <div class="user-content">
        <div class="page-header">
            <h1>👤 My Profile</h1>
            <p>Manage your personal information</p>
        </div>

        <c:if test="${not empty success}"><div class="alert alert-success">${success}</div></c:if>
        <c:if test="${not empty error}"><div class="alert alert-error">${error}</div></c:if>

        <div style="display:grid; grid-template-columns: 1fr 2fr; gap:2rem; max-width:900px;">
            <!-- Profile Card -->
            <div class="card" style="padding:2rem; text-align:center; height:fit-content;">
                <div class="user-avatar" style="width:90px; height:90px; font-size:2.5rem; margin:0 auto 1rem;">
                    ${sessionScope.user.name.substring(0,1).toUpperCase()}
                </div>
                <h3 style="color:#3E1C00; font-size:1.2rem;">${sessionScope.user.name}</h3>
                <p style="color:#7A5C4A; font-size:0.85rem;">${sessionScope.user.email}</p>
                <span style="background:#f0e6dc; color:#6B3A2A; padding:0.3rem 0.8rem; border-radius:12px; font-size:0.78rem; font-weight:700; display:inline-block; margin-top:0.5rem;">
                    ${sessionScope.user.role}
                </span>
                <p style="color:#7A5C4A; font-size:0.8rem; margin-top:1rem;">Member since<br><strong>${sessionScope.user.createdAt}</strong></p>
            </div>

            <!-- Edit Form -->
            <div class="card" style="padding:2rem;">
                <h3 style="color:#3E1C00; margin-bottom:1.5rem; font-size:1.2rem;">Edit Information</h3>
                <form action="${pageContext.request.contextPath}/profile" method="post">
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="name" value="${sessionScope.user.name}" required>
                    </div>
                    <div class="form-group">
                        <label>Email (read-only)</label>
                        <input type="email" value="${sessionScope.user.email}" disabled style="background:#f5f5f5; cursor:not-allowed;">
                    </div>
                    <div class="form-group">
                        <label>Phone Number</label>
                        <input type="tel" name="phone" value="${sessionScope.user.phone}">
                    </div>
                    <div class="form-group">
                        <label>Delivery Address</label>
                        <textarea name="address">${sessionScope.user.address}</textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Save Changes</button>
                </form>
            </div>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>
</body>
</html>
