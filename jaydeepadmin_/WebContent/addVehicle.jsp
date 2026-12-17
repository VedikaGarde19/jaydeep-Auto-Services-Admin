<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.pojo.AdminBean"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.pojo.CustomerBean"%>

<%
response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

AdminBean admin=(AdminBean)session.getAttribute("admin");
ArrayList<CustomerBean> customerList =
(ArrayList<CustomerBean>)request.getAttribute("customerList");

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

<title>Add Vehicle | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">
<link rel="stylesheet" href="CSS/addVehicle.css">

<script>

function validateVehicle()
{

let vehicleNo=document.forms["vehicleForm"]["vehicle_no"].value;

let vehicleName=document.forms["vehicleForm"]["vehicle_name"].value;

let company=document.forms["vehicleForm"]["company"].value;

let model=document.forms["vehicleForm"]["model"].value;


// Vehicle Number Validation

let vehiclePattern=/^[A-Z]{2}[0-9]{1,2}[A-Z]{1,3}[0-9]{3,4}$/;


if(!vehiclePattern.test(vehicleNo.toUpperCase()))
{
    alert("कृपया योग्य वाहन क्रमांक प्रविष्ट करा. (उदा. MH12AB1234)");
    return false;
}


// Vehicle Name Validation

if(vehicleName.length < 2)
{
    alert("वाहनाचे नाव किमान २ अक्षरांचे असावे.");
    return false;
}


// Company Validation

if(company.length < 2)
{
    alert("कृपया योग्य कंपनीचे नाव प्रविष्ट करा.");
    return false;
}


// Model Validation

if(model.length < 2)
{
    alert("कृपया योग्य मॉडेल प्रविष्ट करा.");
    return false;
}

return true;

}

</script>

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
<a href="earnings.jsp">💰 कमाई</a>
</li>

<li>
<a href="LogoutServlet">🚪 लॉगआउट</a>
</li>

</ul>

</div>

<!-- Content -->

<div class="content">

<div class="welcome">

<h1>
Welcome Admin,
<%=admin.getUsername()%>
</h1>

<p>
Jaydeep Auto Services Billing System
</p>

</div>

<div class="vehicle-form">

<h2>🏍 नवीन वाहन जोडा</h2>

<%
String success = request.getParameter("success");
String error = request.getParameter("error");

if(success != null)
{
%>

<p style="color:green;font-weight:bold;text-align:center;">
    <%=success%>
</p>

<%
}

if(error != null)
{
%>

<p style="color:red;font-weight:bold;text-align:center;">
    <%=error%>
</p>

<%
}
%>

<form action="AddVehicleServlet"
      method="post"
      name="vehicleForm"
      onsubmit="return validateVehicle();">

<label>ग्राहकाचे नाव</label>

<select name="customer_id" id="customer_id" required>

    <option value="">ग्राहक निवडा</option>

    <%
    if(customerList != null)
    {
        for(CustomerBean cb : customerList)
        {
    %>

    <option value="<%=cb.getCustomer_id()%>">
        <%=cb.getCustomer_name()%>
    </option>

    <%
        }
    }
    %>

</select>

<label>वाहन क्रमांक</label>

<input type="text"
name="vehicle_no"
placeholder="उदा. MH12AB1234"
maxlength="10"
style="text-transform:uppercase;"
required>

<label>वाहनाचे नाव</label>

<input type="text"
name="vehicle_name"
placeholder="उदा. Activa"
required>

<label>कंपनी</label>

<input type="text"
name="company"
placeholder="उदा. Honda"
required>

<label>मॉडेल</label>

<input type="text"
name="model"
placeholder="उदा. Activa 6G"
required>

<button type="submit">
वाहन जोडा
</button>

</form>

</div>

</div>

</div>

<%
String msg = request.getParameter("msg");

if("success".equals(msg)){
%>
<script>
alert("वाहन यशस्वीरित्या जोडले गेले.");
</script>
<%
}
else if("error".equals(msg)){
%>
<script>
alert("वाहन जोडताना त्रुटी आली.");
</script>
<%
}
%>

</body>

</html>