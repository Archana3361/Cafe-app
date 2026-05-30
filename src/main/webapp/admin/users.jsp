<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null || !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    if (request.getAttribute("users") == null) {
        com.cafe.dao.UserDAO userDAO = new com.cafe.dao.UserDAO();
        request.setAttribute("users", userDAO.getAllUsers());
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Users – Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/admin-nav.jsp"/>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/includes/admin-sidebar.jsp"/>
    <div class="admin-content">
        <div class="page-header">
            <h1>👥 All Users</h1>
            <p>Registered customers on the platform</p>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr><th>#</th><th>Name</th><th>Email</th><th>Phone</th><th>Address</th><th>Joined</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="u" items="${users}" varStatus="s">
                        <tr>
                            <td>${s.count}</td>
                            <td>
                                <div style="display:flex; align-items:center; gap:0.6rem;">
                                    <div style="width:36px; height:36px; border-radius:50%; background:#F5A623; display:flex; align-items:center; justify-content:center; font-weight:700; color:#3E1C00; font-size:0.9rem;">
                                        ${u.name.substring(0,1).toUpperCase()}
                                    </div>
                                    <strong>${u.name}</strong>
                                </div>
                            </td>
                            <td>${u.email}</td>
                            <td>${u.phone}</td>
                            <td style="max-width:200px; overflow:hidden; text-overflow:ellipsis; white-space:nowrap;">${u.address}</td>
                            <td>${u.createdAt}</td>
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
