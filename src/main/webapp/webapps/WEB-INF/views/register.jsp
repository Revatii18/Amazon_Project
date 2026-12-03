<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Register — AMZ_437</title>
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
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-error">${errorMessage}</div>
            </c:if>

            <div class="card">
                <h2>Create account</h2>
                <p class="card-subtitle">Register as a new AMZ_437 customer</p>

                <form action="${pageContext.request.contextPath}/register" method="post">
                    <div class="form-group">
                        <label for="name">Full Name</label>
                        <input id="name" type="text" name="name" class="form-control" required />
                    </div>
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input id="email" type="email" name="email" class="form-control" required />
                    </div>
                    <div class="form-group">
                        <label for="password">Password</label>
                        <input id="password" type="password" name="password" class="form-control" minlength="4" required />
                    </div>
                    <button type="submit" class="btn btn-gold btn-block">Register</button>
                </form>

                <p class="auth-footer-note">
                    Already registered? <a href="${pageContext.request.contextPath}/login" class="link">Sign in</a>
                </p>
            </div>
        </div>
    </main>

    <footer class="footer">AMZ_437 &bull; Spring Boot &amp; JSP Storefront</footer>
</body>
</html>
