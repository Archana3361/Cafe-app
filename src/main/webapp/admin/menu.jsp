<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null || !"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    if (request.getAttribute("menuItems") == null) {
        com.cafe.dao.MenuDAO menuDAO = new com.cafe.dao.MenuDAO();
        request.setAttribute("menuItems", menuDAO.getAllItems());
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Menu Management – Admin</title>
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
                <h1>🍽️ Menu Management</h1>
                <p>Add, edit or remove menu items</p>
            </div>
            <button class="btn btn-primary" onclick="openModal()">+ Add Item</button>
        </div>

        <div class="table-container">
            <table>
                <thead>
                    <tr><th>Image</th><th>Name</th><th>Category</th><th>Price</th><th>Available</th><th>Actions</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${menuItems}">
                        <tr>
                            <td><img src="${item.imageUrl}" alt="${item.name}" style="width:60px; height:50px; object-fit:cover; border-radius:8px;"></td>
                            <td>
                                <strong>${item.name}</strong>
                                <div style="font-size:0.8rem; color:#7A5C4A;">${item.description}</div>
                            </td>
                            <td><span style="background:#f0e6dc; color:#6B3A2A; padding:0.2rem 0.6rem; border-radius:10px; font-size:0.78rem;">${item.category}</span></td>
                            <td><strong style="color:#F5A623;">₹${item.price}</strong></td>
                            <td>
                                <c:choose>
                                    <c:when test="${item.available}"><span class="badge badge-ok">Yes</span></c:when>
                                    <c:otherwise><span class="badge badge-cancelled">No</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <button class="btn btn-secondary btn-sm" onclick="editItem(${item.id},'${item.name}','${item.description}',${item.price},'${item.category}','${item.imageUrl}',${item.available})">Edit</button>
                                <a href="${pageContext.request.contextPath}/menu?action=delete&id=${item.id}"
                                   class="btn btn-danger btn-sm"
                                   onclick="return confirm('Delete ${item.name}?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026 – Admin Panel</p></footer>

<!-- Add/Edit Modal -->
<div class="modal-overlay" id="menuModal">
    <div class="modal">
        <h3 id="modalTitle">Add Menu Item</h3>
        <form action="${pageContext.request.contextPath}/menu" method="post">
            <input type="hidden" name="id" id="itemId">
            <div class="form-group">
                <label>Item Name</label>
                <input type="text" name="name" id="itemName" required>
            </div>
            <div class="form-group">
                <label>Description</label>
                <textarea name="description" id="itemDesc"></textarea>
            </div>
            <div class="form-group">
                <label>Price (₹)</label>
                <input type="number" name="price" id="itemPrice" step="0.01" min="0" required>
            </div>
            <div class="form-group">
                <label>Category</label>
                <select name="category" id="itemCat">
                    <option value="Coffee">Coffee</option>
                    <option value="Bakery">Bakery</option>
                    <option value="Food">Food</option>
                    <option value="Dessert">Dessert</option>
                    <option value="Beverages">Beverages</option>
                </select>
            </div>
            <div class="form-group">
                <label>Image URL</label>
                <input type="url" name="imageUrl" id="itemImg" placeholder="https://...">
            </div>
            <div class="form-group" style="display:flex; align-items:center; gap:0.5rem;">
                <input type="checkbox" name="available" id="itemAvail" checked style="width:auto;">
                <label for="itemAvail" style="margin:0;">Available</label>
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
        document.getElementById('modalTitle').textContent = 'Add Menu Item';
        document.getElementById('itemId').value = '';
        document.getElementById('itemName').value = '';
        document.getElementById('itemDesc').value = '';
        document.getElementById('itemPrice').value = '';
        document.getElementById('itemImg').value = '';
        document.getElementById('itemAvail').checked = true;
        document.getElementById('menuModal').classList.add('open');
    }
    function editItem(id, name, desc, price, cat, img, avail) {
        document.getElementById('modalTitle').textContent = 'Edit Menu Item';
        document.getElementById('itemId').value = id;
        document.getElementById('itemName').value = name;
        document.getElementById('itemDesc').value = desc;
        document.getElementById('itemPrice').value = price;
        document.getElementById('itemCat').value = cat;
        document.getElementById('itemImg').value = img;
        document.getElementById('itemAvail').checked = avail;
        document.getElementById('menuModal').classList.add('open');
    }
    function closeModal() {
        document.getElementById('menuModal').classList.remove('open');
    }
    document.getElementById('menuModal').addEventListener('click', function(e) {
        if (e.target === this) closeModal();
    });
</script>
</body>
</html>
