<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="entity.Order" %>
<%@ page import="entity.User" %>

<%
    User user = (User) session.getAttribute("loggedUser");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }

    List<Order> orders =
            (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<title>My Orders</title>

<style>

body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    background:#f1f5f9;
}

.container{
    width:90%;
    margin:40px auto;
}

h2{
    text-align:center;
    margin-bottom:30px;
}

.card{
    background:white;
    padding:20px;
    border-radius:15px;
    margin-bottom:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
}

.card h4{
    margin:0 0 10px 0;
}

.card p{
    margin:5px 0;
    font-size:14px;
    color:#555;
}

.empty{
    text-align:center;
    margin-top:50px;
    font-size:18px;
    color:#777;
}

.back{
    text-align:center;
    margin-top:30px;
}

.back a{
    text-decoration:none;
    padding:10px 20px;
    background:#0f172a;
    color:white;
    border-radius:25px;
}

</style>
</head>

<body>

<div class="container">

<h2>🧾 My Order History</h2>

<%
if(orders != null && !orders.isEmpty()){
    for(Order o : orders){
%>

<div class="card">
    <h4><%= o.getProduct().getName() %></h4>
    <p>Quantity: <%= o.getQuantity() %></p>
    <p>Total Price: ₹ <%= o.getTotalPrice() %></p>
    <p>Date: <%= o.getOrderDate() %></p>
</div>

<%
    }
} else {
%>

<div class="empty">
    You have not placed any orders yet.
</div>

<%
}
%>

<div class="back">
    <a href="index.jsp">Back to Home</a>
</div>

</div>

</body>
</html>