<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pojo.BillBean"%>

<%
ArrayList<BillBean> billList =
(ArrayList<BillBean>)request.getAttribute("billList");
%>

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

<title>बिल इतिहास | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">
<link rel="stylesheet" href="CSS/viewBill.css">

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

<div class="module">

  <div class="table-header">

    <h2>🧾 बिल इतिहास</h2>
    
    <a href="addBill.jsp" class="add-btn">+ बिल जोडा</a>

  </div>

    <br>

    <table class="billTable">

        <thead>

            <tr>

                <th>तारीख</th>

                <th>ग्राहकाचे नाव</th>

                <th>वाहन क्रमांक</th>

                <th>एकूण रक्कम</th>

                <th>क्रिया</th>

            </tr>

        </thead>

        <tbody>

        <%

        if(billList!=null)
        {

            for(BillBean bb : billList)
            {

        %>

        <tr>

            <td><%=bb.getBill_date()%></td>

            <td><%=bb.getCustomer_name()%></td>

            <td><%=bb.getVehicle_no()%></td>

            <td>₹ <%=bb.getTotal_amount()%></td>

            <td>

                <a href="PrintBillServlet?bill_id=<%=bb.getBill_id()%>" class="printBtn">

                    प्रिंट

                </a>

                <a href="EditBillServlet?bill_id=<%=bb.getBill_id()%>" class="editBtn">

                    संपादित करा

                </a>

                <a href="DeleteBillServlet?bill_id=<%=bb.getBill_id()%>"
                   onclick="return confirm('तुम्हाला हे बिल हटवायचे आहे का?')"
                   class="deleteBtn">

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

            <td colspan="6">

                कोणतेही बिल उपलब्ध नाही.

            </td>

        </tr>

        <%

        }

        %>

        </tbody>

    </table>

</div>

</div>

</div>

</body>

</html>