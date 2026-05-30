<%@ page contentType="text/html;charset=UTF-8" %>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/admin/dashboard.jsp" class="navbar-brand">☕ Brew &amp; <span>Bliss</span> <span style="font-size:0.7rem; background:#F5A623; color:#3E1C00; padding:0.2rem 0.5rem; border-radius:4px; margin-left:6px;">ADMIN</span></a>
    <ul class="nav-links">
        <li><a href="${pageContext.request.contextPath}/">View Site</a></li>
        <li><a href="${pageContext.request.contextPath}/auth?action=logout" class="btn-logout">Logout</a></li>
    </ul>
</nav>
