<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.pojo.AdminBean"%>
<%@ page import="com.pojo.vehicleBean"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.pojo.CustomerBean"%>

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

vehicleBean vb=(vehicleBean)request.getAttribute("vehicle");

ArrayList<CustomerBean> customerList =
(ArrayList<CustomerBean>)request.getAttribute("customerList");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Vehicle | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">
<link rel="stylesheet" href="CSS/addVehicle.css">

</head>

<body>

<div class="container">

<!-- Sidebar -->

<div class="sidebar">

<div class="logo">

<img src="image/logo.jpeg">

<h2>जयदीप ऑटो सर्व्हिसेस</h2>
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

<!-- Content -->

<div class="content">

<div class="welcome">

<h1>
Welcome Admin,
<%=admin.getUsername()%>
</h1>

<p>Jaydeep Auto Services Billing System</p>

</div>

<div class="vehicle-form">

<h2>✏ वाहनाची माहिती संपादित करा</h2>

<form action="UpdateVehicleServlet"
      method="post"
      name="vehicleForm"
      onsubmit="return validateVehicle();">

<input type="hidden"
       name="vehicle_id"
       value="<%=vb.getVehicle_id()%>">

<label>ग्राहकाचे नाव</label>

<select name="customer_id" required>

<%
for(CustomerBean cb : customerList)
{
%>

<option value="<%=cb.getCustomer_id()%>"
<%= (cb.getCustomer_id()==vb.getCustomer_id()) ? "selected" : "" %>>
<%=cb.getCustomer_name()%>
</option>

<%
}
%>

</select>

<label>वाहन क्रमांक</label>

<input type="text"
name="vehicle_no"
value="<%=vb.getVehicle_no()%>"
required>

<label>वाहनाचे नाव</label>

<input type="text"
name="vehicle_name"
value="<%=vb.getVehicle_name()%>"
required>

<label>कंपनी</label>

<input type="text"
name="company"
value="<%=vb.getCompany()%>"
required>

<label>मॉडेल</label>

<input type="text"
name="model"
value="<%=vb.getModel()%>"
required>

<button type="submit">
वाहनाची माहिती अद्यतनित करा
</button>

</form>

</div>

</div>

</div>

</body>

</html>