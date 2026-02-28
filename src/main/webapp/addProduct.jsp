<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.User" %>
<%@ page import="enums.Role" %>

<%
    User user = (User) session.getAttribute("loggedUser");

    if(user == null || user.getRole() != Role.VENDOR){
        response.sendRedirect("accessDenied.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Add Product - MyStore</title>
<link href="https://fonts.googleapis.com/css2?family=Instrument+Serif:ital@0;1&family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

:root {
    --bg: #0a0a0f;
    --surface: #111118;
    --surface2: #1a1a26;
    --border: rgba(255,255,255,0.07);
    --border-hover: rgba(139,92,246,0.5);
    --accent: #7c3aed;
    --accent2: #06b6d4;
    --accent3: #f59e0b;
    --text: #f0eeff;
    --text-muted: #6b7280;
    --text-dim: #374151;
}

body {
    margin: 0;
    font-family: 'Outfit', sans-serif;
    min-height: 100vh;
    background: var(--bg);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 40px 20px;
    position: relative;
    overflow-x: hidden;
}

/* Ambient background */
body::before {
    content: '';
    position: fixed;
    inset: 0;
    background:
        radial-gradient(ellipse 80% 60% at 10% 0%, rgba(124,58,237,0.18) 0%, transparent 60%),
        radial-gradient(ellipse 60% 50% at 90% 100%, rgba(6,182,212,0.12) 0%, transparent 55%),
        radial-gradient(ellipse 50% 40% at 50% 50%, rgba(245,158,11,0.05) 0%, transparent 60%);
    pointer-events: none;
    z-index: 0;
}

/* Grid texture */
body::after {
    content: '';
    position: fixed;
    inset: 0;
    background-image:
        linear-gradient(rgba(255,255,255,0.015) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,0.015) 1px, transparent 1px);
    background-size: 40px 40px;
    pointer-events: none;
    z-index: 0;
}

/* ── WRAPPER ── */
.wrapper {
    position: relative;
    z-index: 1;
    width: 100%;
    max-width: 520px;
    animation: slideUp 0.7s cubic-bezier(0.16,1,0.3,1) both;
}

@keyframes slideUp {
    from { opacity: 0; transform: translateY(40px); }
    to   { opacity: 1; transform: translateY(0); }
}

/* ── HEADER ABOVE CARD ── */
.page-header {
    text-align: center;
    margin-bottom: 32px;
}

.store-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    background: rgba(124,58,237,0.15);
    border: 1px solid rgba(124,58,237,0.3);
    border-radius: 50px;
    padding: 5px 14px;
    font-size: 11px;
    font-weight: 600;
    letter-spacing: 2px;
    text-transform: uppercase;
    color: #a78bfa;
    margin-bottom: 14px;
}

.dot {
    width: 5px; height: 5px;
    background: #7c3aed;
    border-radius: 50%;
    box-shadow: 0 0 6px #7c3aed;
    animation: pulse 2s infinite;
}

@keyframes pulse {
    0%, 100% { opacity: 1; transform: scale(1); }
    50% { opacity: 0.4; transform: scale(0.8); }
}

.page-header h1 {
    font-family: 'Instrument Serif', serif;
    font-size: 42px;
    font-weight: 400;
    color: var(--text);
    line-height: 1.1;
    letter-spacing: -0.5px;
}

.page-header h1 em {
    font-style: italic;
    background: linear-gradient(90deg, #a78bfa, #06b6d4);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

.page-header p {
    font-size: 14px;
    color: var(--text-muted);
    margin-top: 8px;
    font-weight: 300;
}

/* ── CARD ── */
.form-card {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 24px;
    padding: 36px;
    position: relative;
    overflow: hidden;
}

/* Top accent line */
.form-card::before {
    content: '';
    position: absolute;
    top: 0; left: 0; right: 0;
    height: 2px;
    background: linear-gradient(90deg, transparent, #7c3aed, #06b6d4, transparent);
}

/* Corner glow */
.form-card::after {
    content: '';
    position: absolute;
    top: -60px; right: -60px;
    width: 180px; height: 180px;
    background: radial-gradient(circle, rgba(124,58,237,0.12), transparent 70%);
    pointer-events: none;
}

/* ── FIELD GROUPS ── */
.field-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
}

.field {
    margin-bottom: 20px;
    position: relative;
}

.field label {
    display: flex;
    align-items: center;
    gap: 6px;
    font-size: 11px;
    font-weight: 600;
    letter-spacing: 1.2px;
    text-transform: uppercase;
    color: var(--text-muted);
    margin-bottom: 8px;
    transition: color 0.2s;
}

.field:focus-within label {
    color: #a78bfa;
}

.field label .icon {
    font-size: 13px;
    opacity: 0.7;
}

/* Inputs */
.field input,
.field textarea,
.field select {
    width: 100%;
    padding: 13px 16px;
    background: var(--surface2);
    border: 1px solid var(--border);
    border-radius: 12px;
    color: var(--text);
    font-family: 'Outfit', sans-serif;
    font-size: 14px;
    font-weight: 400;
    outline: none;
    transition: border-color 0.25s, background 0.25s, box-shadow 0.25s, transform 0.2s;
    appearance: none;
    -webkit-appearance: none;
}

.field input::placeholder,
.field textarea::placeholder {
    color: var(--text-dim);
}

.field input:focus,
.field textarea:focus,
.field select:focus {
    border-color: rgba(124,58,237,0.6);
    background: rgba(26,26,38,0.9);
    box-shadow: 0 0 0 3px rgba(124,58,237,0.1), 0 4px 20px rgba(124,58,237,0.12);
    transform: translateY(-1px);
}

.field textarea {
    resize: none;
    height: 90px;
    line-height: 1.6;
}

/* Select arrow */
.select-wrap {
    position: relative;
}
.select-wrap::after {
    content: '▾';
    position: absolute;
    right: 14px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--text-muted);
    font-size: 13px;
    pointer-events: none;
}

.field select option {
    background: #1a1a26;
    color: var(--text);
}

/* ── DIVIDER ── */
.divider {
    display: flex;
    align-items: center;
    gap: 12px;
    margin: 4px 0 20px;
    color: var(--text-dim);
    font-size: 11px;
    font-weight: 600;
    letter-spacing: 1.5px;
    text-transform: uppercase;
}
.divider::before,
.divider::after {
    content: '';
    flex: 1;
    height: 1px;
    background: var(--border);
}

/* ── SUBMIT BUTTON ── */
.submit-btn {
    width: 100%;
    padding: 15px;
    border: none;
    border-radius: 14px;
    font-family: 'Outfit', sans-serif;
    font-weight: 600;
    font-size: 15px;
    color: white;
    background: linear-gradient(135deg, #7c3aed, #5b21b6);
    cursor: pointer;
    position: relative;
    overflow: hidden;
    transition: transform 0.25s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.25s;
    letter-spacing: 0.3px;
    margin-top: 8px;
}

.submit-btn::before {
    content: '';
    position: absolute;
    inset: 0;
    background: linear-gradient(135deg, #8b5cf6, #06b6d4);
    opacity: 0;
    transition: opacity 0.3s;
}

.submit-btn:hover {
    transform: translateY(-2px) scale(1.01);
    box-shadow: 0 12px 35px rgba(124,58,237,0.45);
}

.submit-btn:hover::before { opacity: 1; }

.submit-btn:active { transform: scale(0.98); }

.submit-btn span {
    position: relative;
    z-index: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
}

/* ── BACK LINK ── */
.back {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 6px;
    margin-top: 22px;
    text-decoration: none;
    color: var(--text-muted);
    font-size: 13px;
    font-weight: 400;
    transition: color 0.2s, gap 0.2s;
}

.back:hover {
    color: #a78bfa;
    gap: 10px;
}

.back::before {
    content: '←';
    font-size: 14px;
    transition: transform 0.2s;
}

.back:hover::before { transform: translateX(-3px); }

</style>
</head>

<body>

<div class="wrapper">

    <!-- Header -->
    <div class="page-header">
        <div class="store-badge">
            <span class="dot"></span>
            Vendor Panel
        </div>
        <h1>Add a <em>New</em> Product</h1>
        <p>Fill in the details below to list your product on MyStore</p>
    </div>

    <!-- Card -->
    <div class="form-card">

        <form action="addProduct" method="post">

            <!-- Name -->
            <div class="field">
                <label><span class="icon">📦</span> Product Name</label>
                <input type="text" name="name" placeholder="e.g. Wireless Noise-Cancelling Headphones" required />
            </div>

            <!-- Description -->
            <div class="field">
                <label><span class="icon">📝</span> Description</label>
                <textarea name="description" placeholder="Describe the product — features, materials, use-case..." required></textarea>
            </div>

            <!-- Price + Stock -->
            <div class="field-row">
                <div class="field">
                    <label><span class="icon">₹</span> Price</label>
                    <input type="number" step="0.01" name="price" placeholder="0.00" required />
                </div>
                <div class="field">
                    <label><span class="icon">🏷</span> Stock</label>
                    <input type="number" name="stock" placeholder="Qty available" required />
                </div>
            </div>

            <div class="divider">Classify</div>

            <!-- Category + Brand -->
            <div class="field-row">
                <div class="field">
                    <label><span class="icon">🗂</span> Category</label>
                    <div class="select-wrap">
                        <select name="category" required>
                            <option value="">Select Category</option>
                            <option value="electronics">Electronics</option>
                            <option value="fashion">Fashion</option>
                            <option value="kitchen">Kitchen</option>
                            <option value="home">Home</option>
                            <option value="books">Books</option>
                            <option value="beauty">Beauty</option>
                            <option value="games">Games</option>
                            <option value="sports">Sports</option>
                            <option value="furniture">Furniture</option>
                            <option value="toys">Toys</option>
                            <option value="mobiles">Mobiles</option>
                            <option value="groceries">Groceries</option>
                            <option value="accessories">Accessories</option>
                            <option value="automotive">Automotive</option>
                            <option value="health">Health</option>
                        </select>
                    </div>
                </div>
                <div class="field">
                    <label><span class="icon">🏷</span> Brand</label>
                    <div class="select-wrap">
                        <select name="brand" required>
                            <option value="">Select Brand</option>
                            <option value="apple">Apple</option>
                            <option value="samsung">Samsung</option>
                            <option value="nike">Nike</option>
                            <option value="adidas">Adidas</option>
                            <option value="puma">Puma</option>
                        </select>
                    </div>
                </div>
            </div>

            <div class="divider">Media</div>

            <!-- Image URL -->
            <div class="field">
                <label><span class="icon">🖼</span> Image URL <span style="opacity:0.4;font-size:10px;margin-left:4px;text-transform:none;letter-spacing:0;">(optional)</span></label>
                <input type="text" name="imageUrl" placeholder="https://example.com/product-image.jpg" />
            </div>

            <!-- Submit -->
            <button type="submit" class="submit-btn">
                <span>✦ &nbsp;List Product on MyStore</span>
            </button>

        </form>

    </div>

    <a class="back" href="index.jsp">Back to Dashboard</a>

</div>

</body>
</html>
