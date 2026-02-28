<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ page import="entity.User" %>

<%
    // Collect error details from error page attributes (set by container)
    Integer statusCode  = (Integer)  request.getAttribute("jakarta.servlet.error.status_code");
    String  errorMsg    = (String)   request.getAttribute("jakarta.servlet.error.message");
    Throwable throwable = (Throwable) request.getAttribute("jakarta.servlet.error.exception");

    // Fallback: honour any manually-passed message attribute
    if (errorMsg == null || errorMsg.trim().isEmpty()) {
        errorMsg = (String) request.getAttribute("errorMessage");
    }

    // Human-readable status label
    String statusLabel = "Error";
    String friendlyMsg = "Something went wrong. Please try again or go back to the homepage.";

    if (statusCode != null) {
        switch (statusCode) {
            case 400: statusLabel = "Bad Request";          friendlyMsg = "The request could not be understood by the server."; break;
            case 403: statusLabel = "Access Denied";        friendlyMsg = "You don't have permission to access this resource."; break;
            case 404: statusLabel = "Page Not Found";       friendlyMsg = "The page you're looking for doesn't exist or has been moved."; break;
            case 405: statusLabel = "Method Not Allowed";   friendlyMsg = "The HTTP method used is not allowed for this resource."; break;
            case 500: statusLabel = "Internal Server Error";friendlyMsg = "An unexpected error occurred on the server. Our team has been notified."; break;
            default:  statusLabel = "Error " + statusCode; break;
        }
    }

    if (errorMsg != null && !errorMsg.trim().isEmpty()) {
        friendlyMsg = errorMsg;
    }

    User user = null;
    try {
        jakarta.servlet.http.HttpSession sess = request.getSession(false);
        if (sess != null) user = (User) sess.getAttribute("loggedUser");
    } catch (Exception ignored) {}

    String homeLink = "index.jsp";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><%= statusLabel %> – MyStore</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

body {
    font-family: 'DM Sans', sans-serif;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 24px;
    background: #f1f5f9;
    position: relative;
    overflow: hidden;
}

/* Layered background matching app theme */
body::before {
    content: '';
    position: fixed; inset: 0;
    background:
        radial-gradient(ellipse 80% 60% at 10% 20%,  rgba(239,68,68,0.08)   0%, transparent 60%),
        radial-gradient(ellipse 60% 80% at 90% 80%,  rgba(245,158,11,0.07)  0%, transparent 60%),
        radial-gradient(ellipse 100% 100% at 50% 50%, #f1f5f9 0%, #e2e8f0 100%);
    z-index: 0;
}

body::after {
    content: '';
    position: fixed; inset: 0; z-index: 0;
    background-image: radial-gradient(circle, rgba(15,23,42,0.04) 1px, transparent 1px);
    background-size: 28px 28px;
}

/* ── Card ── */
.error-card {
    position: relative; z-index: 10;
    background: white;
    border-radius: 28px;
    padding: 52px 44px;
    max-width: 480px; width: 100%;
    text-align: center;
    box-shadow: 0 32px 80px rgba(15,23,42,0.1), 0 8px 24px rgba(0,0,0,0.06);
    border: 1px solid rgba(226,232,240,0.8);
    animation: popIn 0.6s cubic-bezier(0.34,1.56,0.64,1) both;
}

@keyframes popIn {
    from { opacity: 0; transform: scale(0.9) translateY(30px); }
    to   { opacity: 1; transform: scale(1) translateY(0); }
}

/* ── Status code big number ── */
.status-code {
    font-family: 'Syne', sans-serif;
    font-size: 80px;
    font-weight: 800;
    line-height: 1;
    background: linear-gradient(135deg, #ef4444, #f97316);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
    margin-bottom: 8px;
    animation: fadeUp 0.5s 0.1s both;
}

/* ── Icon ── */
.error-icon {
    font-size: 52px;
    margin-bottom: 12px;
    display: block;
    animation: bounce 0.7s 0.2s cubic-bezier(0.34,1.56,0.64,1) both;
}

@keyframes bounce {
    from { opacity: 0; transform: scale(0.5); }
    to   { opacity: 1; transform: scale(1); }
}

/* ── Title ── */
.error-title {
    font-family: 'Syne', sans-serif;
    font-size: 26px;
    font-weight: 800;
    color: #0f172a;
    margin-bottom: 12px;
    animation: fadeUp 0.5s 0.2s both;
}

/* ── Message ── */
.error-message {
    font-size: 15px;
    color: #475569;
    font-weight: 400;
    line-height: 1.6;
    margin-bottom: 28px;
    padding: 0 8px;
    animation: fadeUp 0.5s 0.3s both;
}

/* ── Divider ── */
.divider {
    height: 1px;
    background: linear-gradient(90deg, transparent, #e2e8f0, transparent);
    margin: 0 0 24px;
    animation: fadeUp 0.5s 0.35s both;
}

/* ── Buttons ── */
.btn-group {
    display: flex;
    gap: 12px;
    justify-content: center;
    flex-wrap: wrap;
    animation: fadeUp 0.5s 0.4s both;
}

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
    cursor: pointer;
    border: none;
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

/* ── Technical detail (collapsed) ── */
.tech-detail {
    margin-top: 20px;
    animation: fadeUp 0.5s 0.45s both;
}

.tech-detail summary {
    font-size: 12px;
    color: #94a3b8;
    cursor: pointer;
    user-select: none;
    list-style: none;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 5px;
}
.tech-detail summary::-webkit-details-marker { display: none; }
.tech-detail summary::before { content: '▶'; font-size: 8px; transition: transform 0.2s; }
.tech-detail[open] summary::before { transform: rotate(90deg); }

.tech-pre {
    margin-top: 12px;
    background: #f8fafc;
    border: 1px solid #e2e8f0;
    border-radius: 10px;
    padding: 14px;
    font-size: 11px;
    color: #64748b;
    text-align: left;
    white-space: pre-wrap;
    word-break: break-all;
    max-height: 150px;
    overflow-y: auto;
}

@keyframes fadeUp {
    from { opacity: 0; transform: translateY(12px); }
    to   { opacity: 1; transform: translateY(0); }
}
</style>
</head>

<body>
<div class="error-card">

    <%-- Show numeric code if present, otherwise icon --%>
    <% if (statusCode != null && statusCode != 500) { %>
        <div class="status-code"><%= statusCode %></div>
    <% } else { %>
        <span class="error-icon">⚠️</span>
    <% } %>

    <h1 class="error-title"><%= statusLabel %></h1>

    <p class="error-message"><%= friendlyMsg %></p>

    <div class="divider"></div>

    <div class="btn-group">
        <a class="btn btn-primary" href="<%= homeLink %>">🏠 Go to Home</a>
        <a class="btn btn-secondary" href="javascript:history.back()">← Go Back</a>
    </div>

    <%-- Collapsed technical detail for developers (hidden in production) --%>
    <% if (throwable != null) { %>
    <details class="tech-detail">
        <summary>Technical details</summary>
        <pre class="tech-pre"><%= throwable.getClass().getName() %>: <%= throwable.getMessage() != null ? throwable.getMessage() : "No message" %></pre>
    </details>
    <% } %>

</div>
</body>
</html>
