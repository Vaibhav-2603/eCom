<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
<title>Order Confirmed - MyStore</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
body {
    font-family: 'DM Sans', sans-serif;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #f0fdf4, #ecfdf5, #f0fdfa);
}

.card {
    background: white;
    border-radius: 28px;
    padding: 56px 48px;
    max-width: 460px; width: 100%;
    text-align: center;
    box-shadow: 0 32px 80px rgba(22,163,74,0.15), 0 8px 24px rgba(0,0,0,0.06);
    border: 1px solid rgba(22,163,74,0.15);
    animation: popIn 0.7s cubic-bezier(0.34,1.56,0.64,1) both;
}

@keyframes popIn {
    from { opacity:0; transform: scale(0.8) translateY(30px); }
    to   { opacity:1; transform: scale(1) translateY(0); }
}

.icon-wrap {
    width: 90px; height: 90px;
    background: linear-gradient(135deg, #16a34a, #22c55e);
    border-radius: 50%;
    display: flex; align-items: center; justify-content: center;
    margin: 0 auto 28px;
    font-size: 42px;
    box-shadow: 0 12px 32px rgba(22,163,74,0.35);
    animation: bounceIn 0.8s 0.3s cubic-bezier(0.34,1.56,0.64,1) both;
}

@keyframes bounceIn {
    from { opacity:0; transform:scale(0.5); }
    to   { opacity:1; transform:scale(1); }
}

.title {
    font-family: 'Syne', sans-serif;
    font-size: 30px; font-weight: 800;
    color: #15803d;
    margin-bottom: 10px;
    animation: fadeUp 0.6s 0.5s both;
}

.subtitle {
    font-size: 15px; color: #4b5563; font-weight: 300;
    margin-bottom: 6px;
    animation: fadeUp 0.6s 0.6s both;
}

.order-confirmed-badge {
    display: inline-block;
    background: linear-gradient(135deg, #dcfce7, #bbf7d0);
    border: 1px solid #86efac;
    border-radius: 50px;
    padding: 6px 20px;
    font-size: 13px; font-weight: 700;
    color: #15803d;
    letter-spacing: 1px;
    text-transform: uppercase;
    margin: 16px 0 28px;
    animation: fadeUp 0.6s 0.7s both;
}

.btn-group { display: flex; gap: 12px; flex-wrap: wrap; justify-content: center; animation: fadeUp 0.6s 0.8s both; }

.btn {
    display: inline-flex; align-items: center; gap: 7px;
    padding: 13px 24px; border-radius: 14px;
    font-size: 14px; font-weight: 600;
    font-family: 'DM Sans', sans-serif;
    text-decoration: none; cursor: pointer; border: none;
    transition: transform 0.2s cubic-bezier(0.34,1.56,0.64,1), box-shadow 0.2s;
}
.btn:hover { transform: translateY(-3px) scale(1.03); }

.btn-primary {
    background: linear-gradient(135deg, #16a34a, #22c55e);
    color: white;
    box-shadow: 0 4px 16px rgba(22,163,74,0.3);
}
.btn-primary:hover { box-shadow: 0 10px 28px rgba(22,163,74,0.4); }
.btn-secondary {
    background: #f1f5f9; color: #475569;
    border: 1px solid #e2e8f0;
}
.btn-secondary:hover { background: #e2e8f0; }

@keyframes fadeUp { from{opacity:0;transform:translateY(14px);}to{opacity:1;transform:translateY(0);} }
</style>
</head>

<body>

<div class="card">
    <div class="icon-wrap">🎉</div>

    <h1 class="title">Order Confirmed!</h1>
    <p class="subtitle">Your order has been placed and is being processed.</p>
    <div class="order-confirmed-badge">✓ Order Confirmed</div>

    <div class="btn-group">
        <a class="btn btn-primary" href="products">🛍 Continue Shopping</a>
        <a class="btn btn-secondary" href="index.jsp">🏠 Home</a>
    </div>
</div>

</body>
</html>
