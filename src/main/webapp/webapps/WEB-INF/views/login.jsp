<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sign In — AMZ_437</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/webapps/css/style.css" />
</head>
<body>
    <header class="topbar">
        <a href="${pageContext.request.contextPath}/" class="brand">amazon<span>.437</span></a>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/">Index</a>
            <a href="${pageContext.request.contextPath}/home">Home</a>
            <a href="${pageContext.request.contextPath}/cart">
                Cart <span class="cart-badge"><c:out value="${empty sessionScope.cartCount ? 0 : sessionScope.cartCount}" /></span>
            </a>
            <a href="${pageContext.request.contextPath}/register">Register</a>
        </nav>
    </header>

    <main class="page-container">
        <div class="auth-wrapper">
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success">${successMessage}</div>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-error">${errorMessage}</div>
            </c:if>

            <div class="card">
                <div class="auth-header">
                    <h2>Sign in</h2>
                    <p class="card-subtitle">Access your AMZ_437 customer account and cart</p>
                </div>

                <form action="${pageContext.request.contextPath}/login" method="post" class="auth-form">
                    <div class="form-group">
                        <label for="email">Email address</label>
                        <input id="email"
                               type="email"
                               name="email"
                               value="${param.email}"
                               placeholder="you@example.com"
                               class="form-control"
                               required
                               autofocus />
                    </div>

                    <div class="form-group">
                        <div class="label-row">
                            <label for="password">Password</label>
                            <a href="${pageContext.request.contextPath}/register" class="link small-link">Need an account?</a>
                        </div>
                        <input id="password"
                               type="password"
                               name="password"
                               placeholder="Enter your password"
                               class="form-control"
                               required />
                    </div>

                    <div class="form-options">
                        <label class="checkbox-label">
                            <input type="checkbox" name="rememberMe" />
                            <span>Keep me signed in</span>
                        </label>
                    </div>

                    <button type="submit" class="btn btn-gold btn-block">Sign In</button>
                </form>

                <div class="auth-divider">
                    <span>New to AMZ_437?</span>
                </div>

                <a href="${pageContext.request.contextPath}/register" class="btn btn-secondary btn-block">
                    Create your AMZ_437 account
                </a>
            </div>
        </div>
    </main>

    <footer class="footer">AMZ_437 &bull; Spring Boot &amp; JSP Storefront</footer>
</body>
</html>