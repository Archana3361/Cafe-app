<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null || !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    if (request.getAttribute("offers") == null) {
        com.cafe.dao.OfferDAO offerDAO = new com.cafe.dao.OfferDAO();
        request.setAttribute("offers", offerDAO.getAllOffers());
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Offers Management – Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .modal-overlay { display:none; position:fixed; inset:0; background:rgba(0,0,0,0.5); z-index:2000; align-items:center; justify-content:center; }
        .modal-overlay.open { display:flex; }
        .modal { background:#fff; border-radius:16px; padding:2rem; width:100%; max-width:500px; max-height:90vh; overflow-y:auto; }
        .modal h3 { color:#3E1C00; margin-bottom:1.5rem; font-size:1.3rem; }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/includes/admin-nav.jsp"/>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/includes/admin-sidebar.jsp"/>
    <div class="admin-content">
        <div class="page-header" style="display:flex; justify-content:space-between; align-items:center;">
            <div>
                <h1>🎁 Special Offers</h1>
                <p>Manage promotional offers and discounts</p>
            </div>
            <button class="btn btn-primary" onclick="openModal()">+ Add Offer</button>
        </div>

        <div class="grid-3">
            <c:forEach var="offer" items="${offers}">
                <div class="card">
                    <img src="${offer.imageUrl}" alt="${offer.title}" class="card-img">
                    <div class="card-body">
                        <div style="display:flex; justify-content:space-between; align-items:start; margin-bottom:0.5rem;">
                            <div class="card-title">${offer.title}</div>
                            <span style="background:#F5A623; color:#3E1C00; font-weight:800; padding:0.2rem 0.6rem; border-radius:8px; font-size:0.9rem;">${offer.discountPercent}%</span>
                        </div>
                        <div class="card-text">${offer.description}</div>
                        <div style="font-size:0.8rem; color:#7A5C4A; margin-bottom:0.8rem;">
                            📅 ${offer.validFrom} – ${offer.validTo}
                        </div>
                        <div style="margin-bottom:0.8rem;">
                            <c:choose>
                                <c:when test="${offer.active}"><span class="badge badge-ok">Active</span></c:when>
                                <c:otherwise><span class="badge badge-cancelled">Inactive</span></c:otherwise>
                            </c:choose>
                        </div>
                        <div style="display:flex; gap:0.5rem;">
                            <button class="btn btn-secondary btn-sm" onclick="editOffer(${offer.id},'${offer.title}','${offer.description}',${offer.discountPercent},'${offer.imageUrl}','${offer.validFrom}','${offer.validTo}',${offer.active})">Edit</button>
                            <a href="${pageContext.request.contextPath}/offer?action=delete&id=${offer.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Delete this offer?')">Delete</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026 – Admin Panel</p></footer>

<!-- Modal -->
<div class="modal-overlay" id="offerModal">
    <div class="modal">
        <h3 id="modalTitle">Add Special Offer</h3>
        <form action="${pageContext.request.contextPath}/offer" method="post">
            <input type="hidden" name="id" id="offerId">
            <div class="form-group">
                <label>Offer Title</label>
                <input type="text" name="title" id="offerTitle" required>
            </div>
            <div class="form-group">
                <label>Description</label>
                <textarea name="description" id="offerDesc"></textarea>
            </div>
            <div class="form-group">
                <label>Discount (%)</label>
                <input type="number" name="discountPercent" id="offerDiscount" min="1" max="100" required>
            </div>
            <div class="form-group">
                <label>Image URL</label>
                <input type="url" name="imageUrl" id="offerImg" placeholder="https://...">
            </div>
            <div class="form-group">
                <label>Valid From</label>
                <input type="date" name="validFrom" id="offerFrom" required>
            </div>
            <div class="form-group">
                <label>Valid To</label>
                <input type="date" name="validTo" id="offerTo" required>
            </div>
            <div class="form-group" style="display:flex; align-items:center; gap:0.5rem;">
                <input type="checkbox" name="active" id="offerActive" checked style="width:auto;">
                <label for="offerActive" style="margin:0;">Active</label>
            </div>
            <div style="display:flex; gap:0.8rem; margin-top:1rem;">
                <button type="submit" class="btn btn-primary">Save</button>
                <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
            </div>
        </form>
    </div>
</div>

<script>
    function openModal() {
        document.getElementById('modalTitle').textContent = 'Add Special Offer';
        document.getElementById('offerId').value = '';
        document.getElementById('offerTitle').value = '';
        document.getElementById('offerDesc').value = '';
        document.getElementById('offerDiscount').value = '';
        document.getElementById('offerImg').value = '';
        document.getElementById('offerFrom').value = '';
        document.getElementById('offerTo').value = '';
        document.getElementById('offerActive').checked = true;
        document.getElementById('offerModal').classList.add('open');
    }
    function editOffer(id, title, desc, discount, img, from, to, active) {
        document.getElementById('modalTitle').textContent = 'Edit Offer';
        document.getElementById('offerId').value = id;
        document.getElementById('offerTitle').value = title;
        document.getElementById('offerDesc').value = desc;
        document.getElementById('offerDiscount').value = discount;
        document.getElementById('offerImg').value = img;
        document.getElementById('offerFrom').value = from;
        document.getElementById('offerTo').value = to;
        document.getElementById('offerActive').checked = active;
        document.getElementById('offerModal').classList.add('open');
    }
    function closeModal() { document.getElementById('offerModal').classList.remove('open'); }
    document.getElementById('offerModal').addEventListener('click', function(e) { if (e.target === this) closeModal(); });
</script>
</body>
</html>
