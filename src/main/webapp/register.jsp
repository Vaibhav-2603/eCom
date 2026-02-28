<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Register - MyStore</title>

<style>

body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#1e293b,#0f172a);
}

.container{
    width:400px;
    padding:40px;
    border-radius:20px;
    background:white;
    box-shadow:0 20px 40px rgba(0,0,0,0.4);
}

h2{
    text-align:center;
    margin-bottom:25px;
}

input, select{
    width:100%;
    padding:10px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid #ccc;
    box-sizing:border-box;
}

button{
    width:100%;
    padding:10px;
    background:#38bdf8;
    border:none;
    color:white;
    border-radius:20px;
    font-weight:bold;
    cursor:pointer;
    margin-top:8px;
}

button:hover{
    background:#0ea5e9;
}

.link{
    text-align:center;
    margin-top:15px;
}

.error{
    background:#fee2e2;
    color:#991b1b;
    padding:8px;
    border-radius:8px;
    font-size:13px;
    margin-bottom:10px;
    text-align:center;
}

.note{
    background:#fffbeb;
    color:#92400e;
    border:1px solid #fde68a;
    padding:8px 12px;
    border-radius:8px;
    font-size:12px;
    margin-top:8px;
    display:none;
}

</style>
</head>
<body>

<div class="container">

<h2>Create Account</h2>

<% if("exists".equals(request.getParameter("error"))){ %>
    <div class="error">An account with this email already exists.</div>
<% } else if(request.getParameter("error") != null){ %>
    <div class="error">Please fill all fields correctly.</div>
<% } %>

<form action="register" method="post">

    <input type="text" name="name"
           placeholder="Full Name" required>

    <input type="email" name="email"
           placeholder="Email" required>

    <input type="password" name="password"
           placeholder="Password" required>

    <!-- ROLE SELECTION — no ADMIN option -->
    <select name="role" required onchange="showVendorNote(this)">
        <option value="">Select Role</option>
        <option value="USER">User</option>
        <option value="VENDOR">Vendor</option>
    </select>

    <div class="note" id="vendorNote">
        ⚠️ Vendor accounts require admin approval before login.
    </div>

    <button type="submit">Register</button>

</form>

<div class="link">
    <a href="login.jsp">Already have account? Login</a>
</div>

</div>

<script>
function showVendorNote(sel) {
    document.getElementById('vendorNote').style.display =
        sel.value === 'VENDOR' ? 'block' : 'none';
}
</script>

</body>
</html>
