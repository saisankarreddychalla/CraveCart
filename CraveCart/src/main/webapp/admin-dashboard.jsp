
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("userId") == null ||
        !"ADMIN".equals(session.getAttribute("userRole"))) {

        response.sendRedirect(
            request.getContextPath() + "/login.jsp");
        return;
    }

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | CraveCart</title>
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
    }

    header {
        background: #1d1d1d;
        padding: 22px 7%;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-bottom: 1px solid #333;
    }

    header h2 {
        color: #ff7043;
        font-size: 26px;
    }

    .logout {
        background: #ff7043;
        color: white;
        padding: 11px 22px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: bold;
    }

    .logout:hover {
        background: #e85b30;
    }

    .container {
        max-width: 1100px;
        margin: 60px auto;
        padding: 20px;
    }

    .welcome {
        text-align: center;
        margin-bottom: 45px;
    }

    .welcome h1 {
        color: #ff7043;
        font-size: 36px;
        margin-bottom: 12px;
    }

    .welcome p {
        color: #aaa;
        font-size: 16px;
    }

    .dashboard {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
        gap: 25px;
    }

    .card {
        background: #1d1d1d;
        border: 1px solid #333;
        border-radius: 14px;
        padding: 35px 25px;
        text-align: center;
        transition: 0.3s;
    }

    .card:hover {
        transform: translateY(-7px);
        border-color: #ff7043;
    }

    .card h3 {
        color: #ff7043;
        font-size: 22px;
        margin-bottom: 15px;
    }

    .card p {
        color: #bbb;
        line-height: 1.6;
        margin-bottom: 25px;
    }

    .card a {
        display: inline-block;
        background: #ff7043;
        color: white;
        padding: 11px 22px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: bold;
    }

    .card a:hover {
        background: #e85b30;
    }

    footer {
        text-align: center;
        color: #777;
        padding: 25px;
    }

</style>
</head>

<body>

<header>
    <h2>CraveCart Admin</h2>

    <a class="logout"
       href="<%= contextPath %>/logout">
        Logout
    </a>
</header>

<div class="container">

    <div class="welcome">
        <h1>Admin Dashboard</h1>
        <p>Welcome, <%= session.getAttribute("userName") %>!</p>
        <p>Manage your CraveCart platform from here.</p>
    </div>

    <div class="dashboard">

        <div class="card">
            <h3>Manage Orders</h3>
            <p>View customer orders and update their delivery status.</p>

            <a href="<%= contextPath %>/admin-orders">
                View Orders
            </a>
        </div>

        <div class="card">
            <h3>Manage Products</h3>
            <p>View the available food products in CraveCart.</p>

            <a href="<%= contextPath %>/products">
                View Products
            </a>
        </div>

        <div class="card">
            <h3>My Orders</h3>
            <p>View your own order history.</p>

            <a href="<%= contextPath %>/my-orders">
                View My Orders
            </a>
        </div>

    </div>

</div>

<footer>
    © 2026 CraveCart | Admin Panel
</footer>

</body>
</html>
