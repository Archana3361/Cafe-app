<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background: linear-gradient(135deg, #3E1C00 0%, #6B3A2A 50%, #A0522D 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .wrap {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }
        .form-container { width: 100%; max-width: 420px; }
        .cafe-logo { text-align: center; margin-bottom: 1.5rem; }
        .cafe-logo h1 { color: #F5A623; font-size: 2rem; font-weight: 800; }
        .cafe-logo p  { color: #FDD87A; font-size: 0.9rem; margin-top: 0.3rem; }
        .step { display: none; }
        .step.active { display: block; }
        .back-link {
            text-align: center;
            margin-top: 1rem;
            font-size: 0.9rem;
            color: #7A5C4A;
        }
        .back-link a { color: #A0522D; font-weight: 700; text-decoration: none; }
    </style>
</head>
<body>
<div class="wrap">
    <div class="form-container">
        <div class="cafe-logo">
            <h1>☕ Brew &amp; Bliss</h1>
            <p>Reset your password</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <!-- Step 1: Enter email -->
        <div class="step ${empty param.step || param.step == '1' ? 'active' : ''}" id="step1">
            <div class="card" style="padding: 2rem;">
                <h3 style="color:#3E1C00; margin-bottom:0.5rem;">Forgot Password?</h3>
                <p style="color:#7A5C4A; font-size:0.88rem; margin-bottom:1.5rem;">
                    Enter your registered email address and we'll let you reset your password.
                </p>
                <form action="${pageContext.request.contextPath}/reset-password" method="post">
                    <input type="hidden" name="action" value="verify">
                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" name="email" placeholder="you@example.com"
                               value="${param.email}" required autofocus>
                    </div>
                    <button type="submit" class="btn btn-primary" style="width:100%; padding:0.8rem;">
                        Continue →
                    </button>
                </form>
            </div>
        </div>

        <!-- Step 2: Set new password (shown after email verified) -->
        <div class="step ${param.step == '2' ? 'active' : ''}" id="step2">
            <div class="card" style="padding: 2rem;">
                <h3 style="color:#3E1C00; margin-bottom:0.5rem;">Set New Password</h3>
                <p style="color:#7A5C4A; font-size:0.88rem; margin-bottom:1.5rem;">
                    Account found for <strong>${param.email}</strong>. Choose a new password.
                </p>
                <form action="${pageContext.request.contextPath}/reset-password" method="post">
                    <input type="hidden" name="action" value="reset">
                    <input type="hidden" name="email" value="${param.email}">
                    <div class="form-group">
                        <label>New Password</label>
                        <input type="password" name="newPassword" id="newPass"
                               placeholder="Min 6 characters" minlength="6" required>
                    </div>
                    <div class="form-group">
                        <label>Confirm New Password</label>
                        <input type="password" name="confirmPassword" id="confirmPass"
                               placeholder="Repeat password" minlength="6" required>
                    </div>
                    <div id="matchMsg" style="font-size:0.82rem; margin-bottom:0.8rem;"></div>
                    <button type="submit" class="btn btn-primary" style="width:100%; padding:0.8rem;">
                        Reset Password
                    </button>
                </form>
            </div>
        </div>

        <div class="back-link">
            <a href="${pageContext.request.contextPath}/login.jsp">← Back to Login</a>
        </div>
    </div>
</div>
<footer><p>☕ Brew &amp; Bliss Cafe &copy; 2026</p></footer>

<script>
    // Live password match check
    const np = document.getElementById('newPass');
    const cp = document.getElementById('confirmPass');
    const msg = document.getElementById('matchMsg');
    if (cp) {
        cp.addEventListener('input', function () {
            if (np.value === cp.value) {
                msg.textContent = '✅ Passwords match';
                msg.style.color = '#27ae60';
            } else {
                msg.textContent = '❌ Passwords do not match';
                msg.style.color = '#c0392b';
            }
        });
        // Prevent submit if mismatch
        cp.closest('form').addEventListener('submit', function (e) {
            if (np.value !== cp.value) {
                e.preventDefault();
                msg.textContent = '❌ Passwords do not match';
                msg.style.color = '#c0392b';
            }
        });
    }
</script>
</body>
</html>
