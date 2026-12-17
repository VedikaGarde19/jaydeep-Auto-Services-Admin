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
                Welcome, <%=admin.getUsername()%>
            </h1>

            <p>
                Jaydeep Auto Services Billing System
            </p>

        </div>

        <!-- Cards -->

        <div class="cards">

            <!-- Customer -->

            <div class="card">

                <h2>👤 ग्राहक</h2>

                <p>ग्राहकांची माहिती व्यवस्थापित करा</p>

                <a href="customer.jsp">
                    व्यवस्थापित करा
                </a>

            </div>

            <!-- Vehicle -->

            <div class="card">

                <h2>🏍 वाहन</h2>

                <p>वाहनांची माहिती व्यवस्थापित करा</p>

                <a href="vehicle.jsp">
                    व्यवस्थापित करा
                </a>

            </div>

            <!-- Billing -->

            <div class="card">

                <h2>🧾 बिल</h2>

                <p>ग्राहकाचे बिल तयार करा</p>

                <a href="bill.jsp">
                    बिल तयार करा
                </a>

            </div>

            <!-- Earnings -->

            <div class="card">

                <h2>💰 कमाई</h2>

                <p>एकूण कमाई पहा</p>

                <a href="EarningsServlet">कमाई</a>
                  
                </a>

            </div>

        </div>

    </div>

</div>

</body>

</html>