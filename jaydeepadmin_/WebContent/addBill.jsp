<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList"%>
<%@ page import="com.pojo.vehicleBean"%>
<%@ page import="com.pojo.CustomerBean"%>
<%@ page import="com.pojo.AdminBean"%>
<%@ page import="com.pojo.ServiceMasterBean"%>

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

ArrayList<CustomerBean> customerList =
    (ArrayList<CustomerBean>)request.getAttribute("customerList");

ArrayList<vehicleBean> vehicleList =
    (ArrayList<vehicleBean>)request.getAttribute("vehicleList");

ArrayList<ServiceMasterBean> serviceList =
    (ArrayList<ServiceMasterBean>)request.getAttribute("serviceList");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Admin Dashboard | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">
<link rel="stylesheet" href="CSS/addBill.css">

<style>

/* ================================
   SEARCHABLE BOX
================================ */

.search-select {
    position: relative;
    width: 100%;
}

.search-select input {
    width: 100%;
    height: 42px;
    padding: 10px 35px 10px 12px;
    box-sizing: border-box;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 15px;
    outline: none;
}

.search-select input:focus {
    border-color: #007bff;
}

.search-arrow {
    position: absolute;
    right: 12px;
    top: 12px;
    pointer-events: none;
    font-size: 16px;
}

.search-options {
    display: none;
    position: absolute;
    top: 45px;
    left: 0;
    width: 100%;
    max-height: 180px;
    overflow-y: auto;
    background: white;
    border: 1px solid #ccc;
    border-radius: 5px;
    z-index: 9999;
    box-shadow: 0 3px 8px rgba(0,0,0,0.15);
}

.search-option {
    padding: 10px 12px;
    cursor: pointer;
    font-size: 14px;
}

.search-option:hover {
    background: #f0f0f0;
}

.no-result {
    padding: 10px 12px;
    color: #777;
}

</style>

</head>


<body>

<div class="container">


<!-- ================= SIDEBAR ================= -->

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


<!-- ================= MAIN CONTENT ================= -->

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


<!-- ================= BILL FORM ================= -->

<div class="module">

<h2>🧾 बिल तयार करा</h2>


<form action="${pageContext.request.contextPath}/AddBillServlet"
      method="post">


<!-- ================= CUSTOMER + VEHICLE ================= -->

<div class="form-row">


<!-- CUSTOMER -->

<div class="form-group">

<label>ग्राहकाचे नाव</label>

<div class="search-select">

<input type="text"
       id="customerSearch"
       placeholder="ग्राहकाचे नाव टाइप करा..."
       autocomplete="off">

<span class="search-arrow">▼</span>

<div class="search-options"
     id="customerOptions">

<%
if(customerList != null)
{
    for(CustomerBean cb : customerList)
    {
%>

<div class="search-option"
     data-id="<%=cb.getCustomer_id()%>"
     data-value="<%=cb.getCustomer_name()%>">

    <%=cb.getCustomer_name()%>

</div>

<%
    }
}
%>

</div>

</div>


<!-- Hidden Customer ID -->

<input type="hidden"
       name="customer_id"
       id="customer_id">

</div>


<!-- VEHICLE -->

<div class="form-group">

<label>वाहन क्रमांक</label>

<div class="search-select">

<input type="text"
       id="vehicleSearch"
       placeholder="वाहन क्रमांक टाइप करा..."
       autocomplete="off">

<span class="search-arrow">▼</span>

<div class="search-options"
     id="vehicleOptions">

<%
if(vehicleList != null)
{
    for(vehicleBean vb : vehicleList)
    {
%>

<div class="search-option"
     data-id="<%=vb.getVehicle_id()%>"
     data-value="<%=vb.getVehicle_no()%>">

    <%=vb.getVehicle_no()%>

</div>

<%
    }
}
%>

</div>

</div>


<!-- Hidden Vehicle ID -->

<input type="hidden"
       name="vehicle_id"
       id="vehicle_id">

</div>

</div>


<!-- ================= BILL DATE ================= -->

<div class="form-row">

<div class="form-group">

<label>बिलाची तारीख</label>

<input type="date"
       name="bill_date"
       value="<%=java.time.LocalDate.now()%>"
       required>

</div>

</div>


<hr>


<!-- ================= SERVICE ================= -->

<h3>🔧 सेवा जोडा</h3>


<div class="form-row">


<!-- SERVICE SEARCH -->

<div class="form-group">

<label>सेवेचे नाव</label>

<div class="search-select">

<input type="text"
       id="serviceSearch"
       placeholder="सेवेचे नाव टाइप करा..."
       autocomplete="off">

<span class="search-arrow">▼</span>

<div class="search-options"
     id="serviceOptions">

<%
if(serviceList != null)
{
    for(ServiceMasterBean sb : serviceList)
    {
%>

<div class="search-option"
     data-value="<%=sb.getService_name()%>">

    <%=sb.getService_name()%>

</div>

<%
    }
}
%>

</div>

</div>

</div>


<!-- SERVICE CHARGE -->

<div class="form-group">

<label>सेवा शुल्क</label>

<input type="number"
       id="serviceCharge"
       min="0"
       placeholder="सेवा शुल्क">

</div>


<!-- ADD SERVICE -->

<div class="form-group">

<br>

<button type="button"
        id="addService">

    सेवा जोडा

</button>

</div>

</div>


<!-- ================= SERVICE TABLE ================= -->

<table id="serviceTable">

<thead>

<tr>

<th>सेवा</th>
<th>शुल्क</th>
<th>क्रिया</th>

</tr>

</thead>

<tbody>
</tbody>

</table>


<br>


<!-- ================= KM DETAILS ================= -->

<div class="form-row">


<div class="form-group">

    <label>वर्तमान किलोमीटर</label>

    <input type="number"
           name="current_km"
           placeholder="Current KM"
           min="0">

</div>

<div class="form-group">

    <label>पुढील सर्व्हिस किलोमीटर</label>

    <input type="number"
           name="next_service_km"
           placeholder="Next Service KM"
           min="0">

</div>

<div class="form-group">

    <label>पुढील सर्व्हिस तारीख</label>

    <input type="date"
           name="next_service_date">

</div>

</div>


<!-- ================= LABOUR + TOTAL ================= -->

<div class="form-row">


<div class="form-group">

<label>मजुरी शुल्क</label>

<input type="number"
       id="labourCharge"
       name="labour_charge"
       value="0"
       min="0">

</div>


<div class="form-group">

<label>एकूण रक्कम</label>

<input type="number"
       id="totalAmount"
       name="total_amount"
       value="0"
       readonly>

</div>

</div>


<!-- ================= HIDDEN SERVICE FIELDS ================= -->

<div id="hiddenFields"></div>


<br>


<button type="submit"
        class="saveBtn">

    बिल जतन करा

</button>


</form>

</div>

</div>

</div>


<script>

/* =========================================
   SEARCHABLE CUSTOMER
========================================= */

function setupSearch(inputId, optionsId, hiddenId)
{

    let input =
        document.getElementById(inputId);

    let options =
        document.getElementById(optionsId);

    let hidden =
        hiddenId
        ? document.getElementById(hiddenId)
        : null;


    /* Click Input */

    input.addEventListener("focus", function(){

        options.style.display = "block";

        filterOptions();

    });


    /* Type Search */

    input.addEventListener("input", function(){

        if(hidden)
        {
            hidden.value = "";
        }

        options.style.display = "block";

        filterOptions();

    });


    function filterOptions()
    {

        let search =
            input.value.toLowerCase().trim();

        let allOptions =
            options.querySelectorAll(".search-option");

        let found = false;


        allOptions.forEach(function(option){

            let text =
                option.innerText.toLowerCase();


            if(text.includes(search))
            {
                option.style.display = "block";
                found = true;
            }
            else
            {
                option.style.display = "none";
            }

        });


        let oldNoResult =
            options.querySelector(".no-result");


        if(oldNoResult)
        {
            oldNoResult.remove();
        }


        if(!found)
        {

            let div =
                document.createElement("div");

            div.className = "no-result";

            div.innerHTML = "काहीही सापडले नाही";

            options.appendChild(div);

        }

    }


    /* Select Option */

    options.addEventListener("click", function(e){

        if(!e.target.classList.contains("search-option"))
        {
            return;
        }


        input.value =
            e.target.getAttribute("data-value");


        if(hidden)
        {
            hidden.value =
                e.target.getAttribute("data-id");
        }


        options.style.display = "none";

    });

}


/* =========================================
   CUSTOMER SEARCH
========================================= */

setupSearch(
    "customerSearch",
    "customerOptions",
    "customer_id"
);


/* =========================================
   VEHICLE SEARCH
========================================= */

setupSearch(
    "vehicleSearch",
    "vehicleOptions",
    "vehicle_id"
);


/* =========================================
   SERVICE SEARCH
========================================= */

setupSearch(
    "serviceSearch",
    "serviceOptions",
    null
);


/* =========================================
   CLOSE SEARCH WHEN CLICK OUTSIDE
========================================= */

document.addEventListener("click", function(e){

    let boxes =
        document.querySelectorAll(".search-select");


    boxes.forEach(function(box){

        if(!box.contains(e.target))
        {

            let options =
                box.querySelector(".search-options");

            options.style.display = "none";

        }

    });

});


/* =========================================
   ADD SERVICE
========================================= */

document.getElementById("addService").onclick =
function()
{

    let serviceName =
        document.getElementById("serviceSearch")
        .value.trim();


    let serviceCharge =
        document.getElementById("serviceCharge")
        .value;


    if(serviceName == "" || serviceCharge == "")
    {

        alert("कृपया सेवेचे नाव आणि सेवा शुल्क भरा.");

        return;

    }


    let tbody =
        document.querySelector("#serviceTable tbody");


    let row =
        tbody.insertRow();


    row.insertCell(0).innerHTML =
        serviceName;


    row.insertCell(1).innerHTML =
        serviceCharge;


    row.insertCell(2).innerHTML =
        "<button type='button' onclick='removeRow(this)'>" +
        "काढून टाका" +
        "</button>";


    rebuildHiddenFields();

    calculateTotal();


    document.getElementById("serviceSearch").value = "";

    document.getElementById("serviceCharge").value = "";

};


/* =========================================
   REMOVE SERVICE
========================================= */

function removeRow(btn)
{

    btn.parentNode.parentNode.remove();

    rebuildHiddenFields();

    calculateTotal();

}


/* =========================================
   HIDDEN SERVICE FIELDS
========================================= */

function rebuildHiddenFields()
{

    let hidden = "";

    let rows =
        document.querySelectorAll("#serviceTable tbody tr");


    rows.forEach(function(row){

        let service =
            row.cells[0].innerHTML;


        let charge =
            row.cells[1].innerHTML;


        hidden +=
            "<input type='hidden' " +
            "name='service_name' " +
            "value='" + service + "'>";


        hidden +=
            "<input type='hidden' " +
            "name='service_charge' " +
            "value='" + charge + "'>";

    });


    document.getElementById("hiddenFields").innerHTML =
        hidden;

}


/* =========================================
   CALCULATE TOTAL
========================================= */

function calculateTotal()
{

    let total = 0;


    let rows =
        document.querySelectorAll("#serviceTable tbody tr");


    rows.forEach(function(row){

        total +=
            parseFloat(row.cells[1].innerHTML) || 0;

    });


    let labour =
        parseFloat(
            document.getElementById("labourCharge").value
        ) || 0;


    total += labour;


    document.getElementById("totalAmount").value =
        total;

}


/* =========================================
   LABOUR CHANGE
========================================= */

document.getElementById("labourCharge")
.addEventListener("keyup", calculateTotal);


document.getElementById("labourCharge")
.addEventListener("change", calculateTotal);

</script>


<%
String msg = request.getParameter("msg");

if("success".equals(msg))
{
%>

<script>
alert("बिल यशस्वीरित्या तयार झाले.");
</script>

<%
}
else if("error".equals(msg))
{
%>

<script>
alert("बिल तयार करताना त्रुटी आली.");
</script>

<%
}
%>


</body>

</html>