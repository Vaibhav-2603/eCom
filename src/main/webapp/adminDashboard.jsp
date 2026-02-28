<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.User" %>
<%@ page import="enums.Role" %>

<%
/* ===== Disable Browser Cache ===== */
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);

/* ===== Session Check ===== */
User user = (User) session.getAttribute("loggedUser");

if(user == null){
    response.sendRedirect(request.getContextPath() + "/index.jsp");
    return;
}

if(user.getRole() != Role.ADMIN){
    response.sendRedirect(request.getContextPath() + "/index.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - MyStore</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">

<style>

:root {
    --cyan: #00e5ff;
    --pink: #ff3cac;
    --purple: #784ba0;
    --green: #00f5a0;
    --card-bg: rgba(255,255,255,0.06);
    --border: rgba(255,255,255,0.12);
}

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

body {
    font-family: 'DM Sans', sans-serif;
    background: #080b14;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    perspective: 1000px;
}

/* ── Animated Background ── */
.bg {
    position: fixed; inset: 0; z-index: 0;
    overflow: hidden;
}

.orb {
    position: absolute;
    border-radius: 50%;
    filter: blur(80px);
    opacity: 0.35;
    animation: drift 12s ease-in-out infinite alternate;
}

.orb-1 { width: 500px; height: 500px; background: radial-gradient(circle, #ff3cac, transparent); top: -100px; left: -100px; animation-duration: 14s; }
.orb-2 { width: 400px; height: 400px; background: radial-gradient(circle, #00e5ff, transparent); bottom: -80px; right: -80px; animation-duration: 10s; animation-delay: -4s; }
.orb-3 { width: 300px; height: 300px; background: radial-gradient(circle, #784ba0, transparent); top: 40%; left: 50%; transform: translate(-50%,-50%); animation-duration: 8s; animation-delay: -2s; }
.orb-4 { width: 200px; height: 200px; background: radial-gradient(circle, #00f5a0, transparent); top: 20%; right: 20%; animation-duration: 11s; animation-delay: -6s; }

@keyframes drift {
    from { transform: translate(0, 0) scale(1); }
    to   { transform: translate(40px, 30px) scale(1.1); }
}

/* Grid overlay */
.bg::after {
    content: '';
    position: absolute; inset: 0;
    background-image:
        linear-gradient(rgba(255,255,255,0.02) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,0.02) 1px, transparent 1px);
    background-size: 60px 60px;
}

/* ── Dashboard Card ── */
.dashboard {
    position: relative;
    z-index: 10;
    width: 560px;
    padding: 50px 50px 45px;
    border-radius: 32px;
    background: rgba(255,255,255,0.04);
    border: 1px solid var(--border);
    backdrop-filter: blur(30px) saturate(1.5);
    box-shadow:
        0 0 0 1px rgba(255,255,255,0.05),
        0 40px 80px rgba(0,0,0,0.6),
        0 0 120px rgba(255,60,172,0.08),
        inset 0 1px 0 rgba(255,255,255,0.1);
    animation: cardIn 0.8s cubic-bezier(0.16,1,0.3,1) both;
    transform-style: preserve-3d;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.dashboard:hover {
    box-shadow:
        0 0 0 1px rgba(255,255,255,0.08),
        0 60px 100px rgba(0,0,0,0.7),
        0 0 160px rgba(0,229,255,0.1),
        inset 0 1px 0 rgba(255,255,255,0.12);
}

@keyframes cardIn {
    from { opacity:0; transform: translateY(60px) rotateX(8deg); }
    to   { opacity:1; transform: translateY(0) rotateX(0deg); }
}

/* ── Header ── */
.crown-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: linear-gradient(90deg, rgba(255,60,172,0.15), rgba(0,229,255,0.15));
    border: 1px solid rgba(255,255,255,0.1);
    border-radius: 50px;
    padding: 6px 16px;
    font-size: 12px;
    font-family: 'DM Sans', sans-serif;
    font-weight: 500;
    color: rgba(255,255,255,0.6);
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 20px;
    animation: cardIn 0.8s 0.1s cubic-bezier(0.16,1,0.3,1) both;
}

.crown-badge .dot {
    width: 6px; height: 6px;
    background: var(--green);
    border-radius: 50%;
    animation: blink 2s ease-in-out infinite;
}

@keyframes blink {
    0%,100% { opacity:1; box-shadow:0 0 6px var(--green); }
    50%      { opacity:0.4; box-shadow:none; }
}

h2 {
    font-family: 'Syne', sans-serif;
    font-size: 38px;
    font-weight: 800;
    line-height: 1.1;
    margin-bottom: 10px;
    background: linear-gradient(135deg, #ffffff 0%, #a0c4ff 40%, var(--pink) 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
    animation: cardIn 0.8s 0.15s cubic-bezier(0.16,1,0.3,1) both;
}

.subtitle {
    font-size: 14px;
    color: rgba(255,255,255,0.4);
    margin-bottom: 40px;
    font-weight: 300;
    animation: cardIn 0.8s 0.2s cubic-bezier(0.16,1,0.3,1) both;
}

/* ── Divider ── */
.divider {
    height: 1px;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.1), transparent);
    margin-bottom: 35px;
    animation: cardIn 0.8s 0.25s cubic-bezier(0.16,1,0.3,1) both;
}

/* ── Button Grid ── */
.button-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
}

/* ── Base Button ── */
.btn {
    position: relative;
    padding: 26px 22px;
    border-radius: 20px;
    text-decoration: none;
    font-weight: 500;
    font-size: 14px;
    font-family: 'DM Sans', sans-serif;
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
    overflow: hidden;
    cursor: pointer;
    transition: transform 0.25s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.25s ease;
    border: 1px solid rgba(255,255,255,0.08);
    transform-style: preserve-3d;
}

.btn::before {
    content: '';
    position: absolute; inset: 0;
    border-radius: inherit;
    background: linear-gradient(135deg, rgba(255,255,255,0.12) 0%, transparent 60%);
    opacity: 0;
    transition: opacity 0.3s ease;
}

.btn:hover::before { opacity: 1; }

.btn:hover {
    transform: translateY(-6px) scale(1.02);
}

.btn:active {
    transform: translateY(-2px) scale(0.98);
}

.btn-icon {
    width: 36px;
    height: 36px;
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: rgba(255,255,255,0.12);
    transition: transform 0.3s ease;
}

.btn:hover .btn-icon {
    transform: scale(1.15) rotate(-5deg);
}

.btn-icon svg {
    width: 18px;
    height: 18px;
    fill: none;
    stroke: white;
    stroke-width: 2;
    stroke-linecap: round;
    stroke-linejoin: round;
}

.btn-label {
    font-size: 15px;
    font-weight: 600;
    color: white;
    display: block;
}

.btn-desc {
    font-size: 11px;
    font-weight: 300;
    opacity: 0.6;
    color: white;
    display: block;
}

/* Shimmer sweep */
.btn::after {
    content: '';
    position: absolute;
    top: 0; left: -100%;
    width: 60%; height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.08), transparent);
    transition: left 0.5s ease;
}
.btn:hover::after { left: 150%; }

/* ── Color Themes ── */
.users {
    background: linear-gradient(135deg, #1a1060, #3b27d4);
    box-shadow: 0 8px 32px rgba(59,39,212,0.3), inset 0 1px 0 rgba(255,255,255,0.12);
    animation: cardIn 0.8s 0.3s cubic-bezier(0.16,1,0.3,1) both;
}
.users:hover { box-shadow: 0 20px 50px rgba(99,102,241,0.5), inset 0 1px 0 rgba(255,255,255,0.15); }

.products {
    background: linear-gradient(135deg, #003d2b, #00b86b);
    box-shadow: 0 8px 32px rgba(0,184,107,0.3), inset 0 1px 0 rgba(255,255,255,0.12);
    animation: cardIn 0.8s 0.35s cubic-bezier(0.16,1,0.3,1) both;
}
.products:hover { box-shadow: 0 20px 50px rgba(0,245,160,0.45), inset 0 1px 0 rgba(255,255,255,0.15); }

.vendor {
    background: linear-gradient(135deg, #2a1a00, #d97706);
    box-shadow: 0 8px 32px rgba(217,119,6,0.3), inset 0 1px 0 rgba(255,255,255,0.12);
    animation: cardIn 0.8s 0.4s cubic-bezier(0.16,1,0.3,1) both;
}
.vendor:hover { box-shadow: 0 20px 50px rgba(251,191,36,0.5), inset 0 1px 0 rgba(255,255,255,0.15); }

.logout {
    grid-column: span 2;
    flex-direction: row;
    align-items: center;
    justify-content: space-between;
    padding: 20px 24px;
    background: linear-gradient(135deg, #2a0010, #c0143c);
    box-shadow: 0 8px 32px rgba(192,20,60,0.3), inset 0 1px 0 rgba(255,255,255,0.1);
    animation: cardIn 0.8s 0.5s cubic-bezier(0.16,1,0.3,1) both;
}
.logout:hover { box-shadow: 0 20px 50px rgba(239,68,68,0.5), inset 0 1px 0 rgba(255,255,255,0.15); }
.logout .btn-text { display:flex; flex-direction:column; gap:2px; }
.logout .btn-arrow {
    font-size: 20px;
    color: rgba(255,255,255,0.45);
    font-family: monospace;
    transition: transform 0.3s ease, color 0.3s ease;
}
.logout:hover .btn-arrow { transform: translateX(6px); color: white; }

/* ── Floating particles ── */
.particles { position: fixed; inset: 0; z-index: 1; pointer-events: none; }
.particle {
    position: absolute;
    border-radius: 50%;
    opacity: 0;
    animation: float-up linear infinite;
}

@keyframes float-up {
    0%   { transform: translateY(100vh) scale(0); opacity: 0; }
    10%  { opacity: 0.6; }
    90%  { opacity: 0.3; }
    100% { transform: translateY(-10vh) scale(1.5); opacity: 0; }
}

</style>
</head>

<body>

<!-- Background -->
<div class="bg">
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <div class="orb orb-3"></div>
    <div class="orb orb-4"></div>
</div>

<!-- Particles -->
<div class="particles" id="particles"></div>

<!-- Dashboard -->
<div class="dashboard" id="dashboard">

    <div class="crown-badge">
        <span class="dot"></span>
        System Online
    </div>

    <h2>Welcome Back,<br>Admin</h2>
    <p class="subtitle">Full control panel &middot; MyStore Management System</p>

    <div class="divider"></div>

    <div class="button-grid">

        <a class="btn users" href="adminUsers">
            <span class="btn-icon">
                <svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
            </span>
            <span class="btn-label">Manage Users</span>
            <span class="btn-desc">View &amp; edit accounts</span>
        </a>

        <a class="btn products" href="products">
            <span class="btn-icon">
                <svg viewBox="0 0 24 24"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>
            </span>
            <span class="btn-label">Manage Products</span>
            <span class="btn-desc">Inventory &amp; listings</span>
        </a>

        <a class="btn vendor" href="adminVendors">
            <span class="btn-icon">
                <svg viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
            </span>
            <span class="btn-label">Manage Vendors</span>
            <span class="btn-desc">View &amp; edit vendors</span>
        </a>

        <a class="btn logout" href="logout">
            <span class="btn-icon">
                <svg viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
            </span>
            <div class="btn-text">
                <span class="btn-label">Logout</span>
                <span class="btn-desc">End your session</span>
            </div>
            <span class="btn-arrow">&#8594;</span>
        </a>

    </div>

</div>

<script>
// Floating particles
const container = document.getElementById('particles');
for(let i = 0; i < 35; i++){
    const p = document.createElement('div');
    p.className = 'particle';
    p.style.cssText = `
        left: ${Math.random()*100}%;
        width: ${1 + Math.random()*2}px;
        height: ${1 + Math.random()*2}px;
        animation-duration: ${6 + Math.random()*12}s;
        animation-delay: ${Math.random()*12}s;
        background: hsl(${Math.random()*360},80%,70%);
    `;
    container.appendChild(p);
}

// 3D tilt on mouse move
const card = document.getElementById('dashboard');
document.addEventListener('mousemove', e => {
    const rect = card.getBoundingClientRect();
    const cx = rect.left + rect.width / 2;
    const cy = rect.top + rect.height / 2;
    const dx = (e.clientX - cx) / (rect.width / 2);
    const dy = (e.clientY - cy) / (rect.height / 2);
    const maxTilt = 8;
    card.style.transform = `perspective(1000px) rotateX(${-dy * maxTilt}deg) rotateY(${dx * maxTilt}deg)`;
});

document.addEventListener('mouseleave', () => {
    card.style.transition = 'transform 0.6s ease';
    card.style.transform = 'perspective(1000px) rotateX(0) rotateY(0)';
});
</script>

</body>
</html>
