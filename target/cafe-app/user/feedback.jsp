<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    if (request.getAttribute("menuItems") == null) {
        com.cafe.dao.MenuDAO menuDAO = new com.cafe.dao.MenuDAO();
        com.cafe.dao.FeedbackDAO fbDAO = new com.cafe.dao.FeedbackDAO();
        com.cafe.model.User u = (com.cafe.model.User) session.getAttribute("user");
        request.setAttribute("menuItems", menuDAO.getAvailableItems());
        request.setAttribute("feedbacks", fbDAO.getFeedbackByUser(u.getId()));
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Feedback – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/includes/user-nav.jsp"/>
<div class="user-layout">
    <jsp:include page="/WEB-INF/includes/user-sidebar.jsp"/>
    <div class="user-content">
        <div class="page-header">
            <h1>⭐ Feedback & Reviews</h1>
            <p>Share your experience with us</p>
        </div>

        <c:if test="${param.success == 'true'}">
            <div class="alert alert-success">Thank you for your feedback! 🙏</div>
        </c:if>

        <div style="display:grid; grid-template-columns: 1fr 1fr; gap:2rem;">
            <!-- Submit Feedback -->
            <div class="card" style="padding:1.5rem;">
                <h3 style="color:#3E1C00; margin-bottom:1.2rem;">Write a Review</h3>
                <form action="${pageContext.request.contextPath}/feedback" method="post">
                    <div class="form-group">
                        <label>Select Item</label>
                        <select name="menuItemId" required>
                            <option value="">-- Choose a menu item --</option>
                            <c:forEach var="item" items="${menuItems}">
                                <option value="${item.id}">${item.name} (₹${item.price})</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Your Rating</label>
                        <div class="stars-input">
                            <input type="radio" name="rating" id="s5" value="5"><label for="s5">★</label>
                            <input type="radio" name="rating" id="s4" value="4"><label for="s4">★</label>
                            <input type="radio" name="rating" id="s3" value="3"><label for="s3">★</label>
                            <input type="radio" name="rating" id="s2" value="2"><label for="s2">★</label>
                            <input type="radio" name="rating" id="s1" value="1"><label for="s1">★</label>
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Your Review</label>
                        <textarea name="comment" placeholder="Tell us what you think..." required></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Submit Review</button>
                </form>
            </div>

            <!-- My Reviews -->
            <div>
                <h3 style="color:#3E1C00; margin-bottom:1rem;">My Reviews</h3>
                <c:choose>
                    <c:when test="${empty feedbacks}">
                        <div class="card" style="padding:2rem; text-align:center;">
                            <div style="font-size:3rem;">⭐</div>
                            <p style="color:#7A5C4A; margin-top:0.5rem;">No reviews yet. Be the first!</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="fb" items="${feedbacks}">
                            <div class="card" style="padding:1.2rem; margin-bottom:1rem;">
                                <div style="display:flex; justify-content:space-between; align-items:start;">
                                    <div>
                                        <strong style="color:#3E1C00;">${fb.itemName}</strong>
                                        <div class="stars">
                                            <c:forEach begin="1" end="${fb.rating}">★</c:forEach>
                                            <c:forEach begin="${fb.rating + 1}" end="5">☆</c:forEach>
                                        </div>
                                    </div>
                                    <small style="color:#7A5C4A;">${fb.createdAt}</small>
                                </div>
                                <p style="color:#7A5C4A; font-size:0.9rem; margin-top:0.5rem;">${fb.comment}</p>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>
</body>
</html>
