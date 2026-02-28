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
<title>Vendor Dashboard</title>

<style>

body{
    margin:0;
    font-family:Arial, sans-serif;
    background:#f4f6f8;
}

/* NAVBAR */
.navbar{
    background:linear-gradient(90deg,#ff6a00,#ff3c00);
    padding:15px 30px;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.navbar h2{
    margin:0;
}

/* MAIN CONTAINER */
.container{
    width:90%;
    margin:40px auto;
    text-align:center;
}

/* WELCOME BOX */
.welcome-box{
    background:white;
    padding:25px;
    border-radius:12px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
    margin-bottom:30px;
}

.welcome-box h3{
    margin:0;
    color:#ff3c00;
}

/* DASHBOARD CARDS */
.dashboard-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
    gap:25px;
}

.card{
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.08);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-6px);
    box-shadow:0 15px 30px rgba(0,0,0,0.15);
}

.card h4{
    margin:10px 0;
}

.btn{
    display:inline-block;
    margin-top:15px;
    padding:8px 18px;
    border-radius:20px;
    text-decoration:none;
    font-size:13px;
    font-weight:bold;
    background:linear-gradient(45deg,#ff6a00,#ff3c00);
    color:white;
    transition:0.3s;
}

.btn:hover{
    opacity:0.85;
    transform:scale(1.05);
}

.logout{
    background:#6c757d;
}

</style>

</head>
<body>

<div class="navbar">
    <h2>📦 Vendor Panel</h2>
    <a href="logout" style="color:white;text-decoration:none;">Logout</a>
</div>

<div class="container">

    <div class="welcome-box">
        <h3>Welcome, <%= user.getName() %> 👋</h3>
        <p>Manage your products and grow your store.</p>
    </div>

    <div class="dashboard-grid">

        <div class="card">
            <h4>➕ Add Product</h4>
            <p>Create and list new products for customers.</p>
            <a class="btn" href="addProduct.jsp">Add Now</a>
        </div>

        <div class="card">
            <h4>📋 My Products</h4>
            <p>View, update or remove your products.</p>
            <a class="btn" href="vendorProducts">Manage</a>
        </div>

        <div class="card">
            <h4>🚪 Logout</h4>
            <p>Sign out from vendor account.</p>
            <a class="btn logout" href="logout">Logout</a>
        </div>

    </div>

</div>

</body>
</html>