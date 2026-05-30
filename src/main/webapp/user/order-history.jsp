<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order History – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/user-nav.jsp"/>
<div class="user-layout">
    <jsp:include page="/WEB-INF/includes/user-sidebar.jsp"/>
    <div class="user-content">
        <div class="page-header">
            <h1>📋 Order History</h1>
            <p>Track all your past and current orders</p>
        </div>

        <c:choose>
            <c:when test="${empty orders}">
                <div class="card" style="padding:3rem; text-align:center;">
                    <div style="font-size:4rem; margin-bottom:1rem;">🛒</div>
                    <h3 style="color:#3E1C00;">No orders yet</h3>
                    <p style="color:#7A5C4A; margin:0.5rem 0 1.5rem;">Start your first order today!</p>
                    <a href="${pageContext.request.contextPath}/order?action=menu" class="btn btn-primary">Order Now</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>#Order ID</th>
                                <th>Date</th>
                                <th>Total</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${orders}">
                                <tr>
                                    <td><strong>#${order.id}</strong></td>
                                    <td>${order.createdAt}</td>
                                    <td><strong style="color:#F5A623;">₹${order.totalAmount}</strong></td>
                                    <td>
                                        <span class="badge badge-${order.status.toLowerCase()}">
                                            <c:choose>
                                                <c:when test="${order.status == 'OK'}">✅ Confirmed</c:when>
                                                <c:when test="${order.status == 'PENDING'}">⏳ Pending</c:when>
                                                <c:otherwise>❌ Cancelled</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/order?action=detail&id=${order.id}" class="btn btn-secondary btn-sm">View</a>
                                        <c:if test="${order.status == 'PENDING'}">
                                            <a href="${pageContext.request.contextPath}/order?action=cancel&id=${order.id}"
                                               class="btn btn-danger btn-sm"
                                               onclick="return confirm('Cancel this order?')">Cancel</a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>
</body>
</html>
