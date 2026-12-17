<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.pojo.AdminBean"%>
<%
response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

AdminBean admin=(AdminBean)session.getAttribute("admin");

if(admin==null)
{
    response.sendRedirect("index.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Admin Dashboard | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">

</head>

<body>

<div class="container">

    <!-- Sidebar -->

    <div class="sidebar">

        <div class="logo">

            <img src="image/logo.jpeg">

            <h3>जयदीप ऑटो सर्व्हिसेस</h3>
        </div>

        <ul>

            <li>
                <a href="Dashboard.jsp">🏠 मुख्यपृष्ठ</a>
            </li>

            <li>
                <a href="customer.jsp">👤 ग्राहक</a>
            </li>

            <li>
                <a href="vehicle.jsp">🏍 वाहन</a>
            </li>

            <li>
                <a href="bill.jsp">🧾 बिल</a>
            </li>

            <li>
                <a href="EarningsServlet">💰 कमाई</a>
            </li>

            <li>
                <a href="LogoutServlet">🚪 लॉगआउट</a>
            </li>

        </ul>

    </div>

    <!-- Main Content -->

    <div class="content">

        <!-- Welcome Box -->

        <div class="welcome">

            <h1>
                Welcome Admin,
                <%=admin.getUsername()%>
            </h1>

            <p>
                Jaydeep Auto Services Billing System
            </p>

        </div>

        <!-- Billing Management -->

        <div class="module">

            <h2>🧾 बिल व्यवस्थापन</h2><br><br>

            <div class="cards">

                <div class="card">

                    <h3>नवीन बिल तयार करा</h3><br>

                    <p>ग्राहकासाठी नवीन बिल तयार करा.</p>

                    <a href="LoadAddBillServlet">बिल तयार करा</a>

                </div>

                <div class="card">

                    <h3>बिल इतिहास</h3><br>

                    <p>पूर्वी तयार केलेली बिले पहा.</p>

                    <a href="ViewBillServlet">बिले पहा</a>

                </div>

            </div>

        </div>

    </div>

</div>

</body>

</html>