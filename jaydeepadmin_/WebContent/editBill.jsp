<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList"%>
<%@ page import="com.pojo.AdminBean"%>
<%@ page import="com.pojo.CustomerBean"%>
<%@ page import="com.pojo.vehicleBean"%>
<%@ page import="com.pojo.BillBean"%>
<%@ page import="com.pojo.BillServiceBean"%>

<%
BillBean bill=(BillBean)request.getAttribute("bill");

ArrayList<CustomerBean> customerList=
(ArrayList<CustomerBean>)request.getAttribute("customerList");

ArrayList<vehicleBean> vehicleList=
(ArrayList<vehicleBean>)request.getAttribute("vehicleList");

ArrayList<BillServiceBean> serviceList=
(ArrayList<BillServiceBean>)request.getAttribute("serviceList");
%>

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

<title>Edit Bill | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">
<link rel="stylesheet" href="CSS/addBill.css">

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

<!-- Content -->

<div class="content">

<div class="welcome">

<h1>Welcome Admin, <%=admin.getUsername()%></h1>

<p>Jaydeep Auto Services Billing System</p>

</div>

<div class="module">

<h2>✏ बिल संपादित करा</h2>

<form action="UpdateBillServlet" method="post">

<input type="hidden"
name="bill_id"
value="<%=bill.getBill_id()%>">

<div class="form-row">

<div class="form-group">

<label>ग्राहकाचे नाव</label>

<select name="customer_id" required>

<option value="">ग्राहक निवडा</option>

<%
if(customerList!=null)
{
    for(CustomerBean cb : customerList)
    {
%>

<option value="<%=cb.getCustomer_id()%>"
<%=cb.getCustomer_id()==bill.getCustomer_id()?"selected":""%>>

<%=cb.getCustomer_name()%>

</option>

<%
}
}
%>

</select>

</div>

<div class="form-group">

<label>वाहन क्रमांक</label>

<select name="vehicle_id" required>

<option value="">वाहन निवडा</option>

<%
if(vehicleList!=null)
{
    for(vehicleBean vb : vehicleList)
    {
%>

<option value="<%=vb.getVehicle_id()%>"
<%=vb.getVehicle_id()==bill.getVehicle_id()?"selected":""%>>

<%=vb.getVehicle_no()%>

</option>

<%
}
}
%>

</select>

</div>

</div>

<div class="form-row">

<div class="form-group">

<label>बिलाची तारीख</label>

<input type="date"
name="bill_date"
value="<%=bill.getBill_date()%>"
required>

</div>

</div>

<hr>

<h3>सेवा</h3>

<!-- Service Section -->

<div class="form-row">

    <div class="form-group">

        <label>सेवेचे नाव</label>

        <input type="text"
               id="serviceName"
               list="serviceList">

        <datalist id="serviceList">

            <option value="Oil Change">
            <option value="Engine Oil">
            <option value="Brake Service">
            <option value="Water Wash">
            <option value="Chain Service">
            <option value="Battery Change">
            <option value="General Service">
            <option value="Wheel Alignment">
            <option value="Wheel Balancing">
            <option value="Puncture Repair">

        </datalist>

    </div>

    <div class="form-group">

        <label>सेवा शुल्क</label>

        <input type="number"
               id="serviceCharge"
               min="0">

    </div>

    <div class="form-group">

        <br>

        <button type="button"
                id="addService">

            सेवा जोडा

        </button>

    </div>

</div>

<table id="serviceTable">

    <thead>

        <tr>

            <th>सेवा</th>
            <th>शुल्क</th>
            <th>क्रिया</th>

        </tr>

    </thead>

    <tbody>

    <%
    if(serviceList!=null)
    {
        for(BillServiceBean bs : serviceList)
        {
    %>

        <tr>

            <td>

                <%=bs.getService_name()%>

            </td>

            <td>

                <%=bs.getService_charge()%>

            </td>

            <td>

                <button type="button"
                        onclick="removeRow(this)">

                    काढून टाका

                </button>

            </td>

        </tr>

        <input type="hidden"
               name="service_name"
               value="<%=bs.getService_name()%>">

        <input type="hidden"
               name="service_charge"
               value="<%=bs.getService_charge()%>">

    <%
        }
    }
    %>

    </tbody>

</table>

<br>

 <div class="form-row">

    <div class="form-group">

    <label>वर्तमान किलोमीटर</label>

    <input type="number"
           name="current_km"
           value="<%=bill.getCurrent_km()%>"
           min="0"
           required>

</div>

    <div class="form-group">

    <label>पुढील सर्व्हिस किलोमीटर</label>

    <input type="number"
           name="next_service_km"
           value="<%=bill.getNext_service_km()%>"
           min="0"
           required>

</div>

    <div class="form-group">

    <label>पुढील सर्व्हिस तारीख</label>

    <input type="date"
           name="next_service_date"
           value="<%=bill.getNext_service_date()%>"
           required>

</div>


<div class="form-row">

    <div class="form-group">

        <label>मजुरी शुल्क</label>

        <input type="number"
               id="labourCharge"
               name="labour_charge"
               value="<%=bill.getLabour_charge()%>">

    </div>

    <div class="form-group">

        <label>एकूण रक्कम</label>

        <input type="number"
               id="totalAmount"
               name="total_amount"
               value="<%=bill.getTotal_amount()%>"
               readonly>

    </div>

</div>

<div id="hiddenFields"></div>

<br>

<button type="submit"
        class="saveBtn">

    बिल अद्यतनित करा

</button>

</form>

</div>

</div>

</div>

<script>

window.onload = function(){

    calculateTotal();

};

document.getElementById("addService").onclick = function(){

    let serviceName = document.getElementById("serviceName").value.trim();
    let serviceCharge = document.getElementById("serviceCharge").value;

    if(serviceName=="" || serviceCharge=="")
    {
        alert("कृपया सेवेचे नाव आणि सेवा शुल्क प्रविष्ट करा.");
        return;
    }

    let tbody = document.querySelector("#serviceTable tbody");

    let row = tbody.insertRow();

    row.insertCell(0).innerHTML = serviceName;
    row.insertCell(1).innerHTML = serviceCharge;

    row.insertCell(2).innerHTML =
    "<button type='button' onclick='removeRow(this)'>काढून टाका</button>";

    rebuildHiddenFields();

    calculateTotal();

    document.getElementById("serviceName").value="";
    document.getElementById("serviceCharge").value="";

};


function removeRow(btn){

    btn.parentNode.parentNode.remove();

    rebuildHiddenFields();

    calculateTotal();

}


function rebuildHiddenFields(){

    let hidden="";

    let rows=document.querySelectorAll("#serviceTable tbody tr");

    rows.forEach(function(row){

        let service=row.cells[0].innerHTML;
        let charge=row.cells[1].innerHTML;

        hidden += "<input type='hidden' name='service_name' value='"+service+"'>";
        hidden += "<input type='hidden' name='service_charge' value='"+charge+"'>";

    });

    document.getElementById("hiddenFields").innerHTML=hidden;

}


function calculateTotal(){

    let total=0;

    let rows=document.querySelectorAll("#serviceTable tbody tr");

    rows.forEach(function(row){

        total += parseFloat(row.cells[1].innerHTML);

    });

    let labour=parseFloat(document.getElementById("labourCharge").value)||0;

    total += labour;

    document.getElementById("totalAmount").value=total;

}


document.getElementById("labourCharge")
.addEventListener("keyup",calculateTotal);

document.getElementById("labourCharge")
.addEventListener("change",calculateTotal);

</script>

</body>

</html>