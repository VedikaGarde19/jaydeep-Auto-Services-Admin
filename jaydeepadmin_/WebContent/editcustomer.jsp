<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.pojo.AdminBean"%>
<%@ page import="com.pojo.AddCustomerBean"%>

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

AddCustomerBean cb=(AddCustomerBean)request.getAttribute("customer");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Customer | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">
<link rel="stylesheet" href="CSS/addcustomer.css">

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

            <li><a href="Dashboard.jsp">🏠 मुख्यपृष्ठ</a></li>
            <li><a href="customer.jsp">👤 ग्राहक</a></li>
            <li><a href="vehicle.jsp">🏍 वाहन</a></li>
            <li><a href="bill.jsp">🧾 बिल</a></li>
            <li><a href="EarningsServlet">💰 कमाई</a></li>
            <li><a href="LogoutServlet">🚪 लॉगआउट</a></li>

        </ul>

    </div>

    <!-- Main Content -->

    <div class="content">

        <div class="welcome">

            <h1>Welcome Admin, <%=admin.getUsername()%></h1>

            <p>Jaydeep Auto Services Billing System</p>

        </div>

        <div class="form-box">

            <h2>✏ ग्राहकाची माहिती संपादित करा</h2>

            <form action="UpdateCustomerServlet" method="post">

                <input type="hidden"
                       name="customer_id"
                       value="<%=cb.getCustomer_id()%>">

                <div class="row">

                    <div class="input-box">

                        <label>ग्राहकाचे नाव</label>

                        <input type="text"
                               name="customer_name"
                               value="<%=cb.getCustomer_name()%>"
                               required>

                    </div>

                    <div class="input-box">

                        <label>मोबाईल क्रमांक</label>

                        <input type="text"
                               name="mobile"
                               value="<%=cb.getMobile()%>"
                               required>

                    </div>

                </div>

                <div class="row">

                    <div class="input-box">

                        <label>ई-मेल</label>

                        <input type="email"
                               name="email"
                               value="<%=cb.getEmail()%>">

                    </div>

                    <div class="input-box">

                        <label>पत्ता</label>

                        <textarea name="address" rows="4" required><%=cb.getAddress()%></textarea>

                    </div>

                </div>

                <div class="btn-box">

                    <input type="submit"
                           value="ग्राहकाची माहिती अद्यतनित करा"
                           class="btn">

                </div>

            </form>

        </div>

    </div>

</div>

</body>

</html>