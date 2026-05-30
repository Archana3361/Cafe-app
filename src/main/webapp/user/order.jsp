<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("user") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .order-layout { display: grid; grid-template-columns: 1fr 320px; gap: 2rem; }
        .menu-item-row { display: flex; align-items: center; gap: 1rem; padding: 1rem; border-bottom: 1px solid #f0e6dc; }
        .menu-item-row img { width: 80px; height: 80px; object-fit: cover; border-radius: 10px; }
        .menu-item-info { flex: 1; }
        .menu-item-info h4 { color: #3E1C00; font-size: 1rem; }
        .menu-item-info p { color: #7A5C4A; font-size: 0.82rem; }
        .menu-item-price { font-weight: 700; color: #F5A623; font-size: 1.05rem; min-width: 60px; text-align: right; }
        @media(max-width:768px) { .order-layout { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/includes/user-nav.jsp"/>
<div class="user-layout">
    <jsp:include page="/WEB-INF/includes/user-sidebar.jsp"/>
    <div class="user-content">
        <div class="page-header">
            <h1>🛒 Place an Order</h1>
            <p>Select items and quantities</p>
        </div>

        <c:if test="${param.error == 'empty'}"><div class="alert alert-error">Please select at least one item.</div></c:if>

        <form action="${pageContext.request.contextPath}/order" method="post" id="orderForm">
            <input type="hidden" name="action" value="place">
            <div class="order-layout">
                <!-- Menu Items -->
                <div>
                    <!-- Category Tabs -->
                    <div class="category-tabs" id="catTabs">
                        <button type="button" class="category-tab active" onclick="filterCat('all', this)">All</button>
                        <button type="button" class="category-tab" onclick="filterCat('Coffee', this)">☕ Coffee</button>
                        <button type="button" class="category-tab" onclick="filterCat('Bakery', this)">🥐 Bakery</button>
                        <button type="button" class="category-tab" onclick="filterCat('Food', this)">🍽️ Food</button>
                        <button type="button" class="category-tab" onclick="filterCat('Dessert', this)">🍰 Dessert</button>
                    </div>

                    <div class="table-container">
                        <c:forEach var="item" items="${menuItems}">
                            <div class="menu-item-row" data-cat="${item.category}">
                                <img src="${item.imageUrl}" alt="${item.name}">
                                <div class="menu-item-info">
                                    <h4>${item.name}</h4>
                                    <p>${item.description}</p>
                                    <span style="background:#f0e6dc; color:#6B3A2A; padding:0.15rem 0.5rem; border-radius:10px; font-size:0.75rem;">${item.category}</span>
                                </div>
                                <div class="menu-item-price">₹${item.price}</div>
                                <div class="qty-input">
                                    <input type="hidden" name="itemId" value="${item.id}">
                                    <button type="button" onclick="changeQty(this, -1)">−</button>
                                    <input type="number" name="quantity" value="0" min="0" max="20" class="qty-field" onchange="updateSummary()">
                                    <button type="button" onclick="changeQty(this, 1)">+</button>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <div class="form-group" style="margin-top:1.5rem;">
                        <label>Special Instructions</label>
                        <textarea name="instructions" placeholder="Any allergies, preferences or special requests..."></textarea>
                    </div>
                </div>

                <!-- Order Summary -->
                <div>
                    <div class="order-summary">
                        <h3>🧾 Order Summary</h3>
                        <div id="summaryItems"><p style="color:#FDD87A; font-size:0.9rem;">No items selected yet</p></div>
                        <div class="summary-total">
                            <span>Total</span>
                            <span id="totalAmount">₹0.00</span>
                        </div>
                        <button type="submit" class="btn btn-primary" style="width:100%; margin-top:1.2rem; padding:0.8rem; font-size:1rem;">
                            Place Order →
                        </button>
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>

<script>
    // Build price map from JSP
    const prices = {};
    const names = {};
    <c:forEach var="item" items="${menuItems}">
    prices[${item.id}] = ${item.price};
    names[${item.id}] = '${item.name}';
    </c:forEach>

    function changeQty(btn, delta) {
        const input = btn.parentElement.querySelector('.qty-field');
        let val = parseInt(input.value) + delta;
        input.value = Math.max(0, Math.min(20, val));
        updateSummary();
    }

    function updateSummary() {
        const rows = document.querySelectorAll('.menu-item-row');
        let total = 0;
        let html = '';
        rows.forEach(row => {
            const itemId = row.querySelector('input[name="itemId"]').value;
            const qty = parseInt(row.querySelector('.qty-field').value);
            if (qty > 0) {
                const subtotal = prices[itemId] * qty;
                total += subtotal;
                html += `<div class="summary-item"><span>${names[itemId]} x${qty}</span><span>₹${subtotal.toFixed(2)}</span></div>`;
            }
        });
        document.getElementById('summaryItems').innerHTML = html || '<p style="color:#FDD87A; font-size:0.9rem;">No items selected yet</p>';
        document.getElementById('totalAmount').textContent = '₹' + total.toFixed(2);
    }

    function filterCat(cat, btn) {
        document.querySelectorAll('.category-tab').forEach(t => t.classList.remove('active'));
        btn.classList.add('active');
        document.querySelectorAll('.menu-item-row').forEach(row => {
            row.style.display = (cat === 'all' || row.dataset.cat === cat) ? 'flex' : 'none';
        });
    }
</script>
</body>
</html>
