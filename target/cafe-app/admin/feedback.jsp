<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null || !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    if (request.getAttribute("feedbacks") == null) {
        com.cafe.dao.FeedbackDAO fbDAO = new com.cafe.dao.FeedbackDAO();
        request.setAttribute("feedbacks", fbDAO.getAllFeedback());
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Feedback – Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/admin-nav.jsp"/>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/includes/admin-sidebar.jsp"/>
    <div class="admin-content">
        <div class="page-header">
            <h1>⭐ Customer Feedback</h1>
            <p>Reviews and ratings from your customers</p>
        </div>

        <c:choose>
            <c:when test="${empty feedbacks}">
                <div class="card" style="padding:3rem; text-align:center;">
                    <div style="font-size:4rem;">⭐</div>
                    <h3 style="color:#3E1C00; margin-top:1rem;">No feedback yet</h3>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-container">
                    <table>
                        <thead>
                            <tr><th>Customer</th><th>Item</th><th>Rating</th><th>Comment</th><th>Date</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach var="fb" items="${feedbacks}">
                                <tr>
                                    <td>
                                        <div style="display:flex; align-items:center; gap:0.6rem;">
                                            <div style="width:34px; height:34px; border-radius:50%; background:#F5A623; display:flex; align-items:center; justify-content:center; font-weight:700; color:#3E1C00; font-size:0.85rem;">
                                                ${fb.userName.substring(0,1).toUpperCase()}
                                            </div>
                                            <strong>${fb.userName}</strong>
                                        </div>
                                    </td>
                                    <td>${fb.itemName}</td>
                                    <td>
                                        <span class="stars">
                                            <c:forEach begin="1" end="${fb.rating}">★</c:forEach>
                                            <c:forEach begin="${fb.rating + 1}" end="5">☆</c:forEach>
                                        </span>
                                        <span style="color:#7A5C4A; font-size:0.85rem;">(${fb.rating}/5)</span>
                                    </td>
                                    <td style="max-width:300px;">${fb.comment}</td>
                                    <td>${fb.createdAt}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026 – Admin Panel</p></footer>
</body>
</html>
