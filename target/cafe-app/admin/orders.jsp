<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null || !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    if (request.getAttribute("orders") == null) {
        com.cafe.dao.OrderDAO orderDAO = new com.cafe.dao.OrderDAO();
        request.setAttribute("orders", orderDAO.getAllOrders());
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Orders – Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .filter-bar { display:flex; gap:0.5rem; margin-bottom:1.5rem; flex-wrap:wrap; }
        .filter-btn { padding:0.4rem 1rem; border-radius:20px; border:2px solid #e8d5c4; background:#fff; color:#6B3A2A; cursor:pointer; font-size:0.85rem; font-weight:600; transition:all 0.2s; }
        .filter-btn.active, .filter-btn:hover { background:#6B3A2A; color:#fff; border-color:#6B3A2A; }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/includes/admin-nav.jsp"/>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/includes/admin-sidebar.jsp"/>
    <div class="admin-content">
        <div class="page-header">
            <h1>📦 All Orders</h1>
            <p>Manage and update order statuses</p>
        </div>

        <div class="filter-bar">
            <button class="filter-btn active" onclick="filterOrders('all', this)">All</button>
            <button class="filter-btn" onclick="filterOrders('PENDING', this)">⏳ Pending</button>
            <button class="filter-btn" onclick="filterOrders('OK', this)">✅ Confirmed</button>
            <button class="filter-btn" onclick="filterOrders('CANCELLED', this)">❌ Cancelled</button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr><th>Order ID</th><th>Customer</th><th>Amount</th><th>Status</th><th>Date</th><th>Update Status</th></tr>
                </thead>
                <tbody id="ordersTable">
                    <c:forEach var="order" items="${orders}">
                        <tr data-status="${order.status}">
                            <td><strong>#${order.id}</strong></td>
                            <td>${order.userName}</td>
                            <td><strong style="color:#F5A623;">₹${order.totalAmount}</strong></td>
                            <td><span class="badge badge-${order.status.toLowerCase()}">${order.status}</span></td>
                            <td>${order.createdAt}</td>
                            <td>
                                <form action="${pageContext.request.contextPath}/order" method="post" style="display:flex; gap:0.4rem; align-items:center;">
                                    <input type="hidden" name="action" value="updateStatus">
                                    <input type="hidden" name="orderId" value="${order.id}">
                                    <select name="status" style="padding:0.3rem 0.5rem; border-radius:6px; border:1px solid #e8d5c4; font-size:0.85rem;">
                                        <option value="PENDING" ${order.status=='PENDING'?'selected':''}>Pending</option>
                                        <option value="OK" ${order.status=='OK'?'selected':''}>Confirm</option>
                                        <option value="CANCELLED" ${order.status=='CANCELLED'?'selected':''}>Cancel</option>
                                    </select>
                                    <button type="submit" class="btn btn-primary btn-sm">Update</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026 – Admin Panel</p></footer>
<script>
    function filterOrders(status, btn) {
        document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        document.querySelectorAll('#ordersTable tr').forEach(row => {
            row.style.display = (status === 'all' || row.dataset.status === status) ? '' : 'none';
        });
    }
</script>
</body>
</html>
