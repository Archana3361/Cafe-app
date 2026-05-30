<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    if (request.getAttribute("order") == null) {
        com.cafe.dao.OrderDAO dao = new com.cafe.dao.OrderDAO();
        String idStr = request.getParameter("id");
        if (idStr != null) request.setAttribute("order", dao.getOrderById(Integer.parseInt(idStr)));
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Detail – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/user-nav.jsp"/>
<div class="user-layout">
    <jsp:include page="/WEB-INF/includes/user-sidebar.jsp"/>
    <div class="user-content">
        <c:if test="${param.success == 'true'}">
            <div class="alert alert-success">🎉 Order placed successfully! We'll prepare it right away.</div>
        </c:if>

        <div class="page-header">
            <h1>🧾 Order #${order.id}</h1>
            <p>Placed on ${order.createdAt}</p>
        </div>

        <div style="display:grid; grid-template-columns: 2fr 1fr; gap:2rem; max-width:900px;">
            <div class="card" style="padding:1.5rem;">
                <h3 style="color:#3E1C00; margin-bottom:1rem;">Items Ordered</h3>
                <table style="width:100%;">
                    <thead><tr><th>Item</th><th>Qty</th><th>Price</th><th>Subtotal</th></tr></thead>
                    <tbody>
                        <c:forEach var="item" items="${order.items}">
                            <tr>
                                <td>${item.itemName}</td>
                                <td>${item.quantity}</td>
                                <td>₹${item.price}</td>
                                <td><strong>₹${item.price * item.quantity}</strong></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                <c:if test="${not empty order.specialInstructions}">
                    <div style="margin-top:1rem; padding:0.8rem; background:#fff8f0; border-radius:8px; border-left:3px solid #F5A623;">
                        <strong>Special Instructions:</strong> ${order.specialInstructions}
                    </div>
                </c:if>
            </div>

            <div class="card" style="padding:1.5rem;">
                <h3 style="color:#3E1C00; margin-bottom:1rem;">Order Summary</h3>
                <div style="display:flex; justify-content:space-between; margin-bottom:0.5rem;">
                    <span style="color:#7A5C4A;">Status</span>
                    <span class="badge badge-${order.status.toLowerCase()}">
                        <c:choose>
                            <c:when test="${order.status == 'OK'}">✅ Confirmed</c:when>
                            <c:when test="${order.status == 'PENDING'}">⏳ Pending</c:when>
                            <c:otherwise>❌ Cancelled</c:otherwise>
                        </c:choose>
                    </span>
                </div>
                <div style="display:flex; justify-content:space-between; padding-top:0.8rem; border-top:2px solid #f0e6dc; font-size:1.2rem; font-weight:800; color:#F5A623;">
                    <span>Total</span>
                    <span>₹${order.totalAmount}</span>
                </div>
                <div style="margin-top:1.5rem; display:flex; flex-direction:column; gap:0.5rem;">
                    <a href="${pageContext.request.contextPath}/order?action=history" class="btn btn-secondary">← Back to Orders</a>
                    <c:if test="${order.status == 'PENDING'}">
                        <a href="${pageContext.request.contextPath}/order?action=cancel&id=${order.id}"
                           class="btn btn-danger" onclick="return confirm('Cancel this order?')">Cancel Order</a>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>
</body>
</html>
