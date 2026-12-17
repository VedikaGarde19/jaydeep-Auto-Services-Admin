<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@page import="com.pojo.BillBean"%>
<%@page import="com.pojo.BillServiceBean"%>
<%@page import="java.util.ArrayList"%>

<%

BillBean bill = (BillBean)request.getAttribute("bill");

ArrayList<BillServiceBean> serviceList =
(ArrayList<BillServiceBean>)request.getAttribute("serviceList");

%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>चलन | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/printBill.css">
<script src="https://html2canvas.hertzen.com/dist/html2canvas.min.js"></script>

</head>

<body>

<div class="invoice">

<div class="billHeader">

   <div class="header">

    <h1>जयदीप ऑटो सर्व्हिसेस</h1><br>

        <b>पत्ता :</b>
        बुवासाहेब नगर, कोळकी, फलटण<br>
        ता. फलटण, जि. सातारा - ४१५५२३
    </p>

    <p>
        <b>संपर्क :</b> 9021721060
    </p>

</div>

<hr>

<table>

    <tr>

        <th>
            सेवा
        </th>

        <th>
            रक्कम
        </th>

    </tr>

    <%

    double serviceTotal = 0;

    if(serviceList != null)
    {

        for(BillServiceBean bsb : serviceList)
        {

            serviceTotal += bsb.getService_charge();

    %>

    <tr>

        <td>
            <%=bsb.getService_name()%>
        </td>

        <td>
            ₹ <%=bsb.getService_charge()%>
        </td>

    </tr>

    <%

        }

    }

    %>

    <tr>

        <td>
            <b>मजुरी शुल्क</b>
        </td>

        <td>
            ₹ <%=bill.getLabour_charge()%>
        </td>

    </tr>

    <tr class="total">

        <td>
            <b>एकूण रक्कम</b>
        </td>

        <td>
            ₹ <%=bill.getTotal_amount()%>
        </td>

    </tr>
    
    <tr>
    <td><b>वर्तमान किलोमीटर</b></td>
    <td><%=bill.getCurrent_km()%> KM</td>
</tr>

<tr>
    <td><b>पुढील सर्व्हिस किलोमीटर</b></td>
    <td><%=bill.getNext_service_km()%> KM</td>
</tr>

<tr>
    <td><b>पुढील सर्व्हिस तारीख</b></td>
    <td><%=bill.getNext_service_date()%></td>
</tr>

</table>

<br>

<hr><br>

<div class="note">

    <h4>टीप :</h4>

    <p>
        वाहनाची पुढील सर्व्हिस खालीलपैकी
        <b>जी अट प्रथम पूर्ण होईल</b> त्या वेळी करावी.
    </p>

    <p>✔ पुढील सर्व्हिस किलोमीटर पूर्ण झाल्यावर</p>

    <p><b>किंवा</b></p>

    <p>✔ पुढील सर्व्हिस तारीख आल्यावर</p>

    <p>
        कृपया वेळेत वाहन सर्व्हिससाठी आणावे.
    </p>

</div><br>

<hr><br>

<div class="footer">

    <h3 style="text-align: center;">
        धन्यवाद... पुन्हा भेट द्या!
    </h3>

</div>

<br>

<div class="buttonBox">

    <button type="button" onclick="window.print()" class="printBtn">

        बिल प्रिंट करा

    </button>

    <button type="button" id="downloadImage" class="downloadBtn">

        बिल डाउनलोड करा

    </button>

</div>

</div>

<script>

document.getElementById("downloadImage").addEventListener("click", function () {

    let bill = document.querySelector(".invoice");

    html2canvas(bill, {

        scale: 2,
        useCORS: true,
        backgroundColor: "#ffffff"

    }).then(function(canvas) {

        let link = document.createElement("a");

        link.download = "Bill_" + <%=bill.getBill_id()%> + ".png";

        link.href = canvas.toDataURL("image/png");

        link.click();

    });

});

</script>

</body>

</html>