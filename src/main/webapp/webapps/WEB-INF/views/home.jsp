<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Home — AMZ_437</title>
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
                </c:otherwise>
            </c:choose>
        </nav>
    </header>

    <div class="subnav">
        <div class="subnav-links">
            <a href="${pageContext.request.contextPath}/home">All</a>
            <a href="${pageContext.request.contextPath}/home?category=Electronics">Electronics</a>
            <a href="${pageContext.request.contextPath}/home?category=Accessories">Accessories</a>
            <a href="${pageContext.request.contextPath}/demo">Demo</a>
        </div>
        <div>
            <c:if test="${not empty sessionScope.loggedCustomer}">
                Logged in: <strong>${sessionScope.loggedCustomer.email}</strong>
            </c:if>
        </div>
    </div>

    <main class="page-container">
        <c:if test="${not empty message}">
            <div class="alert alert-success">${message}</div>
        </c:if>

        <div class="section-header">
            <h2>Products</h2>
            <a href="${pageContext.request.contextPath}/cart" class="link">Go to Cart &rarr;</a>
        </div>

        <c:choose>
            <c:when test="${not empty products}">
                <div class="product-grid">
                    <c:forEach var="item" items="${products}">
                        <article class="product-card">
                            <div>
                                <div class="product-thumb">
                                    <img src="${pageContext.request.contextPath}/images/${empty item.imageUrl ? 'sample.png' : item.imageUrl}"
                                         alt="${item.name}"
                                         onerror="this.style.display='none'" />
                                </div>
                                <div class="product-category"><c:out value="${empty item.category ? 'General' : item.category}" /></div>
                                <h3 class="product-title">${item.name}</h3>
                                <p class="product-desc"><c:out value="${empty item.description ? 'Available product in catalog.' : item.description}" /></p>
                            </div>
                            <div>
                                <div class="product-price">&#8377;${item.price}</div>
                                <div class="product-stock">In Stock</div>
                                <a href="${pageContext.request.contextPath}/cart/add/${item.id}" class="btn btn-orange btn-block">Add to Cart</a>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="card">
                    <h3>No products available</h3>
                    <p class="card-subtitle">Add products in MySQL (<code>db_amz_437</code>) or pass <code>products</code> from your controller.</p>
                    <a href="${pageContext.request.contextPath}/demo" class="btn btn-gold">Open Demo</a>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <footer class="footer">AMZ_437 &bull; Spring Boot &amp; JSP Storefront</footer>
</body>
</html>