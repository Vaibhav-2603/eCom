<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.User" %>
<%@ page import="enums.Role" %>

<%
    User admin = (User) session.getAttribute("loggedUser");
    if(admin == null || admin.getRole() != Role.ADMIN){
        response.sendRedirect("accessDenied.jsp");
        return;
    }
    List<User> vendors = (List<User>) request.getAttribute("vendors");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin - Vendor Management</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;800&family=Outfit:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
    :root {
        --cream: #faf8f5;
        --white: #ffffff;
        --ink: #1a1a2e;
        --ink-light: #4a4a6a;
        --ink-muted: #9090aa;
        --accent: #e85d26;
        --accent-soft: #fff0eb;
        --teal: #0d9488;
        --teal-soft: #e6faf8;
        --amber: #d97706;
        --amber-soft: #fffbeb;
        --rose: #e11d48;
        --rose-soft: #fff1f4;
        --border: #ebe8e2;
        --shadow-sm: 0 2px 8px rgba(26,26,46,0.06);
        --shadow-md: 0 8px 32px rgba(26,26,46,0.10);
    }
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    body { font-family: 'Outfit', sans-serif; background: var(--cream); color: var(--ink); min-height: 100vh; }

    .navbar {
        background: var(--white);
        border-bottom: 1px solid var(--border);
        padding: 0 48px;
        height: 64px;
        display: flex; align-items: center; justify-content: space-between;
        position: sticky; top: 0; z-index: 100;
        box-shadow: var(--shadow-sm);
    }
    .navbar-brand { display: flex; align-items: center; gap: 12px; }
    .navbar-icon { width: 38px; height: 38px; background: var(--accent); border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 18px; box-shadow: 0 4px 12px rgba(232,93,38,0.3); }
    .navbar-title { font-family: 'Playfair Display', serif; font-size: 20px; font-weight: 700; color: var(--ink); }
    .navbar-title span { color: var(--accent); }
    .back-btn { display: flex; align-items: center; gap: 7px; text-decoration: none; color: var(--ink-light); font-size: 13px; font-weight: 500; padding: 8px 16px; border-radius: 8px; border: 1px solid var(--border); background: var(--white); transition: all 0.2s; }
    .back-btn:hover { background: var(--cream); color: var(--ink); border-color: #ccc; transform: translateX(-2px); }

    .page { max-width: 1200px; margin: 0 auto; padding: 44px 48px 80px; }
    .page-eyebrow { font-size: 11px; font-weight: 600; letter-spacing: 2.5px; text-transform: uppercase; color: var(--accent); margin-bottom: 6px; }
    .page-header { display: flex; align-items: flex-end; justify-content: space-between; margin-bottom: 32px; padding-bottom: 28px; border-bottom: 1px solid var(--border); }
    .page-header h1 { font-family: 'Playfair Display', serif; font-size: 34px; font-weight: 800; color: var(--ink); }
    .page-header p { font-size: 14px; color: var(--ink-muted); margin-top: 6px; font-weight: 300; }
    .count-pill { display: flex; align-items: center; gap: 8px; background: var(--accent-soft); border: 1px solid rgba(232,93,38,0.15); border-radius: 50px; padding: 8px 18px; font-size: 13px; font-weight: 600; color: var(--accent); }
    .count-dot { width: 8px; height: 8px; border-radius: 50%; background: var(--accent); animation: pulse 2s infinite; }
    @keyframes pulse { 0%, 100% { box-shadow: 0 0 0 0 rgba(232,93,38,0.4); } 50% { box-shadow: 0 0 0 5px rgba(232,93,38,0); } }

    .table-card { background: var(--white); border-radius: 18px; border: 1px solid var(--border); box-shadow: var(--shadow-md); overflow: hidden; }
    table { width: 100%; border-collapse: collapse; }
    thead { background: #f8f7f4; border-bottom: 1px solid var(--border); }
    th { padding: 14px 20px; text-align: left; font-size: 11px; font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase; color: var(--ink-muted); }
    td { padding: 16px 20px; font-size: 13.5px; color: var(--ink); border-bottom: 1px solid #f2f0ec; vertical-align: middle; }
    tbody tr:last-child td { border-bottom: none; }
    tbody tr:hover { background: #fdfcfb; }

    .user-cell { display: flex; align-items: center; gap: 12px; }
    .avatar { width: 38px; height: 38px; border-radius: 10px; background: linear-gradient(135deg, #e85d26, #f59e0b); display: flex; align-items: center; justify-content: center; font-size: 15px; font-weight: 700; color: white; flex-shrink: 0; box-shadow: 0 2px 8px rgba(232,93,38,0.25); }
    .user-name { font-weight: 600; color: var(--ink); font-size: 14px; }
    .email-text { color: var(--ink-light); font-size: 13px; }

    .status-badge { display: inline-flex; align-items: center; gap: 5px; padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; }
    .status-badge::before { content: ''; width: 6px; height: 6px; border-radius: 50%; flex-shrink: 0; }
    .status-active { background: var(--teal-soft); color: var(--teal); border: 1px solid rgba(13,148,136,0.2); }
    .status-active::before { background: var(--teal); }
    .status-pending { background: var(--amber-soft); color: var(--amber); border: 1px solid rgba(217,119,6,0.2); }
    .status-pending::before { background: var(--amber); }
    .status-blocked { background: var(--rose-soft); color: var(--rose); border: 1px solid rgba(225,29,72,0.2); }
    .status-blocked::before { background: var(--rose); }

    .actions { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }
    .btn { display: inline-flex; align-items: center; gap: 5px; padding: 6px 14px; border-radius: 8px; font-size: 12px; font-weight: 600; font-family: 'Outfit', sans-serif; text-decoration: none; cursor: pointer; transition: transform 0.18s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.18s; white-space: nowrap; border: none; }
    .btn:hover { transform: translateY(-2px) scale(1.04); }
    .btn-approve { background: var(--teal-soft); color: var(--teal); border: 1px solid rgba(13,148,136,0.2); }
    .btn-approve:hover { box-shadow: 0 4px 12px rgba(13,148,136,0.2); }
    .btn-block { background: var(--amber-soft); color: var(--amber); border: 1px solid rgba(217,119,6,0.2); }
    .btn-block:hover { box-shadow: 0 4px 12px rgba(217,119,6,0.2); }
    .btn-delete { background: var(--rose-soft); color: var(--rose); border: 1px solid rgba(225,29,72,0.2); }
    .btn-delete:hover { box-shadow: 0 4px 12px rgba(225,29,72,0.2); }

    .empty-state { text-align: center; padding: 64px 32px; color: var(--ink-muted); }
    .empty-icon { font-size: 40px; margin-bottom: 14px; }
    </style>
</head>

<body>

<nav class="navbar">
    <div class="navbar-brand">
        <div class="navbar-icon">⚙</div>
        <div class="navbar-title">My<span>Store</span> Admin</div>
    </div>
    <a class="back-btn" href="adminDashboard.jsp">← Back to Dashboard</a>
</nav>

<div class="page">

    <div class="page-header">
        <div>
            <div class="page-eyebrow">Management Console</div>
            <h1>Vendor Management</h1>
            <p>Approve pending vendors, block or remove existing ones</p>
        </div>
        <div class="count-pill">
            <span class="count-dot"></span>
            <%= (vendors != null ? vendors.size() : 0) %> Vendors Registered
        </div>
    </div>

    <div class="table-card">
        <table>
            <thead>
                <tr>
                    <th>Vendor</th>
                    <th>Email</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>

            <%
            if(vendors != null && !vendors.isEmpty()){
                for(User v : vendors){
                    String initial = v.getName() != null && !v.getName().isEmpty()
                        ? String.valueOf(v.getName().charAt(0)).toUpperCase() : "?";
                    String statusClass = v.isActive() ? "status-active" : "status-pending";
                    String statusLabel = v.isActive() ? "Active" : "Pending Approval";
            %>
            <tr>
                <td>
                    <div class="user-cell">
                        <div class="avatar"><%= initial %></div>
                        <div class="user-name"><%= v.getName() %></div>
                    </div>
                </td>
                <td><span class="email-text"><%= v.getEmail() %></span></td>
                <td>
                    <span class="status-badge <%= statusClass %>"><%= statusLabel %></span>
                </td>
                <td>
                    <div class="actions">
                        <% if(!v.isActive()){ %>
                        <form action="adminVendors" method="post" style="display:inline;">
                            <input type="hidden" name="userId" value="<%= v.getId() %>">
                            <button class="btn btn-approve" name="action" value="approve">✓ Approve</button>
                        </form>
                        <% } else { %>
                        <form action="adminVendors" method="post" style="display:inline;">
                            <input type="hidden" name="userId" value="<%= v.getId() %>">
                            <button class="btn btn-block" name="action" value="block">🔒 Block</button>
                        </form>
                        <% } %>
                        <form action="adminVendors" method="post" style="display:inline;"
                              onsubmit="return confirm('Delete this vendor?')">
                            <input type="hidden" name="userId" value="<%= v.getId() %>">
                            <button class="btn btn-delete" name="action" value="delete">🗑 Delete</button>
                        </form>
                    </div>
                </td>
            </tr>
            <%  } } else { %>
            <tr>
                <td colspan="4">
                    <div class="empty-state">
                        <div class="empty-icon">🏪</div>
                        <p>No vendors registered yet.</p>
                    </div>
                </td>
            </tr>
            <% } %>

            </tbody>
        </table>
    </div>

</div>

<script>
document.querySelectorAll('tbody tr').forEach((row, i) => {
    row.style.opacity = '0';
    row.style.transform = 'translateY(10px)';
    row.style.transition = `opacity 0.35s ease ${i*45}ms, transform 0.35s ease ${i*45}ms`;
    requestAnimationFrame(() => { row.style.opacity = '1'; row.style.transform = 'translateY(0)'; });
});
</script>

</body>
</html>
