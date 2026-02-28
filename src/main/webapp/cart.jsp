<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%@ page import="entity.*" %>
<%@ page import="dao.ProductDAO" %>

<%
    // ── Auth guard ──────────────────────────────────────
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // ── Cart items (set by CartServlet) ──────────────────
    @SuppressWarnings("unchecked")
    List<CartItem> items = (List<CartItem>) request.getAttribute("items");

    ProductDAO productDAO = new ProductDAO();
    double grandTotal = 0;

    List<Product> products  = new ArrayList<>();
    List<Double>  subtotals = new ArrayList<>();

    if (items != null) {
        for (CartItem item : items) {
            Product p = productDAO.findById(item.getProductId());
            if (p != null) {
                double sub = p.getPrice() * item.getQuantity();
                grandTotal += sub;
                products.add(p);
                subtotals.add(sub);
            }
        }
    }

    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Your Cart – MyStore</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<style>
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

body {
    font-family: 'DM Sans', sans-serif;
    background: #f1f5f9;
    min-height: 100vh;
    color: #0f172a;
}

.navbar {
    background: linear-gradient(90deg, #0f172a, #1e293b);
    padding: 0 40px;
    height: 62px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    box-shadow: 0 4px 24px rgba(15,23,42,0.3);
    position: sticky;
    top: 0;
    z-index: 100;
}
.navbar-brand {
    font-family: 'Syne', sans-serif;
    font-size: 20px;
    font-weight: 800;
    color: white;
    text-decoration: none;
}
.navbar-links { display: flex; gap: 10px; align-items: center; }
.nav-link {
    color: rgba(255,255,255,0.75);
    text-decoration: none;
    font-size: 14px;
    font-weight: 500;
    padding: 7px 16px;
    border-radius: 8px;
    transition: background 0.2s, color 0.2s;
}
.nav-link:hover { background: rgba(255,255,255,0.1); color: white; }

.page {
    max-width: 860px;
    margin: 36px auto;
    padding: 0 20px;
}

.page-title {
    font-family: 'Syne', sans-serif;
    font-size: 28px;
    font-weight: 800;
    color: #0f172a;
    margin-bottom: 24px;
}

.cart-item {
    background: white;
    border-radius: 18px;
    padding: 20px 24px;
    margin-bottom: 14px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    box-shadow: 0 2px 12px rgba(15,23,42,0.06);
    border: 1px solid rgba(226,232,240,0.8);
    transition: box-shadow 0.2s, transform 0.2s;
    animation: fadeUp 0.4s both;
}
.cart-item:hover {
    box-shadow: 0 8px 28px rgba(15,23,42,0.10);
    transform: translateY(-2px);
}

@keyframes fadeUp {
    from { opacity: 0; transform: translateY(14px); }
    to   { opacity: 1; transform: translateY(0); }
}

.item-details { flex: 1; }
.item-name { font-size: 16px; font-weight: 600; color: #0f172a; margin-bottom: 4px; }
.item-price { font-size: 13px; color: #64748b; font-weight: 400; }

.item-qty {
    background: linear-gradient(135deg, #0f172a, #1e293b);
    color: white;
    font-size: 12px;
    font-weight: 600;
    padding: 5px 13px;
    border-radius: 50px;
    white-space: nowrap;
}

.item-subtotal {
    font-size: 16px;
    font-weight: 700;
    color: #0f172a;
    min-width: 90px;
    text-align: right;
}

.btn-remove {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    padding: 7px 15px;
    border-radius: 10px;
    font-size: 12px;
    font-weight: 600;
    font-family: 'DM Sans', sans-serif;
    text-decoration: none;
    background: #fef2f2;
    color: #ef4444;
    border: 1px solid #fecaca;
    transition: background 0.2s, transform 0.15s;
    white-space: nowrap;
}
.btn-remove:hover { background: #fee2e2; transform: scale(1.04); }

.summary-card {
    background: white;
    border-radius: 18px;
    padding: 28px;
    margin-top: 20px;
    box-shadow: 0 2px 12px rgba(15,23,42,0.07);
    border: 1px solid rgba(226,232,240,0.8);
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    flex-wrap: wrap;
    animation: fadeUp 0.5s 0.25s both;
}

.summary-total h3 {
    font-size: 13px;
    text-transform: uppercase;
    letter-spacing: 1.2px;
    color: #94a3b8;
    font-weight: 600;
    margin-bottom: 4px;
}
.summary-total .amount {
    font-family: 'Syne', sans-serif;
    font-size: 32px;
    font-weight: 800;
    color: #0f172a;
}

.summary-actions { display: flex; gap: 12px; flex-wrap: wrap; }

.btn {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 12px 22px;
    border-radius: 14px;
    font-size: 14px;
    font-weight: 600;
    font-family: 'DM Sans', sans-serif;
    text-decoration: none;
    transition: transform 0.2s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.2s;
}
.btn:hover { transform: translateY(-3px) scale(1.02); }

.btn-primary {
    background: linear-gradient(135deg, #0f172a, #1e293b);
    color: white;
    box-shadow: 0 4px 16px rgba(15,23,42,0.25);
}
.btn-primary:hover { box-shadow: 0 10px 28px rgba(15,23,42,0.35); }

.btn-secondary {
    background: #f8fafc;
    color: #475569;
    border: 1.5px solid #e2e8f0;
}
.btn-secondary:hover { background: #f1f5f9; }

.empty-state { text-align: center; padding: 80px 20px; animation: fadeUp 0.5s both; }
.empty-icon  { font-size: 64px; margin-bottom: 18px; display: block; }
.empty-state h3 {
    font-family: 'Syne', sans-serif;
    font-size: 24px;
    font-weight: 800;
    color: #0f172a;
    margin-bottom: 8px;
}
.empty-state p { font-size: 15px; color: #64748b; margin-bottom: 28px; font-weight: 300; }
</style>
</head>
<body>

<nav class="navbar">
    <a class="navbar-brand" href="<%= ctx %>/index.jsp">🛒 MyStore</a>
    <div class="navbar-links">
        <a class="nav-link" href="<%= ctx %>/products">Products</a>
        <a class="nav-link" href="<%= ctx %>/logout">Logout</a>
    </div>
</nav>

<div class="page">

    <h2 class="page-title">🛒 Your Cart</h2>

    <% if (products.isEmpty()) { %>

        <div class="empty-state">
            <span class="empty-icon">🛒</span>
            <h3>Your cart is empty</h3>
            <p>Looks like you haven't added anything yet.</p>
            <a class="btn btn-primary" href="<%= ctx %>/products">Browse Products</a>
        </div>

    <% } else {
        for (int i = 0; i < products.size(); i++) {
            CartItem item    = items.get(i);
            Product  product = products.get(i);
            double   sub     = subtotals.get(i);
    %>

    <div class="cart-item">
        <div class="item-details">
            <div class="item-name"><%= product.getName() %></div>
            <div class="item-price">&#8377; <%= String.format("%.2f", product.getPrice()) %> &times; <%= item.getQuantity() %></div>
        </div>
        <span class="item-qty">Qty: <%= item.getQuantity() %></span>
        <div class="item-subtotal">&#8377; <%= String.format("%.2f", sub) %></div>
        <a class="btn-remove" href="<%= ctx %>/removeFromCart?id=<%= item.getId() %>">&#x2715; Remove</a>
    </div>

    <% } %>

    <div class="summary-card">
        <div class="summary-total">
            <h3>Grand Total</h3>
            <div class="amount">&#8377; <%= String.format("%.2f", grandTotal) %></div>
        </div>
        <div class="summary-actions">
            <a class="btn btn-secondary" href="<%= ctx %>/products">&#8592; Continue Shopping</a>
            <a class="btn btn-primary"   href="<%= ctx %>/placeOrder">&#10004; Place Order</a>
        </div>
    </div>

    <% } %>

</div>

</body>
</html>
