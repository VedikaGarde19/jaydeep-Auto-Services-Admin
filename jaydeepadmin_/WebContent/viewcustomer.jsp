<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList"%>
<%@ page import="com.pojo.AddCustomerBean"%>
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

ArrayList<AddCustomerBean> customerList=(ArrayList<AddCustomerBean>)request.getAttribute("customerList");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>ग्राहक यादी | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">
<link rel="stylesheet" href="CSS/viewcustomer.css">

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

            <h1>Welcome Admin, <%=admin.getUsername()%></h1>

            <p>Jaydeep Auto Services Billing System</p>

        </div>

        <!-- Customer List -->

        <div class="table-box">

            <div class="table-header">

                <h2>👤 ग्राहक यादी</h2>

                <a href="addcustomer.jsp" class="add-btn">+ ग्राहक जोडा</a>

            </div>

            <table>

                <tr>

                    <th>ग्राहकाचे नाव</th>
                    <th>मोबाईल क्रमांक</th>
                    <th>ई-मेल</th>
                    <th>पत्ता</th>
                    <th>क्रिया</th>

                </tr>

                <%
                if(customerList!=null)
                {
                    for(AddCustomerBean cb : customerList)
                    {
                %>

                <tr>

                    <td><%=cb.getCustomer_name()%></td>

                    <td><%=cb.getMobile()%></td>

                    <td><%=cb.getEmail()%></td>

                    <td><%=cb.getAddress()%></td>

                    <td>

                        <a href="EditCustomerServlet?customer_id=<%=cb.getCustomer_id()%>"
                           class="edit-btn">
                           संपादित करा
                        </a>

                        <a href="DeleteCustomerServlet?customer_id=<%=cb.getCustomer_id()%>"
       class="delete-btn"
       onclick="return confirm('तुम्हाला हा ग्राहक कायमचा हटवायचा आहे का?');">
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

                    <td colspan="5">कोणताही ग्राहक उपलब्ध नाही.</td>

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