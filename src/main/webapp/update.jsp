<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.Product" %>
<%@ page import="entity.User" %>
<%@ page import="enums.Role" %>

<%
    User user = (User) session.getAttribute("loggedUser");

    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }

    Product product = (Product) request.getAttribute("product");

    if(product == null){
        response.sendRedirect("products");
        return;
    }

    boolean isAdmin = user.getRole() == Role.ADMIN;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Update Product</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>

:root {
    --teal:    #0d9488;
    --teal-lt: #14b8a6;
    --sky:     #0ea5e9;
    --accent:  #f0fdf4;
    --border:  rgba(13,148,136,0.2);
    --glass:   rgba(255,255,255,0.72);
    --shadow:  0 32px 64px rgba(13,148,136,0.12), 0 8px 24px rgba(0,0,0,0.08);
}

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

body {
    font-family: 'DM Sans', sans-serif;
    background: #f0fdfa;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
}

/* ── Layered background ── */
body::before {
    content: '';
    position: fixed; inset: 0;
    background:
        radial-gradient(ellipse 80% 60% at 10% 20%, rgba(13,148,136,0.12) 0%, transparent 60%),
        radial-gradient(ellipse 60% 80% at 90% 80%, rgba(14,165,233,0.10) 0%, transparent 60%),
        radial-gradient(ellipse 40% 40% at 50% 50%, rgba(240,253,250,1) 0%, #e0f7f4 100%);
    z-index: 0;
}

/* Subtle dot grid */
body::after {
    content: '';
    position: fixed; inset: 0; z-index: 0;
    background-image: radial-gradient(circle, rgba(13,148,136,0.08) 1px, transparent 1px);
    background-size: 28px 28px;
}

/* ── Card ── */
.form-card {
    position: relative;
    z-index: 10;
    width: 480px;
    border-radius: 28px;
    background: var(--glass);
    border: 1px solid rgba(255,255,255,0.9);
    backdrop-filter: blur(24px) saturate(1.8);
    box-shadow: var(--shadow);
    overflow: hidden;
    animation: rise 0.7s cubic-bezier(0.16,1,0.3,1) both;
}

@keyframes rise {
    from { opacity:0; transform: translateY(40px) scale(0.97); }
    to   { opacity:1; transform: translateY(0) scale(1); }
}

/* ── Top accent bar ── */
.card-top {
    background: linear-gradient(90deg, var(--teal), var(--sky));
    padding: 28px 36px 24px;
    position: relative;
    overflow: hidden;
}

.card-top::before {
    content: '';
    position: absolute;
    width: 200px; height: 200px;
    background: rgba(255,255,255,0.08);
    border-radius: 50%;
    top: -60px; right: -40px;
}

.card-top::after {
    content: '';
    position: absolute;
    width: 120px; height: 120px;
    background: rgba(255,255,255,0.06);
    border-radius: 50%;
    bottom: -30px; left: 30px;
}

.card-top-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    background: rgba(255,255,255,0.18);
    border: 1px solid rgba(255,255,255,0.3);
    border-radius: 50px;
    padding: 4px 12px;
    font-size: 11px;
    font-weight: 500;
    color: white;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    margin-bottom: 10px;
    position: relative; z-index: 1;
}

.badge-dot {
    width: 5px; height: 5px;
    background: #a7f3d0;
    border-radius: 50%;
    box-shadow: 0 0 6px #a7f3d0;
}

.card-top h2 {
    font-family: 'Syne', sans-serif;
    font-size: 26px;
    font-weight: 800;
    color: white;
    position: relative; z-index: 1;
    text-shadow: 0 2px 12px rgba(0,0,0,0.15);
}

.card-top p {
    font-size: 13px;
    color: rgba(255,255,255,0.7);
    margin-top: 4px;
    position: relative; z-index: 1;
    font-weight: 300;
}

/* ── Form body ── */
.card-body {
    padding: 32px 36px 36px;
}

/* ── Field group ── */
.field {
    margin-bottom: 20px;
    animation: rise 0.7s cubic-bezier(0.16,1,0.3,1) both;
}

.field:nth-child(1) { animation-delay: 0.08s; }
.field:nth-child(2) { animation-delay: 0.13s; }
.field:nth-child(3) { animation-delay: 0.18s; }
.field:nth-child(4) { animation-delay: 0.23s; }

label {
    display: block;
    font-size: 12px;
    font-weight: 600;
    color: #374151;
    margin-bottom: 7px;
    letter-spacing: 0.6px;
    text-transform: uppercase;
}

/* ── Input wrapper (for icon + input) ── */
.input-wrap {
    position: relative;
}

.input-icon {
    position: absolute;
    left: 14px;
    top: 50%;
    transform: translateY(-50%);
    width: 16px; height: 16px;
    color: #9ca3af;
    pointer-events: none;
    transition: color 0.2s;
}

.input-icon svg {
    width: 16px; height: 16px;
    fill: none;
    stroke: currentColor;
    stroke-width: 2;
    stroke-linecap: round;
    stroke-linejoin: round;
}

.textarea-icon {
    top: 14px;
    transform: none;
}

input[type="text"],
input[type="number"],
textarea {
    width: 100%;
    padding: 12px 14px 12px 40px;
    border-radius: 12px;
    border: 1.5px solid #e5e7eb;
    background: rgba(255,255,255,0.8);
    font-size: 14px;
    font-family: 'DM Sans', sans-serif;
    font-weight: 400;
    color: #111827;
    transition: border-color 0.2s, box-shadow 0.2s, background 0.2s;
    outline: none;
}

textarea {
    resize: vertical;
    min-height: 90px;
}

input:focus,
textarea:focus {
    border-color: var(--teal);
    background: white;
    box-shadow: 0 0 0 3px rgba(13,148,136,0.1);
}

.input-wrap:focus-within .input-icon {
    color: var(--teal);
}

/* ── Two-column row ── */
.field-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
    animation: rise 0.7s 0.28s cubic-bezier(0.16,1,0.3,1) both;
}

/* ── Divider ── */
.divider {
    height: 1px;
    background: linear-gradient(90deg, transparent, rgba(13,148,136,0.15), transparent);
    margin: 24px 0;
}

/* ── Buttons ── */
.button-group {
    display: flex;
    gap: 12px;
    animation: rise 0.7s 0.33s cubic-bezier(0.16,1,0.3,1) both;
}

.btn-submit,
.btn-cancel {
    flex: 1;
    padding: 13px;
    border-radius: 14px;
    font-size: 14px;
    font-weight: 600;
    font-family: 'DM Sans', sans-serif;
    cursor: pointer;
    text-decoration: none;
    text-align: center;
    border: none;
    transition: transform 0.2s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.2s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
}

.btn-submit {
    background: linear-gradient(135deg, var(--teal), var(--sky));
    color: white;
    box-shadow: 0 4px 16px rgba(13,148,136,0.3);
}

.btn-submit:hover {
    transform: translateY(-3px) scale(1.02);
    box-shadow: 0 12px 28px rgba(13,148,136,0.4);
}

.btn-submit:active {
    transform: scale(0.97);
}

.btn-submit svg,
.btn-cancel svg {
    width: 15px; height: 15px;
    fill: none;
    stroke: currentColor;
    stroke-width: 2.2;
    stroke-linecap: round;
    stroke-linejoin: round;
    flex-shrink: 0;
}

.btn-cancel {
    background: rgba(107,114,128,0.08);
    color: #6b7280;
    border: 1.5px solid #e5e7eb;
}

.btn-cancel:hover {
    background: rgba(107,114,128,0.14);
    transform: translateY(-3px) scale(1.02);
    color: #374151;
}

/* ── Footer ── */
.card-footer {
    text-align: center;
    margin-top: 18px;
    font-size: 11px;
    color: #9ca3af;
    font-weight: 300;
    letter-spacing: 0.3px;
    animation: rise 0.7s 0.38s cubic-bezier(0.16,1,0.3,1) both;
}

</style>
</head>

<body>

<div class="form-card">

    <!-- Top Header -->
    <div class="card-top">
        <div class="card-top-badge">
            <span class="badge-dot"></span>
            Product Editor
        </div>
        <h2>Update Product</h2>
        <p>Edit the details below and save your changes</p>
    </div>

    <!-- Form Body -->
    <div class="card-body">

        <form action="updateProduct" method="post">

            <input type="hidden" name="id" value="<%= product.getId() %>" />

            <!-- Product Name -->
            <div class="field">
                <label>Product Name</label>
                <div class="input-wrap">
                    <span class="input-icon">
                        <svg viewBox="0 0 24 24"><path d="M20 7H4a2 2 0 0 0-2 2v10a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2V9a2 2 0 0 0-2-2z"/><path d="M16 3H8L6 7h12l-2-4z"/></svg>
                    </span>
                    <input type="text" name="name" value="<%= product.getName() %>" required />
                </div>
            </div>

            <!-- Description -->
            <div class="field">
                <label>Description</label>
                <div class="input-wrap">
                    <span class="input-icon textarea-icon">
                        <svg viewBox="0 0 24 24"><line x1="17" y1="10" x2="3" y2="10"/><line x1="21" y1="6" x2="3" y2="6"/><line x1="21" y1="14" x2="3" y2="14"/><line x1="17" y1="18" x2="3" y2="18"/></svg>
                    </span>
                    <textarea name="description" rows="3" required><%= product.getDescription() %></textarea>
                </div>
            </div>

            <!-- Price + Stock in a row (Stock hidden for Admin) -->
            <div class="field-row">
                <div class="field" style="margin-bottom:0">
                    <label>Price (&#8377;)</label>
                    <div class="input-wrap">
                        <span class="input-icon">
                            <svg viewBox="0 0 24 24"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
                        </span>
                        <input type="number" step="0.01" name="price" value="<%= product.getPrice() %>" required />
                    </div>
                </div>

                <% if(!isAdmin){ %>
                <div class="field" style="margin-bottom:0">
                    <label>Stock Qty</label>
                    <div class="input-wrap">
                        <span class="input-icon">
                            <svg viewBox="0 0 24 24"><rect x="2" y="7" width="20" height="14" rx="2" ry="2"/><path d="M16 7V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v2"/><line x1="12" y1="12" x2="12" y2="16"/><line x1="10" y1="14" x2="14" y2="14"/></svg>
                        </span>
                        <input type="number" name="stock" value="<%= product.getStock() %>" required />
                    </div>
                </div>
                <% } %>
            </div>

            <div class="divider"></div>

            <!-- Buttons -->
            <div class="button-group">
                <button type="submit" class="btn-submit">
                    <svg viewBox="0 0 24 24"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
                    Save Changes
                </button>
                <%
    String cancelUrl = isAdmin ? "viewProducts" : "vendorProducts";
%>
                <a href="<%= cancelUrl %>" class="btn-cancel">
                    <svg viewBox="0 0 24 24"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
                    Cancel
                </a>
            </div>

        </form>

        <div class="card-footer">
            Manage your product details carefully &middot; Changes are saved immediately
        </div>

    </div>

</div>

</body>
</html>
