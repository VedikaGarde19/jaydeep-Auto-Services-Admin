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

<title>Add Customer | जयदीप ऑटो सर्व्हिसेस</title>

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

            <li><a href="earnings.jsp">💰 कमाई</a></li>

            <li><a href="LogoutServlet">🚪 लॉगआउट</a></li>

        </ul>

    </div>

    <!-- Main Content -->

    <div class="content">

        <!-- Welcome -->

        <div class="welcome">

            <h1>
                Welcome Admin,
                <%=admin.getUsername()%>
            </h1>

            <p>Jaydeep Auto Services Billing System</p>

        </div>

        <!-- Add Customer -->

        <div class="form-box">

            <h2>➕ नवीन ग्राहक जोडा</h2>

            <form action="AddCustomerServlet" method="post">

                <div class="row">

                    <div class="input-box">

                        <label>ग्राहकाचे नाव</label>

                        <input type="text"
                               name="customer_name"
                               placeholder="ग्राहकाचे नाव प्रविष्ट करा"
                               required>

                    </div>

                    <div class="input-box">

                        <label>मोबाईल क्रमांक</label>

                        <input type="text"
                               name="mobile"
                               maxlength="10"
                               placeholder="मोबाईल क्रमांक प्रविष्ट करा"
                               required>

                    </div>

                </div>

                <div class="row">

                    <div class="input-box">

                        <label>ई-मेल</label>

                        <input type="email"
                               name="email"
                               placeholder="ई-मेल प्रविष्ट करा">

                    </div>

                    <div class="input-box">

                        <label>पत्ता</label>

                        <textarea name="address"
                                  rows="4"
                                  placeholder="पत्ता प्रविष्ट करा"
                                  required></textarea>

                    </div>

                </div>

                <div class="btn-box">

                    <input type="submit"
                           value="ग्राहक जोडा"
                           class="btn">

                    <input type="reset"
                           value="रीसेट"
                           class="btn reset">

                </div>

            </form>

        </div>

    </div>

</div>

<%
String msg = request.getParameter("msg");

if("success".equals(msg))
{
%>
<script>
alert("ग्राहक यशस्वीरित्या जोडला गेला.");
</script>
<%
}
else if("error".equals(msg))
{
%>
<script>
alert("ग्राहक जोडताना त्रुटी आली.");
</script>
<%
}
%>

</body>

</html>