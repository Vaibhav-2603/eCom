<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Product" %>
<%@ page import="entity.User" %>
<%@ page import="enums.Role" %>

<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    String category = (String) request.getAttribute("categoryName");
    User user = (User) session.getAttribute("loggedUser");
%>

<!DOCTYPE html>
<html>
<head>
<title><%= category %> Products - MyStore</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
body { font-family: 'DM Sans', sans-serif; background: #f1f5f9; color: #0f172a; }

.navbar {
    background: linear-gradient(90deg, #0f172a, #1e293b);
    padding: 0 48px; height: 64px;
    display: flex; align-items: center; justify-content: space-between;
    box-shadow: 0 4px 20px rgba(15,23,42,0.3);
}
.nav-logo { font-family: 'Syne', sans-serif; font-size: 20px; font-weight: 800; background: linear-gradient(90deg,#38bdf8,#6366f1); -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text; text-decoration:none; }
.nav-back { text-decoration: none; color: #94a3b8; font-size: 13px; font-weight: 500; padding: 8px 16px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.1); transition: all 0.2s; }
.nav-back:hover { color: #38bdf8; border-color: rgba(56,189,248,0.3); }

.hero {
    background: linear-gradient(135deg, #0f172a, #1e293b);
    padding: 48px 60px;
    text-align: center;
}
.hero h1 { font-family: 'Syne', sans-serif; font-size: 36px; font-weight: 800; color: white; }
.hero h1 span { background: linear-gradient(90deg,#38bdf8,#6366f1); -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text; }
.hero p { color: #94a3b8; font-size: 14px; margin-top: 8px; font-weight: 300; }

.page { max-width: 1300px; margin: 0 auto; padding: 40px 48px 80px; }

.product-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
    gap: 22px;
}

.product-card {
    background: white;
    border-radius: 20px;
    border: 1px solid #e2e8f0;
    box-shadow: 0 2px 12px rgba(15,23,42,0.07);
    overflow: hidden;
    transition: transform 0.25s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.25s;
    display: flex; flex-direction: column;
}
.product-card:hover { transform: translateY(-7px); box-shadow: 0 20px 40px rgba(15,23,42,0.12); border-color: #c7d2fe; }

.card-img { height: 170px; overflow: hidden; }
.card-img img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.5s ease; }
.product-card:hover .card-img img { transform: scale(1.07); }
.card-stripe { height: 3px; background: linear-gradient(90deg, #38bdf8, #6366f1); }

.card-body { padding: 16px 18px 20px; flex: 1; display: flex; flex-direction: column; gap: 6px; }
.product-name { font-family: 'Syne', sans-serif; font-size: 15px; font-weight: 700; color: #0f172a; text-decoration: none; transition: color 0.2s; }
.product-name:hover { color: #6366f1; }
.product-price { font-family: 'Syne', sans-serif; font-size: 20px; font-weight: 800; color: #d97706; margin-top: 4px; }
.product-stock { font-size: 12px; color: #64748b; }

.card-actions { display: flex; gap: 8px; margin-top: auto; padding-top: 12px; }
.btn-action {
    flex: 1; padding: 9px 8px;
    border-radius: 10px; font-size: 12px; font-weight: 600;
    font-family: 'DM Sans', sans-serif; text-decoration: none;
    text-align: center; display: flex; align-items: center;
    justify-content: center; gap: 5px; cursor: pointer; border: none;
    transition: transform 0.2s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.2s;
}
.btn-action:hover { transform: translateY(-2px) scale(1.04); }
.btn-detail { background: #eff6ff; color: #1d4ed8; border: 1px solid #bfdbfe; }
.btn-cart { background: linear-gradient(135deg,#6366f1,#38bdf8); color: white; border: none; box-shadow: 0 2px 8px rgba(99,102,241,0.25); }
.btn-cart:hover { box-shadow: 0 6px 20px rgba(99,102,241,0.4); }
.btn-login { background: #f1f5f9; color: #64748b; border: 1px solid #e2e8f0; }

.empty-state { grid-column: 1/-1; text-align: center; padding: 80px 20px; color: #64748b; }
</style>
</head>

<body>

<nav class="navbar">
    <a class="nav-logo" href="index.jsp">🛒 MyStore</a>
    <a class="nav-back" href="index.jsp">← Back to Home</a>
</nav>

<div class="hero">
    <h1><span><%= category.substring(0,1).toUpperCase() + category.substring(1) %></span> Products</h1>
    <p><%= products != null ? products.size() : 0 %> products found in this category</p>
</div>

<div class="page">
    <div class="product-grid">

    <% if(products != null && !products.isEmpty()){
           for(Product p : products){ %>

        <div class="product-card">
            <div class="card-img">
                <a href="productDetail?id=<%= p.getId() %>">
                    <img src="<%= p.getImageUrl() != null && !p.getImageUrl().isEmpty() ? p.getImageUrl() : "https://picsum.photos/seed/" + p.getId() + "/400/250" %>"
                         alt="<%= p.getName() %>">
                </a>
            </div>
            <div class="card-stripe"></div>
            <div class="card-body">
                <a href="productDetail?id=<%= p.getId() %>" class="product-name"><%= p.getName() %></a>
                <div class="product-price">₹ <%= p.getPrice() %></div>
                <div class="product-stock">Stock: <%= p.getStock() %></div>

                <div class="card-actions">
                    <a class="btn-action btn-detail" href="productDetail?id=<%= p.getId() %>">👁 Details</a>
                    <% if(user != null && user.getRole() == Role.USER){ %>
                        <a class="btn-action btn-cart" href="addToCart?id=<%= p.getId() %>">🛒 Add to Cart</a>
                    <% } else if(user == null){ %>
                        <a class="btn-action btn-login" href="login.jsp">Login to Buy</a>
                    <% } %>
                </div>
            </div>
        </div>

    <% } } else { %>
        <div class="empty-state">
            <div style="font-size:48px;">📦</div>
            <p style="font-size:18px;margin-top:12px;">No products found in this category.</p>
        </div>
    <% } %>

    </div>
</div>

</body>
</html>
