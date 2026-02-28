<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Login - MyStore</title>

<style>

/* ================= ROOT ================= */

:root{
    --primary:#6366f1;
    --secondary:#8b5cf6;
    --accent:#22d3ee;
    --bg1:#0f172a;
    --bg2:#1e293b;
    --card:#ffffff;
    --text:#111827;
    --input-bg:#f3f4f6;
}

body.dark{
    --bg1:#0f172a;
    --bg2:#020617;
    --card:#111827;
    --text:#f1f5f9;
    --input-bg:#1f2937;
}

/* ================= BODY ================= */

body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,var(--bg1),var(--bg2));
    transition:0.4s ease;
}

/* ================= TOGGLE ================= */

.toggle-mode{
    position:absolute;
    top:20px;
    right:25px;
    font-size:14px;
    cursor:pointer;
    color:white;
    background:rgba(255,255,255,0.1);
    padding:8px 14px;
    border-radius:20px;
    backdrop-filter:blur(10px);
    transition:0.3s;
}

.toggle-mode:hover{
    background:rgba(255,255,255,0.2);
}

/* ================= CARD ================= */

.container{
    width:850px;
    height:500px;
    display:flex;
    border-radius:25px;
    overflow:hidden;
    box-shadow:0 40px 80px rgba(0,0,0,0.4);
    animation:fadeIn 0.6s ease;
}

@keyframes fadeIn{
    from{opacity:0;transform:translateY(30px);}
    to{opacity:1;transform:translateY(0);}
}

/* ================= LEFT PANEL ================= */

.left{
    flex:1;
    background:linear-gradient(135deg,var(--primary),var(--secondary));
    color:white;
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    padding:40px;
    text-align:center;
}

.left h1{
    font-size:32px;
    margin-bottom:10px;
}

.left p{
    font-size:14px;
    opacity:0.9;
}

/* ================= RIGHT PANEL ================= */

.right{
    flex:1;
    background:var(--card);
    padding:60px 50px;
    color:var(--text);
    display:flex;
    flex-direction:column;
    justify-content:center;
}

/* ================= FORM ================= */

h2{
    margin-bottom:30px;
}

.input-group{
    position:relative;
    margin-bottom:20px;
}

input{
    width:100%;
    padding:12px 10px;
    background:var(--input-bg);
    border:none;
    border-radius:8px;
    font-size:14px;
    outline:none;
    transition:0.3s;
}

input:focus{
    box-shadow:0 0 10px var(--accent);
}

/* Eye icon */
.eye{
    position:absolute;
    right:10px;
    top:50%;
    transform:translateY(-50%);
    cursor:pointer;
}

/* Remember */
.remember{
    display:flex;
    align-items:center;
    gap:6px;
    font-size:13px;
    margin-bottom:15px;
}

/* BUTTON */

button{
    width:100%;
    padding:12px;
    border:none;
    border-radius:30px;
    background:linear-gradient(45deg,var(--primary),var(--secondary));
    color:white;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform:translateY(-2px);
    box-shadow:0 10px 20px rgba(0,0,0,0.3);
}

/* Spinner */
.spinner{
    display:none;
    margin:15px auto;
    border:4px solid #eee;
    border-top:4px solid var(--primary);
    border-radius:50%;
    width:25px;
    height:25px;
    animation:spin 1s linear infinite;
}

@keyframes spin{
    100%{transform:rotate(360deg);}
}

/* Google button */
.google-btn{
    margin-top:15px;
    padding:10px;
    border-radius:25px;
    border:1px solid #ddd;
    text-align:center;
    font-size:13px;
    cursor:pointer;
    transition:0.3s;
}

.google-btn:hover{
    background:#f3f4f6;
}

/* Error */
.error{
    background:#fee2e2;
    color:#991b1b;
    padding:8px;
    border-radius:8px;
    font-size:13px;
    margin-bottom:10px;
}

/* Link */
.link{
    margin-top:15px;
    font-size:13px;
}

.link a{
    color:var(--primary);
    text-decoration:none;
    font-weight:bold;
}

.link a:hover{
    text-decoration:underline;
}

</style>
</head>

<body>

<div class="toggle-mode" onclick="toggleMode()">🌙 Toggle Mode</div>

<div class="container">

    <!-- LEFT SIDE -->
    <div class="left">
        <h1>Welcome to MyStore</h1>
        <p>Shop smarter. Shop faster. Shop better.</p>
    </div>

    <!-- RIGHT SIDE -->
    <div class="right">

        <h2>Sign In</h2>

        <% if("pending".equals(request.getParameter("error"))){ %>
            <div class="error">⏳ Your account is not approved yet. Please wait for admin approval.</div>
        <% } else if(request.getParameter("error") != null){ %>
            <div class="error">Invalid Email or Password</div>
        <% } %>
        <% if("true".equals(request.getParameter("success"))){ %>
            <div style="background:#d1fae5;color:#065f46;padding:8px;border-radius:8px;font-size:13px;margin-bottom:10px;">Registration successful! Please login.</div>
        <% } %>

        <form action="login" method="post" onsubmit="showSpinner()">

            <div class="input-group">
                <input type="email" name="email"
                       placeholder="Email Address" required>
            </div>

            <div class="input-group">
                <input type="password" id="password"
                       name="password"
                       placeholder="Password" required>
                <span class="eye"
                      onclick="togglePassword()">👁</span>
            </div>

            <div class="remember">
                <input type="checkbox"> Remember me
            </div>

            <button type="submit">Login</button>

            <div class="spinner" id="spinner"></div>

        </form>

        <div class="google-btn">
            Continue with Google
        </div>

        <div class="link">
            Don’t have account?
            <a href="register.jsp">Register</a>
        </div>

    </div>

</div>

<script>

function togglePassword(){
    var pass = document.getElementById("password");
    pass.type = pass.type === "password" ? "text" : "password";
}

function showSpinner(){
    document.querySelector("button").style.display="none";
    document.getElementById("spinner").style.display="block";
}

function toggleMode(){
    document.body.classList.toggle("dark");
}

</script>

</body>
</html>