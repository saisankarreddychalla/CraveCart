
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - CraveCart</title>
<link rel="icon" type="image/png"
      href="${pageContext.request.contextPath}/assets/images/favicon.png">
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #101010;
    color: white;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.login-container {
    width: 400px;
    background: #1c1c1c;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 0 25px rgba(255, 100, 40, 0.12);
}

.logo {
    text-align: center;
    font-size: 30px;
    font-weight: bold;
    margin-bottom: 10px;
}

.logo span {
    color: #ff6333;
}

.subtitle {
    text-align: center;
    color: #aaa;
    margin-bottom: 30px;
}

h2 {
    text-align: center;
    margin-bottom: 25px;
}

input {
    width: 100%;
    padding: 14px;
    margin-bottom: 18px;
    background: #292929;
    border: 1px solid #444;
    border-radius: 7px;
    color: white;
    font-size: 15px;
}

input:focus {
    outline: none;
    border-color: #ff6333;
}

button {
    width: 100%;
    padding: 14px;
    background: #ff6333;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #e84c20;
}

.message {
    text-align: center;
    margin-bottom: 15px;
    color: #ff6333;
}

.register-link {
    text-align: center;
    margin-top: 22px;
    color: #aaa;
}

a {
    color: #ff6333;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="login-container">

    <div class="logo">CRAVE<span>CART</span></div>
    <p class="subtitle">Welcome back, food lover!</p>

    <h2>Login</h2>

    <%
        String registered = request.getParameter("registered");
        String error = request.getParameter("error");

        if ("success".equals(registered)) {
    %>
        <p class="message">Registration successful! Please login.</p>
    <%
        } else if ("invalid".equals(error)) {
    %>
        <p class="message">Invalid email or password.</p>
    <%
        }
    %>

    <form action="login" method="post">

        <input type="email" name="email"
            placeholder="Email Address" required>

        <input type="password" name="password"
            placeholder="Password" required>

        <button type="submit">Login</button>

    </form>

    <p class="register-link">
        Don't have an account?
        <a href="register.jsp">Create Account</a>
    </p>

</div>

</body>
</html>
