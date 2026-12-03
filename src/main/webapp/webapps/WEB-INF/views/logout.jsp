<%-- src/main/webapp/WEB-INF/views/logout.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Logout — AMZ_437</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/webapps/css/style.css" />
</head>
<body>
    <header class="topbar">
        <a href="${pageContext.request.contextPath}/" class="brand">amazon<span>.437</span></a>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/">Index</a>
            <a href="${pageContext.request.contextPath}/home">Home</a>
            <a href="${pageContext.request.contextPath}/login">Login</a>
        </nav>
    </header>

    <main class="page-container">
        <div class="auth-wrapper">
            <div class="card">
                <h2>Logged out</h2>
                <p class="card-subtitle">You have signed out of AMZ_437.</p>
                <a href="${pageContext.request.contextPath}/login" class="btn btn-gold btn-block">Login Again</a>
            </div>
        </div>
    </main>

    <footer class="footer">AMZ_437 &bull; Spring Boot &amp; JSP Storefront</footer>
</body>
</html>