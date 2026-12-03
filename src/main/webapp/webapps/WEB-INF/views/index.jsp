<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>AMZ_437 — Welcome</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/webapps/css/style.css" />
</head>
<body>
    <header class="topbar">
        <a href="${pageContext.request.contextPath}/" class="brand">amazon<span>.437</span></a>
        <form action="${pageContext.request.contextPath}/home" method="get" class="search-bar">
            <input type="text" name="keyword" value="${param.keyword}" placeholder="Search products..." />
            <button type="submit">Search</button>
        </form>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/">Index</a>
            <a href="${pageContext.request.contextPath}/home">Home</a>
            <a href="${pageContext.request.contextPath}/cart">
                Cart <span class="cart-badge"><c:out value="${empty sessionScope.cartCount ? 0 : sessionScope.cartCount}" /></span>
            </a>
            <c:choose>
                <c:when test="${not empty sessionScope.loggedCustomer}">
                    <a href="${pageContext.request.contextPath}/logout">Logout</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login">Login</a>
                    <a href="${pageContext.request.contextPath}/register">Register</a>
                </c:otherwise>
            </c:choose>
        </nav>
    </header>

    <div class="subnav">
        <div class="subnav-links">
            <a href="${pageContext.request.contextPath}/home">All Products</a>
            <a href="${pageContext.request.contextPath}/home?category=Electronics">Electronics</a>
            <a href="${pageContext.request.contextPath}/home?category=Accessories">Accessories</a>
            <a href="${pageContext.request.contextPath}/demo">Demo</a>
        </div>
        <div>AMZ_437 Storefront</div>
    </div>

    <main class="page-container">
        <section class="hero-banner">
            <h1>Welcome to <span>AMZ_437</span></h1>
            <p>Browse products powered by Spring Boot, Spring Data JPA, JSP, and MySQL. Sign in or create a customer account to shop and manage your cart.</p>
            <div class="hero-actions">
                <a href="${pageContext.request.contextPath}/home" class="btn btn-gold">Shop Products</a>
                <a href="${pageContext.request.contextPath}/register" class="btn btn-orange">Create Account</a>
            </div>
        </section>

        <div class="product-grid">
            <div class="card">
                <h3>Customer Sign In</h3>
                <p class="card-subtitle">Authenticate with your email and password to start shopping.</p>
                <a href="${pageContext.request.contextPath}/login" class="link">Go to Login &rarr;</a>
            </div>
            <div class="card">
                <h3>Product Catalog</h3>
                <p class="card-subtitle">Explore available products from MySQL and add items to your cart.</p>
                <a href="${pageContext.request.contextPath}/home" class="link">View Home &rarr;</a>
            </div>
            <div class="card">
                <h3>Shopping Cart</h3>
                <p class="card-subtitle">Check selected items, quantities, and total price.</p>
                <a href="${pageContext.request.contextPath}/cart" class="link">Open Cart &rarr;</a>
            </div>
        </div>
    </main>

    <footer class="footer">AMZ_437 &bull; Spring Boot &amp; JSP Storefront</footer>
</body>
</html>