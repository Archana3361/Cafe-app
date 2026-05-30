<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { background: linear-gradient(135deg, #3E1C00 0%, #6B3A2A 50%, #A0522D 100%); min-height: 100vh; display: flex; flex-direction: column; }
        .reg-wrap { flex: 1; display: flex; align-items: center; justify-content: center; padding: 2rem; }
        .form-container { width: 100%; max-width: 480px; }
        .cafe-logo { text-align: center; margin-bottom: 1.5rem; }
        .cafe-logo h1 { color: #F5A623; font-size: 2.2rem; font-weight: 800; }
        .cafe-logo p { color: #FDD87A; font-size: 0.9rem; }
    </style>
</head>
<body>
<div class="reg-wrap">
    <div class="form-container">
        <div class="cafe-logo">
            <h1>☕ Brew &amp; Bliss</h1>
            <p>Create your account</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/auth" method="post">
            <input type="hidden" name="action" value="register">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" placeholder="John Doe" required>
            </div>
            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="you@example.com" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Min 6 characters" minlength="6" required>
            </div>
            <div class="form-group">
                <label>Phone Number</label>
                <input type="tel" name="phone" placeholder="+91 9876543210">
            </div>
            <div class="form-group">
                <label>Address</label>
                <textarea name="address" placeholder="Your delivery address..."></textarea>
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%; padding:0.8rem; font-size:1rem;">Create Account</button>
        </form>

        <div style="text-align:center; margin-top:1rem; font-size:0.9rem; color:#7A5C4A;">
            Already have an account? <a href="${pageContext.request.contextPath}/login.jsp" style="color:#A0522D; font-weight:700;">Login</a>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>
</body>
</html>
