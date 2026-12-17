<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList"%>
<%@ page import="com.pojo.vehicleBean"%>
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

ArrayList<vehicleBean> vehicleList=(ArrayList<vehicleBean>)request.getAttribute("vehicleList");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>वाहन यादी | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">
<link rel="stylesheet" href="CSS/viewVehicle.css">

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

<!-- Welcome -->

<div class="welcome">

<h1>
Welcome Admin,
<%=admin.getUsername()%>
</h1>

<p>
Jaydeep Auto Services Billing System
</p>

</div>

<!-- Vehicle Table -->

<div class="table-container">

<div class="table-header">
<h2>🏍 वाहन यादी</h2>
<a href="addVehicle.jsp" class="add-btn">+ वाहन जोडा</a>
</div>

<table>

<tr>

<th>ग्राहकाचे नाव</th>
<th>वाहन क्रमांक</th>
<th>वाहनाचे नाव</th>
<th>कंपनी</th>
<th>मॉडेल</th>
<th>संपादित करा</th>
<th>हटवा</th>

</tr>

<%
if(vehicleList!=null && !vehicleList.isEmpty())
{
    for(vehicleBean vb : vehicleList)
    {
%>

<tr>

<td><%=vb.getCustomer_name()%></td>

<td><%=vb.getVehicle_no()%></td>

<td><%=vb.getVehicle_name()%></td>

<td><%=vb.getCompany()%></td>

<td><%=vb.getModel()%></td>

<td>

<a class="edit-btn"
href="EditVehicleServlet?vehicle_id=<%=vb.getVehicle_id()%>">
संपादित करा
</a>

</td>

<td>

<a class="delete-btn"
href="DeleteVehicleServlet?vehicle_id=<%=vb.getVehicle_id()%>"
onclick="return confirm('तुम्हाला हे वाहन हटवायचे आहे का?');">
हटवा
</a>

</td>

</tr>

<%
    }
}
else
{
%>

<tr>

<td colspan="7" style="text-align:center;color:red;">
कोणतेही वाहन उपलब्ध नाही.
</td>

</tr>

<%
}
%>

</table>

</div>
</div>
</div>

</body>

</html>