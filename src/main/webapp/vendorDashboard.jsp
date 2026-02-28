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
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Vendor Dashboard - MyStore</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800;900&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

body {
    font-family: 'DM Sans', sans-serif;
    background: #0a0c12;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    color: #f1f5f9;
}

/* ── Background ── */
.bg {
    position: fixed; inset: 0; z-index: 0;
    pointer-events: none; overflow: hidden;
}

.orb {
    position: absolute; border-radius: 50%;
    filter: blur(90px);
    animation: orbDrift ease-in-out infinite alternate;
}

.o1 { width:600px;height:600px; background:radial-gradient(circle,rgba(99,102,241,0.35),transparent); top:-200px;left:-180px; animation-duration:15s; }
.o2 { width:450px;height:450px; background:radial-gradient(circle,rgba(20,184,166,0.28),transparent); bottom:-150px;right:-130px; animation-duration:12s;animation-delay:-5s; }
.o3 { width:350px;height:350px; background:radial-gradient(circle,rgba(245,158,11,0.2),transparent); top:45%;left:50%;transform:translate(-50%,-50%); animation-duration:9s;animation-delay:-3s; }
.o4 { width:250px;height:250px; background:radial-gradient(circle,rgba(239,68,68,0.2),transparent); top:10%;right:10%; animation-duration:11s;animation-delay:-7s; }

@keyframes orbDrift {
    from { transform: translate(0,0) scale(1); }
    to   { transform: translate(35px,28px) scale(1.1); }
}

/* Grid lines */
.bg::before {
    content:'';
    position:absolute;inset:0;
    background-image:
        linear-gradient(rgba(255,255,255,0.025) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,0.025) 1px, transparent 1px);
    background-size: 55px 55px;
}

/* ── Card ── */
.dashboard {
    position: relative; z-index: 10;
    width: 520px;
    border-radius: 28px;
    background: rgba(255,255,255,0.04);
    border: 1px solid rgba(255,255,255,0.09);
    backdrop-filter: blur(32px) saturate(1.5);
    box-shadow:
        0 0 0 1px rgba(99,102,241,0.12),
        0 40px 80px rgba(0,0,0,0.7),
        0 0 100px rgba(99,102,241,0.08);
    overflow: hidden;
    transform-style: preserve-3d;
    transition: transform 0.15s ease;
    animation: cardIn 0.9s cubic-bezier(0.16,1,0.3,1) both;
}

@keyframes cardIn {
    0%   { opacity:0; transform: scale(0.88) translateY(50px) rotateX(8deg); }
    65%  { opacity:1; transform: scale(1.02) translateY(-8px) rotateX(-1deg); }
    100% { opacity:1; transform: scale(1) translateY(0) rotateX(0); }
}

/* ── Banner ── */
.card-banner {
    position: relative;
    padding: 36px 40px 30px;
    overflow: hidden;
    background: linear-gradient(135deg, #1a1040 0%, #0f1e3a 50%, #0a1628 100%);
    border-bottom: 1px solid rgba(255,255,255,0.06);
}

/* animated glow behind banner */
.card-banner::after {
    content:'';
    position:absolute; inset:0;
    background: radial-gradient(ellipse 80% 60% at 30% 50%, rgba(99,102,241,0.18), transparent);
    pointer-events:none;
}

.banner-ring {
    position: absolute; border-radius: 50%;
    border: 1px solid rgba(255,255,255,0.06);
}
.br1 { width:220px;height:220px; top:-80px;right:-60px; }
.br2 { width:120px;height:120px; bottom:-40px;left:20px; }
.br3 { width:70px;height:70px; top:18px;right:140px; border-color:rgba(99,102,241,0.15); }

.vendor-badge {
    display: inline-flex; align-items: center; gap: 7px;
    background: rgba(99,102,241,0.18);
    border: 1px solid rgba(99,102,241,0.35);
    border-radius: 50px;
    padding: 5px 14px;
    font-size: 11px; font-weight: 600;
    color: #a5b4fc;
    letter-spacing: 1.5px; text-transform: uppercase;
    margin-bottom: 16px;
    position: relative; z-index: 2;
    animation: popIn 0.6s 0.3s cubic-bezier(0.34,1.56,0.64,1) both;
}

.vdot {
    width: 6px; height: 6px; border-radius: 50%;
    background: #6ee7b7;
    box-shadow: 0 0 10px #6ee7b7;
    animation: vblink 2s ease-in-out infinite;
}

@keyframes vblink {
    0%,100% { opacity:1; box-shadow:0 0 10px #6ee7b7; }
    50%      { opacity:0.4; box-shadow:none; }
}

.welcome-name {
    font-family: 'Syne', sans-serif;
    font-size: 32px; font-weight: 900;
    line-height: 1.15;
    color: #fff;
    position: relative; z-index: 2;
    text-shadow: 0 0 40px rgba(99,102,241,0.5);
    animation: slideIn 0.7s 0.4s cubic-bezier(0.16,1,0.3,1) both;
}

.welcome-name span {
    background: linear-gradient(90deg, #a5b4fc, #67e8f9);
    -webkit-background-clip: text; -webkit-text-fill-color: transparent;
    background-clip: text;
}

.welcome-sub {
    font-size: 13px; font-weight: 300;
    color: rgba(255,255,255,0.45);
    margin-top: 7px;
    position: relative; z-index: 2;
    animation: slideIn 0.7s 0.5s cubic-bezier(0.16,1,0.3,1) both;
}

.pills {
    display: flex; gap: 8px; margin-top: 20px;
    position: relative; z-index: 2;
    animation: slideIn 0.7s 0.55s cubic-bezier(0.16,1,0.3,1) both;
}

.pill {
    display: flex; align-items: center; gap: 5px;
    background: rgba(255,255,255,0.06);
    border: 1px solid rgba(255,255,255,0.1);
    border-radius: 50px;
    padding: 5px 12px;
    font-size: 12px; font-weight: 500; color: rgba(255,255,255,0.6);
}

.pill svg {
    width: 12px; height: 12px; fill: none;
    stroke: rgba(255,255,255,0.5); stroke-width: 2;
    stroke-linecap: round; stroke-linejoin: round;
}

@keyframes slideIn {
    from { opacity:0; transform: translateX(-18px); }
    to   { opacity:1; transform: translateX(0); }
}

@keyframes popIn {
    from { opacity:0; transform: scale(0.7) translateY(8px); }
    to   { opacity:1; transform: scale(1) translateY(0); }
}

/* ── Card body ── */
.card-body {
    padding: 26px 28px 30px;
    background: rgba(0,0,0,0.15);
}

.section-label {
    font-size: 10px; font-weight: 600;
    color: rgba(255,255,255,0.25);
    letter-spacing: 2px; text-transform: uppercase;
    margin-bottom: 16px;
    animation: popIn 0.6s 0.6s both;
}

/* ── Grid ── */
.button-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 12px;
}

/* ── Base btn ── */
.btn {
    position: relative;
    display: block;
    border-radius: 18px;
    text-decoration: none;
    font-family: 'DM Sans', sans-serif;
    overflow: hidden;
    cursor: pointer; border: none;
    transition: transform 0.25s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.25s;
    transform-style: preserve-3d;
}

.btn:hover { transform: translateY(-5px) scale(1.03); }
.btn:active { transform: scale(0.97) translateY(0); }

/* shimmer */
.btn::before {
    content:'';
    position:absolute; top:0; left:-90%; width:55%; height:100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.12), transparent);
    transition: left 0.55s ease;
    z-index: 2;
}
.btn:hover::before { left: 145%; }

.btn-inner {
    display: flex; flex-direction: column;
    align-items: flex-start;
    padding: 20px 20px 18px;
    gap: 8px;
    position: relative; z-index: 1;
}

.icon-box {
    width: 40px; height: 40px; border-radius: 12px;
    background: rgba(255,255,255,0.15);
    display: flex; align-items: center; justify-content: center;
    transition: transform 0.3s ease, background 0.3s;
}

.btn:hover .icon-box { transform: scale(1.18) rotate(-7deg); background: rgba(255,255,255,0.22); }

.icon-box svg {
    width: 18px; height: 18px; fill: none;
    stroke: white; stroke-width: 2.2;
    stroke-linecap: round; stroke-linejoin: round;
}

.btn-label { font-size: 14px; font-weight: 700; color: #fff; }
.btn-desc  { font-size: 11px; font-weight: 300; color: rgba(255,255,255,0.6); }

/* ── Button themes ── */
.add {
    background: linear-gradient(135deg, #065f46, #059669);
    box-shadow: 0 6px 24px rgba(5,150,105,0.35);
    border: 1px solid rgba(52,211,153,0.2);
    animation: popIn 0.7s 0.65s cubic-bezier(0.16,1,0.3,1) both;
}
.add:hover { box-shadow: 0 16px 40px rgba(5,150,105,0.5); }

.products {
    background: linear-gradient(135deg, #3730a3, #6366f1);
    box-shadow: 0 6px 24px rgba(99,102,241,0.35);
    border: 1px solid rgba(165,180,252,0.2);
    animation: popIn 0.7s 0.72s cubic-bezier(0.16,1,0.3,1) both;
}
.products:hover { box-shadow: 0 16px 40px rgba(99,102,241,0.5); }

.delete {
    grid-column: span 2;
    background: linear-gradient(135deg, #7c2d12, #ea580c);
    box-shadow: 0 6px 24px rgba(234,88,12,0.3);
    border: 1px solid rgba(253,186,116,0.15);
    animation: popIn 0.7s 0.79s cubic-bezier(0.16,1,0.3,1) both;
}
.delete:hover { box-shadow: 0 16px 40px rgba(234,88,12,0.5); }

.delete .btn-inner {
    flex-direction: row;
    align-items: center;
    justify-content: center;
    gap: 14px;
    padding: 18px 22px;
}

.delete .btn-label,
.delete .btn-desc {
    text-align: left;
}

.logout {
    grid-column: span 2;
    background: linear-gradient(135deg, #1e1b4b, #312e81);
    box-shadow: 0 6px 24px rgba(49,46,129,0.4);
    border: 1px solid rgba(165,180,252,0.12);
    animation: popIn 0.7s 0.86s cubic-bezier(0.16,1,0.3,1) both;
}
.logout:hover { box-shadow: 0 16px 40px rgba(99,102,241,0.35); }

.logout .btn-inner {
    flex-direction: row;
    align-items: center;
    justify-content: space-between;
    padding: 16px 22px;
}

.logout-left { display: flex; align-items: center; gap: 12px; }
.logout-text { display: flex; flex-direction: column; gap: 2px; }

.logout-arrow {
    font-size: 20px; color: rgba(165,180,252,0.4);
    transition: transform 0.3s, color 0.3s;
}
.logout:hover .logout-arrow { transform: translateX(6px); color: #a5b4fc; }

/* ── Divider ── */
.divider {
    height: 1px;
    background: linear-gradient(90deg, transparent, rgba(99,102,241,0.2), rgba(20,184,166,0.2), transparent);
    margin: 22px 0 20px;
    animation: popIn 0.5s 0.62s both;
}

</style>
</head>

<body>

<div class="bg">
    <div class="orb o1"></div>
    <div class="orb o2"></div>
    <div class="orb o3"></div>
    <div class="orb o4"></div>
</div>

<div class="dashboard" id="card">

    <!-- Banner -->
    <div class="card-banner">
        <div class="banner-ring br1"></div>
        <div class="banner-ring br2"></div>
        <div class="banner-ring br3"></div>

        <div class="vendor-badge">
            <span class="vdot"></span>
            Vendor Dashboard
        </div>

        <div class="welcome-name">
            Hey, <span><%= user.getName() %></span>!
        </div>
        <div class="welcome-sub">Manage your store &middot; Grow your business on MyStore</div>

        <div class="pills">
            <div class="pill">
                <svg viewBox="0 0 24 24"><path d="M20 7H4a2 2 0 0 0-2 2v10a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2V9a2 2 0 0 0-2-2z"/><path d="M16 3H8L6 7h12l-2-4z"/></svg>
                My Store
            </div>
            <div class="pill">
                <svg viewBox="0 0 24 24"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
                Live &amp; Active
            </div>
        </div>
    </div>

    <!-- Body -->
    <div class="card-body">

        <div class="section-label">Quick Actions</div>

        <div class="button-grid">

            <a class="btn add" href="addProduct.jsp">
                <div class="btn-inner">
                    <div class="icon-box">
                        <svg viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                    </div>
                    <span class="btn-label">Add Product</span>
                    <span class="btn-desc">List a new item</span>
                </div>
            </a>

            <a class="btn products" href="vendorProducts">
                <div class="btn-inner">
                    <div class="icon-box">
                        <svg viewBox="0 0 24 24"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>
                    </div>
                    <span class="btn-label">My Products</span>
                    <span class="btn-desc">View &amp; manage</span>
                </div>
            </a>

            <a class="btn delete" href="vendorProducts">
                <div class="btn-inner">
                    <div class="icon-box">
                        <svg viewBox="0 0 24 24"><polyline points="3 6 5 6 21 6"/><path d="M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/><path d="M10 11v6"/><path d="M14 11v6"/><path d="M9 6V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/></svg>
                    </div>
                    <div style="display:flex;flex-direction:column;gap:2px;">
                        <span class="btn-label">Delete Product</span>
                        <span class="btn-desc">Remove a listing</span>
                    </div>
                </div>
            </a>

            <a class="btn logout" href="logout">
                <div class="btn-inner">
                    <div class="logout-left">
                        <div class="icon-box">
                            <svg viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                        </div>
                        <div class="logout-text">
                            <span class="btn-label">Logout</span>
                            <span class="btn-desc">End your session</span>
                        </div>
                    </div>
                    <span class="logout-arrow">&#8594;</span>
                </div>
            </a>

        </div>
    </div>
</div>

<script>
const card = document.getElementById('card');
document.addEventListener('mousemove', e => {
    card.style.transition = 'transform 0.1s ease';
    const r = card.getBoundingClientRect();
    const dx = (e.clientX - (r.left + r.width / 2)) / (r.width / 2);
    const dy = (e.clientY - (r.top + r.height / 2)) / (r.height / 2);
    card.style.transform = `perspective(1000px) rotateX(${-dy * 7}deg) rotateY(${dx * 7}deg)`;
});
document.addEventListener('mouseleave', () => {
    card.style.transition = 'transform 0.8s ease';
    card.style.transform = 'perspective(1000px) rotateX(0) rotateY(0)';
});
</script>

</body>
</html>
