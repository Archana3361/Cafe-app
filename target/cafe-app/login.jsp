<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { background: linear-gradient(135deg, #3E1C00 0%, #6B3A2A 50%, #A0522D 100%); min-height: 100vh; display: flex; flex-direction: column; }
        .login-wrap { flex: 1; display: flex; align-items: center; justify-content: center; padding: 2rem; }
        .form-container { width: 100%; max-width: 420px; }
        .cafe-logo { text-align: center; margin-bottom: 1.5rem; }
        .cafe-logo h1 { color: #F5A623; font-size: 2.2rem; font-weight: 800; }
        .cafe-logo p { color: #FDD87A; font-size: 0.9rem; }
        .divider { text-align: center; margin: 1rem 0; color: #7A5C4A; font-size: 0.85rem; }
        .register-link { text-align: center; margin-top: 1rem; font-size: 0.9rem; color: #7A5C4A; }
        .register-link a { color: #A0522D; font-weight: 700; text-decoration: none; }
    </style>
</head>
<body>
<div class="login-wrap">
    <div class="form-container">
        <div class="cafe-logo">
            <h1>☕ Brew &amp; Bliss</h1>
            <p>Sign in to your account</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/auth" method="post">
            <input type="hidden" name="action" value="login">
            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="you@example.com" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="••••••••" required>
                <div style="text-align:right; margin-top:0.4rem;">
                    <a href="${pageContext.request.contextPath}/forgot-password.jsp"
                       style="font-size:0.82rem; color:#A0522D; text-decoration:none; font-weight:600;">
                        Forgot Password?
                    </a>
                </div>
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%; padding:0.8rem; font-size:1rem;">Login</button>
        </form>

        <div class="divider">— or —</div>
        <div class="register-link">
            Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp">Sign Up Free</a>
        </div>
        <div style="text-align:center; margin-top:0.8rem;">
            <a href="${pageContext.request.contextPath}/" style="color:#7A5C4A; font-size:0.85rem;">← Back to Home</a>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>
</body>
</html>
