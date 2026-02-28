<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="java.util.List" %>
<%@ page import="entity.Product" %>
<%@ page import="entity.User" %>
<%@ page import="enums.Role" %>

<%
    User user = (User) session.getAttribute("loggedUser");

    if(user == null || user.getRole() != Role.VENDOR){
        response.sendRedirect("accessDenied.jsp");
        return;
    }

    List<Product> products = (List<Product>) request.getAttribute("products");

    int totalProducts = 0;
    int outOfStock = 0;

    if(products != null){
        totalProducts = products.size();
        for(Product p : products){
            if(p.getStock() == 0) outOfStock++;
        }
    }

    int inStock = totalProducts - outOfStock;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>My Products - Vendor Panel</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>

:root {
    --bg:       #07090f;
    --card:     rgba(255,255,255,0.04);
    --border:   rgba(255,255,255,0.08);
    --violet:   #7c3aed;
    --violet2:  #a855f7;
    --cyan:     #06b6d4;
    --rose:     #f43f5e;
    --amber:    #f59e0b;
    --green:    #10b981;
    --text:     #f1f5f9;
    --muted:    rgba(255,255,255,0.4);
}

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

body {
    font-family: 'DM Sans', sans-serif;
    background: var(--bg);
    color: var(--text);
    min-height: 100vh;
}

/* ── Background ── */
.bg-layer {
    position: fixed; inset: 0; z-index: 0; overflow: hidden; pointer-events: none;
}
.orb {
    position: absolute; border-radius: 50%; filter: blur(90px); opacity: 0.25;
    animation: drift ease-in-out infinite alternate;
}
.orb-1 { width:600px;height:600px; background:radial-gradient(circle,#7c3aed,transparent); top:-200px;left:-150px; animation-duration:16s; }
.orb-2 { width:400px;height:400px; background:radial-gradient(circle,#06b6d4,transparent); bottom:-100px;right:-100px; animation-duration:12s; animation-delay:-5s; }
.orb-3 { width:300px;height:300px; background:radial-gradient(circle,#f43f5e,transparent); top:40%;right:25%; animation-duration:10s; animation-delay:-3s; }

@keyframes drift {
    from { transform: translate(0,0) scale(1); }
    to   { transform: translate(30px,25px) scale(1.08); }
}

.bg-layer::after {
    content:'';
    position:absolute;inset:0;
    background-image:
        linear-gradient(rgba(255,255,255,0.015) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,0.015) 1px, transparent 1px);
    background-size: 50px 50px;
}

/* ── Navbar ── */
.navbar {
    position: relative; z-index: 100;
    display: flex; align-items: center; justify-content: space-between;
    padding: 0 40px;
    height: 64px;
    background: rgba(255,255,255,0.03);
    border-bottom: 1px solid var(--border);
    backdrop-filter: blur(20px);
}

.nav-brand {
    display: flex; align-items: center; gap: 10px;
    font-family: 'Syne', sans-serif;
    font-size: 18px; font-weight: 800;
    color: var(--text);
}

.nav-brand-icon {
    width: 34px; height: 34px; border-radius: 10px;
    background: linear-gradient(135deg, var(--violet), var(--cyan));
    display: flex; align-items: center; justify-content: center;
}

.nav-brand-icon svg {
    width: 18px; height: 18px; fill: none;
    stroke: white; stroke-width: 2;
    stroke-linecap: round; stroke-linejoin: round;
}

.nav-link {
    display: flex; align-items: center; gap: 6px;
    text-decoration: none;
    font-size: 13px; font-weight: 500;
    color: var(--muted);
    padding: 8px 16px;
    border-radius: 10px;
    border: 1px solid transparent;
    transition: all 0.2s ease;
}

.nav-link:hover {
    color: var(--text);
    background: rgba(255,255,255,0.06);
    border-color: var(--border);
}

.nav-link svg {
    width: 14px; height: 14px; fill: none;
    stroke: currentColor; stroke-width: 2;
    stroke-linecap: round; stroke-linejoin: round;
}

/* ── Page container ── */
.container {
    position: relative; z-index: 10;
    max-width: 1200px;
    margin: 0 auto;
    padding: 40px 30px 60px;
}

/* ── Page header ── */
.page-header {
    margin-bottom: 36px;
    animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) both;
}

.page-header-top {
    display: flex; align-items: center; justify-content: space-between;
    flex-wrap: wrap; gap: 16px;
}

.page-title {
    font-family: 'Syne', sans-serif;
    font-size: 32px; font-weight: 800;
    background: linear-gradient(135deg, #fff 0%, #a78bfa 60%, var(--cyan) 100%);
    -webkit-background-clip: text; -webkit-text-fill-color: transparent;
    background-clip: text;
}

.page-subtitle {
    font-size: 14px; color: var(--muted);
    margin-top: 4px; font-weight: 300;
}

.btn-add {
    display: inline-flex; align-items: center; gap: 8px;
    padding: 11px 22px;
    border-radius: 14px;
    background: linear-gradient(135deg, var(--violet), var(--violet2));
    color: white;
    text-decoration: none;
    font-size: 13px; font-weight: 600;
    box-shadow: 0 6px 20px rgba(124,58,237,0.35);
    transition: transform 0.2s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.2s;
}

.btn-add:hover {
    transform: translateY(-3px) scale(1.03);
    box-shadow: 0 12px 32px rgba(124,58,237,0.5);
}

.btn-add svg {
    width: 15px; height: 15px; fill: none;
    stroke: currentColor; stroke-width: 2.5;
    stroke-linecap: round; stroke-linejoin: round;
}

/* ── Stats row ── */
.stats {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 16px;
    margin-bottom: 36px;
    animation: fadeUp 0.6s 0.08s cubic-bezier(0.16,1,0.3,1) both;
}

.stat-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 18px;
    padding: 20px 22px;
    backdrop-filter: blur(16px);
    display: flex; align-items: center; gap: 16px;
    transition: transform 0.2s, box-shadow 0.2s;
}

.stat-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 30px rgba(0,0,0,0.3);
}

.stat-icon {
    width: 44px; height: 44px; border-radius: 12px;
    display: flex; align-items: center; justify-content: center;
    flex-shrink: 0;
}

.stat-icon svg {
    width: 20px; height: 20px; fill: none;
    stroke: currentColor; stroke-width: 2;
    stroke-linecap: round; stroke-linejoin: round;
}

.stat-icon.total  { background: rgba(124,58,237,0.18); color: var(--violet2); }
.stat-icon.active { background: rgba(16,185,129,0.18); color: var(--green); }
.stat-icon.empty  { background: rgba(244,63,94,0.18);  color: var(--rose); }

.stat-info { display: flex; flex-direction: column; gap: 2px; }

.stat-value {
    font-family: 'Syne', sans-serif;
    font-size: 26px; font-weight: 800;
    color: var(--text);
    line-height: 1;
}

.stat-label {
    font-size: 12px; color: var(--muted);
    font-weight: 400; text-transform: uppercase; letter-spacing: 0.8px;
}

/* ── Product Grid ── */
.product-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
    gap: 20px;
}

/* ── Product Card ── */
.product-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 20px;
    padding: 22px;
    display: flex; flex-direction: column; gap: 16px;
    backdrop-filter: blur(16px);
    transition: transform 0.25s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.25s, border-color 0.25s;
    animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) both;
    position: relative; overflow: hidden;
}

.product-card::before {
    content: '';
    position: absolute; top: 0; left: 0; right: 0;
    height: 2px;
    background: linear-gradient(90deg, var(--violet), var(--cyan));
    opacity: 0;
    transition: opacity 0.3s;
}

.product-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 20px 50px rgba(0,0,0,0.4), 0 0 0 1px rgba(124,58,237,0.2);
    border-color: rgba(124,58,237,0.25);
}

.product-card:hover::before { opacity: 1; }

/* Shimmer */
.product-card::after {
    content: '';
    position: absolute; top: 0; left: -100%; width: 50%; height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.03), transparent);
    transition: left 0.6s ease;
}
.product-card:hover::after { left: 150%; }

.card-top-row {
    display: flex; justify-content: space-between; align-items: flex-start;
}

.product-name {
    font-family: 'Syne', sans-serif;
    font-size: 16px; font-weight: 700;
    color: var(--text);
    line-height: 1.3;
    flex: 1; padding-right: 10px;
}

.stock-badge {
    flex-shrink: 0;
    padding: 4px 10px;
    border-radius: 50px;
    font-size: 11px; font-weight: 600;
    letter-spacing: 0.5px;
}

.stock-badge.in  { background: rgba(16,185,129,0.15); color: #34d399; border: 1px solid rgba(16,185,129,0.25); }
.stock-badge.out { background: rgba(244,63,94,0.15);  color: #fb7185; border: 1px solid rgba(244,63,94,0.25); }

.price-row {
    display: flex; align-items: baseline; gap: 4px;
}

.price-symbol { font-size: 14px; color: var(--muted); font-weight: 400; }

.price-value {
    font-family: 'Syne', sans-serif;
    font-size: 22px; font-weight: 800;
    background: linear-gradient(135deg, var(--amber), #fb923c);
    -webkit-background-clip: text; -webkit-text-fill-color: transparent;
    background-clip: text;
}

.stock-row {
    display: flex; align-items: center; gap: 8px;
}

.stock-bar-wrap {
    flex: 1; height: 4px; background: rgba(255,255,255,0.08); border-radius: 99px; overflow: hidden;
}

.stock-bar {
    height: 100%; border-radius: 99px;
    background: linear-gradient(90deg, var(--green), var(--cyan));
    transition: width 0.6s ease;
}

.stock-bar.low { background: linear-gradient(90deg, var(--rose), var(--amber)); }

.stock-text {
    font-size: 12px; color: var(--muted); white-space: nowrap; font-weight: 500;
}

/* ── Card actions ── */
.card-actions {
    display: flex; gap: 8px; margin-top: auto;
}

.btn-action {
    flex: 1; padding: 10px;
    border-radius: 12px;
    font-size: 12px; font-weight: 600;
    font-family: 'DM Sans', sans-serif;
    text-decoration: none; text-align: center;
    display: flex; align-items: center; justify-content: center; gap: 5px;
    border: none; cursor: pointer;
    transition: transform 0.2s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.2s;
}

.btn-action svg {
    width: 13px; height: 13px; fill: none;
    stroke: currentColor; stroke-width: 2.2;
    stroke-linecap: round; stroke-linejoin: round;
}

.btn-update {
    background: rgba(124,58,237,0.15);
    color: var(--violet2);
    border: 1px solid rgba(124,58,237,0.25);
}

.btn-update:hover {
    background: rgba(124,58,237,0.28);
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(124,58,237,0.3);
}

.btn-delete {
    background: rgba(244,63,94,0.12);
    color: #fb7185;
    border: 1px solid rgba(244,63,94,0.2);
}

.btn-delete:hover {
    background: rgba(244,63,94,0.25);
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(244,63,94,0.3);
}

/* ── Empty state ── */
.empty-state {
    grid-column: 1 / -1;
    text-align: center;
    padding: 80px 20px;
    animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) both;
}

.empty-icon {
    width: 70px; height: 70px; border-radius: 20px;
    background: rgba(124,58,237,0.1);
    border: 1px solid rgba(124,58,237,0.2);
    display: flex; align-items: center; justify-content: center;
    margin: 0 auto 20px;
}

.empty-icon svg {
    width: 30px; height: 30px; fill: none;
    stroke: var(--violet2); stroke-width: 1.5;
    stroke-linecap: round; stroke-linejoin: round;
}

.empty-title {
    font-family: 'Syne', sans-serif;
    font-size: 20px; font-weight: 700;
    color: var(--text); margin-bottom: 8px;
}

.empty-sub {
    font-size: 14px; color: var(--muted); font-weight: 300;
}

/* ── Animation ── */
@keyframes fadeUp {
    from { opacity:0; transform: translateY(24px); }
    to   { opacity:1; transform: translateY(0); }
}

</style>
</head>

<body>

<div class="bg-layer">
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <div class="orb orb-3"></div>
</div>

<!-- Navbar -->
<nav class="navbar">
    <div class="nav-brand">
        <div class="nav-brand-icon">
            <svg viewBox="0 0 24 24"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>
        </div>
        Vendor Panel
    </div>
    <a class="nav-link" href="vendorHome.jsp">
        <svg viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
        Dashboard
    </a>
</nav>

<!-- Main -->
<div class="container">

    <!-- Page Header -->
    <div class="page-header">
        <div class="page-header-top">
            <div>
                <h1 class="page-title">My Products</h1>
                <p class="page-subtitle">Manage and track your entire product catalogue</p>
            </div>
            <a href="addProduct.jsp" class="btn-add">
                <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                Add Product
            </a>
        </div>
    </div>

    <!-- Stats -->
    <div class="stats">
        <div class="stat-card">
            <div class="stat-icon total">
                <svg viewBox="0 0 24 24"><rect x="2" y="3" width="20" height="14" rx="2"/><line x1="8" y1="21" x2="16" y2="21"/><line x1="12" y1="17" x2="12" y2="21"/></svg>
            </div>
            <div class="stat-info">
                <span class="stat-value"><%= totalProducts %></span>
                <span class="stat-label">Total Products</span>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon active">
                <svg viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg>
            </div>
            <div class="stat-info">
                <span class="stat-value"><%= inStock %></span>
                <span class="stat-label">In Stock</span>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon empty">
                <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
            </div>
            <div class="stat-info">
                <span class="stat-value"><%= outOfStock %></span>
                <span class="stat-label">Out of Stock</span>
            </div>
        </div>
    </div>

    <!-- Product Grid -->
    <div class="product-grid">

<%
if(products != null && !products.isEmpty()){
    int cardDelay = 0;
    for(Product p : products){
        int stockPct = Math.min(p.getStock() * 5, 100);
        boolean isLow = p.getStock() > 0 && p.getStock() <= 5;
%>

        <div class="product-card" style="animation-delay: <%= cardDelay %>ms">

            <div class="card-top-row">
                <div class="product-name"><%= p.getName() %></div>
                <% if(p.getStock() > 0){ %>
                    <span class="stock-badge in">In Stock</span>
                <% } else { %>
                    <span class="stock-badge out">Out of Stock</span>
                <% } %>
            </div>

            <div class="price-row">
                <span class="price-symbol">&#8377;</span>
                <span class="price-value"><%= p.getPrice() %></span>
            </div>

            <div class="stock-row">
                <div class="stock-bar-wrap">
                    <div class="stock-bar <%= isLow ? "low" : "" %>" style="width:<%= stockPct %>%"></div>
                </div>
                <span class="stock-text">
                    <% if(p.getStock() > 0){ %>Qty: <%= p.getStock() %><% } else { %>Empty<% } %>
                </span>
            </div>

            <div class="card-actions">
                <a class="btn-action btn-update" href="updateProduct?id=<%= p.getId() %>">
                    <svg viewBox="0 0 24 24"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>
                    Update
                </a>
                <a class="btn-action btn-delete" href="deleteProduct?id=<%= p.getId() %>"
                   onclick="return confirm('Delete this product?')">
                    <svg viewBox="0 0 24 24"><polyline points="3 6 5 6 21 6"/><path d="M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/><path d="M10 11v6"/><path d="M14 11v6"/><path d="M9 6V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/></svg>
                    Delete
                </a>
            </div>

        </div>

<% cardDelay += 60; } } else { %>

        <div class="empty-state">
            <div class="empty-icon">
                <svg viewBox="0 0 24 24"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
            </div>
            <div class="empty-title">No products yet</div>
            <div class="empty-sub">Start by adding your first product to the catalogue</div>
        </div>

<% } %>

    </div>
</div>

</body>
</html>
