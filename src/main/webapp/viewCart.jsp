<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="java.util.*" %>
<%@ page import="entity.Product" %>
<%@ page import="entity.User" %>

<%
    User user = (User) session.getAttribute("loggedUser");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String, Object>> items =
        (List<Map<String, Object>>) request.getAttribute("items");

    double total = 0;
%>

<!DOCTYPE html>
<html>
<head>
<title>My Cart</title>

<style>

body{
    margin:0;
    font-family:Arial, sans-serif;
    background:#f4f6f8;
}

.navbar{
    background:linear-gradient(90deg,#ff6a00,#ff3c00);
    padding:14px 30px;
    color:white;
    display:flex;
    justify-content:space-between;
}

.navbar a{
    color:white;
    text-decoration:none;
    font-size:14px;
}

.container{
    width:90%;
    margin:30px auto;
}

h2{
    text-align:center;
    margin-bottom:25px;
}

.cart-item{
    background:white;
    padding:15px;
    border-radius:12px;
    box-shadow:0 4px 12px rgba(0,0,0,0.08);
    margin-bottom:15px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.item-info{
    flex:2;
}

.item-info h4{
    margin:0 0 5px 0;
}

.price{
    color:#ff3c00;
    font-weight:bold;
}

.quantity{
    background:#ff3c00;
    color:white;
    padding:5px 10px;
    border-radius:15px;
    font-size:12px;
}

.total-box{
    margin-top:25px;
    background:white;
    padding:20px;
    border-radius:12px;
    box-shadow:0 4px 12px rgba(0,0,0,0.1);
    text-align:right;
}

.total-box h3{
    margin:0 0 10px 0;
}

.btn{
    padding:8px 18px;
    border-radius:20px;
    text-decoration:none;
    font-size:13px;
    font-weight:bold;
    margin-left:10px;
}

.btn-primary{
    background:linear-gradient(45deg,#ff6a00,#ff3c00);
    color:white;
}

.btn-secondary{
    background:#6c757d;
    color:white;
}

.btn:hover{
    opacity:0.85;
}

.empty{
    text-align:center;
    margin-top:50px;
    font-size:18px;
    color:#777;
}

</style>
</head>

<body>

<div class="navbar">
    <b>🛒 MyStore</b>
    <a href="<%= request.getContextPath() %>/products">Continue Shopping</a>
</div>

<div class="container">

<h2>My Cart</h2>

<%
if(items != null && !items.isEmpty()){
    for(Map<String, Object> item : items){
        Product product = (Product) item.get("product");
        int quantity = (int) item.get("quantity");
        double subtotal = product.getPrice() * quantity;
        total += subtotal;
%>

<div class="cart-item">

    <div class="item-info">
        <h4><%= product.getName() %></h4>
        <div class="price">₹ <%= product.getPrice() %></div>
    </div>

    <div>
        <span class="quantity">Qty: <%= quantity %></span>
    </div>

    <div class="price">
        ₹ <%= subtotal %>
    </div>

</div>

<%
    }
%>

<div class="total-box">
    <h3>Total: ₹ <%= total %></h3>

    <a class="btn btn-secondary" href="<%= request.getContextPath() %>/products">
        Continue Shopping
    </a>

    <a class="btn btn-primary" href="<%= request.getContextPath() %>/placeOrder">
        Place Order
    </a>
</div>

<%
}else{
%>

<div class="empty">
    🛒 Your cart is empty.
    <br><br>
    <a class="btn btn-primary" href="<%= request.getContextPath() %>/products">Shop Now</a>
</div>

<%
}
%>

</div>

</body>
</html>