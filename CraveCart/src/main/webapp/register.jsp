
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Join CraveCart</title>
<link rel="icon" type="image/png"
      href="${pageContext.request.contextPath}/assets/images/favicon.png">
<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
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

.register-container {
    width: 420px;
    background: #1c1c1c;
    padding: 35px;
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
    margin-bottom: 25px;
}

h2 {
    text-align: center;
    margin-bottom: 22px;
}

input {
    width: 100%;
    padding: 13px;
    margin-bottom: 15px;
    border: 1px solid #444;
    border-radius: 7px;
    background: #292929;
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

.login-link {
    text-align: center;
    margin-top: 20px;
    color: #aaa;
}

a {
    color: #ff6333;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="register-container">

    <div class="logo">CRAVE<span>CART</span></div>
    <p class="subtitle">Good food. Great moments.</p>

    <h2>Create Account</h2>

    <form action="register" method="post">

        <input type="text" name="fullName"
            placeholder="Full Name" required>

        <input type="email" name="email"
            placeholder="Email Address" required>

        <input type="tel" name="phone"
            placeholder="Phone Number" required
            pattern="[0-9]{10}"
            title="Enter a 10-digit phone number">

        <input type="password" name="password"
            placeholder="Password" required minlength="6">

        <input type="password" name="confirmPassword"
            placeholder="Confirm Password" required minlength="6">

        <button type="submit">Create Account</button>

    </form>

    <p class="login-link">
        Already have an account?
        <a href="login.jsp">Login</a>
    </p>

</div>

</body>
</html>
