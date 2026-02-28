<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Product" %>
<%@ page import="entity.User" %>
<%@ page import="enums.Role" %>

<%
    User user = (User) session.getAttribute("loggedUser");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Product> products = (List<Product>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>
<head>
<title>All Products</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
:root {
    --bg: #f1f5f9;
    --white: #ffffff;
    --ink: #0f172a;
    --ink-light: #334155;
    --muted: #64748b;
    --border: #e2e8f0;
    --accent: #6366f1;
    --accent-soft: #eff6ff;
    --red: #ef4444;
    --red-soft: #fef2f2;
    --green: #22c55e;
    --green-soft: #f0fdf4;
}
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
body { font-family: 'DM Sans', sans-serif; background: var(--bg); color: var(--ink); min-height: 100vh; }

.navbar {
    background: linear-gradient(90deg, #0f172a, #1e293b);
    padding: 0 48px; height: 64px;
    display: flex; align-items: center; justify-content: space-between;
    box-shadow: 0 4px 20px rgba(15,23,42,0.3);
}
.nav-logo { font-family: 'Syne', sans-serif; font-size: 20px; font-weight: 800; background: linear-gradient(90deg,#38bdf8,#6366f1); -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text; }
.nav-back { text-decoration: none; color: #94a3b8; font-size: 13px; font-weight: 500; padding: 8px 16px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.1); transition: all 0.2s; }
.nav-back:hover { color: #38bdf8; border-color: rgba(56,189,248,0.3); }

.page { max-width: 1300px; margin: 0 auto; padding: 40px 48px 80px; }

.page-header { margin-bottom: 32px; }
.page-header h1 { font-family: 'Syne', sans-serif; font-size: 28px; font-weight: 800; color: var(--ink); }
.page-header p { font-size: 14px; color: var(--muted); margin-top: 4px; font-weight: 300; }

/* Product grid */
.product-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
    gap: 22px;
}

.product-card {
    background: var(--white);
    border-radius: 18px;
    border: 1px solid var(--border);
    box-shadow: 0 2px 12px rgba(15,23,42,0.07);
    overflow: hidden;
    transition: transform 0.25s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.25s;
    display: flex; flex-direction: column;
}
.product-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 16px 40px rgba(15,23,42,0.12);
    border-color: #c7d2fe;
}

.card-img {
    height: 160px; overflow: hidden; position: relative;
    background: linear-gradient(135deg, #f1f5f9, #e2e8f0);
}
.card-img img {
    width: 100%; height: 100%; object-fit: cover;
    transition: transform 0.5s ease;
}
.product-card:hover .card-img img { transform: scale(1.07); }

.card-stripe { height: 3px; background: linear-gradient(90deg, #38bdf8, #6366f1); }

.card-body { padding: 16px 18px 20px; flex: 1; display: flex; flex-direction: column; gap: 6px; }

.product-name {
    font-family: 'Syne', sans-serif;
    font-size: 15px; font-weight: 700; color: var(--ink);
    text-decoration: none;
    transition: color 0.2s;
}
.product-name:hover { color: var(--accent); }

.product-meta { font-size: 12px; color: var(--muted); }
.product-price { font-family: 'Syne', sans-serif; font-size: 18px; font-weight: 800; color: #d97706; margin-top: 4px; }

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
.btn-update { background: var(--green-soft); color: #16a34a; border: 1px solid #bbf7d0; }
.btn-update:hover { box-shadow: 0 4px 12px rgba(34,197,94,0.2); }
.btn-detail { background: var(--accent-soft); color: var(--accent); border: 1px solid #bfdbfe; }
.btn-detail:hover { box-shadow: 0 4px 12px rgba(99,102,241,0.2); }
.btn-cart { background: linear-gradient(135deg,#6366f1,#38bdf8); color: white; border: none; box-shadow: 0 2px 8px rgba(99,102,241,0.25); }
.btn-cart:hover { box-shadow: 0 6px 20px rgba(99,102,241,0.4); }

.empty-state { grid-column: 1/-1; text-align: center; padding: 80px 20px; color: var(--muted); }
.empty-state p { font-size: 16px; margin-top: 12px; }
</style>
</head>

<body>

<nav class="navbar">
    <div class="nav-logo">🛒 MyStore</div>
    <a class="nav-back" href="<%= user.getRole() == Role.ADMIN ? "adminDashboard.jsp" : "index.jsp" %>">
        ← Back
    </a>
</nav>

<div class="page">

    <div class="page-header">
        <h1>All Products</h1>
        <p>
            <% if(user.getRole() == Role.ADMIN){ %>
                Admin view — update product name, price &amp; description
            <% } else { %>
                Browse and shop our full catalogue
            <% } %>
        </p>
    </div>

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
                <div class="product-meta"><%= p.getCategory() %> · <%= p.getBrand() != null ? p.getBrand() : "" %></div>
                <div class="product-price">₹ <%= p.getPrice() %></div>

                <div class="card-actions">
                    <% if(user.getRole() == Role.ADMIN){ %>
                        <a class="btn-action btn-update" href="updateProduct?id=<%= p.getId() %>">
                            ✏️ Update
                        </a>
                        <!-- Admin cannot delete products -->
                    <% } else if(user.getRole() == Role.USER){ %>
                        <a class="btn-action btn-detail" href="productDetail?id=<%= p.getId() %>">
                            👁 Details
                        </a>
                        <a class="btn-action btn-cart" href="addToCart?id=<%= p.getId() %>">
                            🛒 Add to Cart
                        </a>
                    <% } %>
                </div>
            </div>
        </div>

    <% } } else { %>
        <div class="empty-state">
            <div style="font-size:48px;">📦</div>
            <p>No products available yet.</p>
        </div>
    <% } %>

    </div>
</div>

</body>
</html>
