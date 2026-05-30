<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Error – Brew & Bliss</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { background: linear-gradient(135deg, #3E1C00, #6B3A2A); min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .error-box { background: #fff; border-radius: 16px; padding: 3rem; text-align: center; max-width: 500px; }
        .error-box h1 { font-size: 5rem; color: #F5A623; }
        .error-box h2 { color: #3E1C00; margin-bottom: 1rem; }
        .error-box p { color: #7A5C4A; margin-bottom: 1.5rem; }
    </style>
</head>
<body>
    <div class="error-box">
        <h1>☕</h1>
        <h2>Oops! Something went wrong</h2>
        <p>${error != null ? error : "We spilled the coffee. Please try again."}</p>
        <a href="${pageContext.request.contextPath}/" class="btn btn-primary">Go Home</a>
    </div>
</body>
</html>
