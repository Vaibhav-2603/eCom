<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.Product" %>
<%@ page import="entity.User" %>
<%@ page import="enums.Role" %>

<%
    Product product = (Product) request.getAttribute("product");
    User user = (User) session.getAttribute("loggedUser");

    if(product == null){
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title><%= product.getName() %> - MyStore</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
body { font-family: 'DM Sans', sans-serif; background: #f1f5f9; color: #0f172a; min-height: 100vh; }

.navbar {
    background: linear-gradient(90deg, #0f172a, #1e293b);
    padding: 0 48px; height: 64px;
    display: flex; align-items: center; justify-content: space-between;
    box-shadow: 0 4px 20px rgba(15,23,42,0.3);
}
.nav-logo { font-family: 'Syne', sans-serif; font-size: 20px; font-weight: 800; background: linear-gradient(90deg,#38bdf8,#6366f1); -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text; text-decoration:none; }
.nav-back { text-decoration: none; color: #94a3b8; font-size: 13px; font-weight: 500; padding: 8px 16px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.1); transition: all 0.2s; }
.nav-back:hover { color: #38bdf8; border-color: rgba(56,189,248,0.3); }

.page { max-width: 1000px; margin: 48px auto; padding: 0 32px 80px; animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) both; }
@keyframes fadeUp { from { opacity:0; transform:translateY(24px); } to { opacity:1; transform:translateY(0); } }

.product-container {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 40px;
    background: white;
    border-radius: 24px;
    border: 1px solid #e2e8f0;
    box-shadow: 0 8px 40px rgba(15,23,42,0.10);
    overflow: hidden;
}

.product-img-side { position: relative; overflow: hidden; min-height: 400px; }
.product-img-side img { width: 100%; height: 100%; object-fit: cover; transition: transform 0.5s ease; }
.product-img-side:hover img { transform: scale(1.04); }

.img-stripe { position: absolute; top: 0; left: 0; right: 0; height: 4px; background: linear-gradient(90deg, #38bdf8, #6366f1); }

.product-info { padding: 40px 40px 40px 0; display: flex; flex-direction: column; gap: 20px; }

.category-badge {
    display: inline-flex; align-items: center; gap: 6px;
    background: #eff6ff; border: 1px solid #bfdbfe;
    border-radius: 50px; padding: 4px 14px;
    font-size: 12px; font-weight: 600; color: #1d4ed8;
    text-transform: uppercase; letter-spacing: 1px;
}

.product-name {
    font-family: 'Syne', sans-serif;
    font-size: 28px; font-weight: 800; color: #0f172a;
    line-height: 1.2;
}

.product-brand { font-size: 13px; color: #64748b; font-weight: 400; }

.product-price {
    font-family: 'Syne', sans-serif;
    font-size: 32px; font-weight: 800;
    color: #d97706;
}

.product-description {
    font-size: 14px; color: #475569; line-height: 1.7;
    font-weight: 300;
    border-top: 1px solid #f1f5f9;
    padding-top: 16px;
}

.stock-row {
    display: flex; align-items: center; gap: 10px;
    font-size: 13px; color: #64748b;
}
.stock-dot { width: 8px; height: 8px; border-radius: 50%; }
.stock-dot.in { background: #22c55e; box-shadow: 0 0 8px #22c55e; }
.stock-dot.out { background: #ef4444; box-shadow: 0 0 8px #ef4444; }

.action-buttons { display: flex; flex-direction: column; gap: 12px; margin-top: auto; }

.btn {
    display: flex; align-items: center; justify-content: center; gap: 8px;
    padding: 14px 20px; border-radius: 14px;
    font-size: 14px; font-weight: 700;
    font-family: 'DM Sans', sans-serif;
    text-decoration: none; cursor: pointer; border: none;
    transition: transform 0.2s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.2s;
}
.btn:hover { transform: translateY(-3px) scale(1.02); }
.btn:active { transform: scale(0.97); }

.btn-cart {
    background: linear-gradient(135deg, #6366f1, #38bdf8);
    color: white;
    box-shadow: 0 4px 16px rgba(99,102,241,0.3);
}
.btn-cart:hover { box-shadow: 0 10px 30px rgba(99,102,241,0.45); }

.btn-buy {
    background: linear-gradient(135deg, #16a34a, #22c55e);
    color: white;
    box-shadow: 0 4px 16px rgba(22,163,74,0.3);
}
.btn-buy:hover { box-shadow: 0 10px 30px rgba(22,163,74,0.45); }

.btn-login {
    background: #f1f5f9; color: #64748b;
    border: 2px solid #e2e8f0;
}

.vendor-info {
    display: flex; align-items: center; gap: 10px;
    background: #f8fafc; border-radius: 12px; padding: 12px 16px;
    border: 1px solid #e2e8f0;
}
.vendor-avatar {
    width: 36px; height: 36px; border-radius: 10px;
    background: linear-gradient(135deg, #6366f1, #38bdf8);
    display: flex; align-items: center; justify-content: center;
    color: white; font-size: 16px; font-weight: 700;
}
.vendor-name { font-size: 13px; font-weight: 600; color: #0f172a; }
.vendor-label { font-size: 11px; color: #94a3b8; }

@media(max-width:680px){
    .product-container { grid-template-columns: 1fr; }
    .product-info { padding: 24px; }
}
</style>
</head>

<body>

<nav class="navbar">
    <a class="nav-logo" href="index.jsp">🛒 MyStore</a>
    <a class="nav-back" href="javascript:history.back()">← Back</a>
</nav>

<div class="page">
    <div class="product-container">

        <!-- Image Side -->
        <div class="product-img-side">
            <div class="img-stripe"></div>
            <img src="<%= product.getImageUrl() != null && !product.getImageUrl().isEmpty() ? product.getImageUrl() : "https://picsum.photos/seed/" + product.getId() + "/600/500" %>"
                 alt="<%= product.getName() %>">
        </div>

        <!-- Info Side -->
        <div class="product-info">

            <div>
                <span class="category-badge"><%= product.getCategory() %></span>
            </div>

            <h1 class="product-name"><%= product.getName() %></h1>

            <% if(product.getBrand() != null && !product.getBrand().isEmpty()){ %>
            <div class="product-brand">Brand: <strong><%= product.getBrand() %></strong></div>
            <% } %>

            <div class="product-price">₹ <%= product.getPrice() %></div>

            <div class="stock-row">
                <% if(product.getStock() > 0){ %>
                    <span class="stock-dot in"></span>
                    <span>In Stock (<%= product.getStock() %> available)</span>
                <% } else { %>
                    <span class="stock-dot out"></span>
                    <span>Out of Stock</span>
                <% } %>
            </div>

            <div class="product-description">
                <%= product.getDescription() != null ? product.getDescription() : "No description available." %>
            </div>

            <!-- Vendor info -->
            <% if(product.getVendor() != null){ %>
            <div class="vendor-info">
                <div class="vendor-avatar"><%= product.getVendor().getName().charAt(0) %></div>
                <div>
                    <div class="vendor-name"><%= product.getVendor().getName() %></div>
                    <div class="vendor-label">Verified Seller</div>
                </div>
            </div>
            <% } %>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <% if(user == null){ %>
                    <a class="btn btn-login" href="login.jsp">🔒 Login to Purchase</a>

                <% } else if(user.getRole() == Role.USER){ %>
                    <% if(product.getStock() > 0){ %>
                        <a class="btn btn-cart" href="addToCart?id=<%= product.getId() %>">
                            🛒 Add to Cart
                        </a>
                        <form action="addToCart?id=<%= product.getId() %>" method="get" style="display:contents;">
                            <%-- Buy Now: add to cart then go to cart --%>
                        </form>
                        <a class="btn btn-buy" href="addToCart?id=<%= product.getId() %>&buyNow=true">
                            ⚡ Buy Now
                        </a>
                    <% } else { %>
                        <div class="btn" style="background:#f1f5f9;color:#94a3b8;cursor:not-allowed;">Out of Stock</div>
                    <% } %>

                <% } else if(user.getRole() == Role.ADMIN){ %>
                    <a class="btn btn-cart" href="updateProduct?id=<%= product.getId() %>"
                       style="background:linear-gradient(135deg,#0d9488,#0ea5e9);">
                        ✏️ Update Product
                    </a>
                <% } %>
            </div>

        </div>
    </div>
</div>

</body>
</html>
