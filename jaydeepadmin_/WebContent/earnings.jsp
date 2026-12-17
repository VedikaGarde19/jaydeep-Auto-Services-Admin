<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.pojo.AdminBean"%>

<%
AdminBean admin = (AdminBean)session.getAttribute("admin");

if(admin == null)
{
    response.sendRedirect("index.jsp");
    return;
}

Double today   = (Double)request.getAttribute("today");
Double weekly  = (Double)request.getAttribute("weekly");
Double monthly = (Double)request.getAttribute("monthly");
Double yearly  = (Double)request.getAttribute("yearly");
Double total   = (Double)request.getAttribute("total");

Integer bills = (Integer)request.getAttribute("bills");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>कमाई | जयदीप ऑटो सर्व्हिसेस</title>

<link rel="stylesheet" href="CSS/dashboard.css">
<link rel="stylesheet" href="CSS/earningsReport.css">
</head>

<body>

<div class="container">

    <!-- Sidebar -->

    <div class="sidebar">

        <div class="logo">

            <img src="image/logo.jpeg" alt="Logo">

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

    <!-- Content -->

    <div class="content">

        <!-- Welcome -->

        <div class="welcome">

            <h1>Welcome Admin, <%=admin.getUsername()%></h1>

            <p>Jaydeep Auto Services Billing System</p>

        </div>

       
       <!-- ================= Earnings Dashboard ================= -->

<div class="dashboard">

    <div class="cards">

        <div class="card">
    <h3>💰 आजची कमाई</h3>
    <h1>₹ <%= today != null ? today : 0 %></h1>
</div>

<div class="card">
    <h3>📅 आठवड्याची कमाई</h3>
    <h1>₹ <%= weekly != null ? weekly : 0 %></h1>
</div>

<div class="card">
    <h3>📆 मासिक कमाई</h3>
    <h1>₹ <%= monthly != null ? monthly : 0 %></h1>
</div>

<div class="card">
    <h3>🗓 वार्षिक कमाई</h3>
    <h1>₹ <%= yearly != null ? yearly : 0 %></h1>
</div>

<div class="card total-card">
    <h3>💵 एकूण कमाई</h3>
    <h1>₹ <%= total != null ? total : 0 %></h1>
</div>

    </div>

    <div class="graph-box">

    <h2>📊 कमाई विश्लेषण</h2>

    <canvas id="earningsChart"></canvas>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>

const ctx = document.getElementById("earningsChart").getContext("2d");

new Chart(ctx, {

    type: "bar",

    data: {

    	labels: [
    	    "आज",
    	    "आठवडा",
    	    "महिना",
    	    "वर्ष",
    	    "एकूण"
    	],

        datasets: [{

        	label: "कमाई (₹)",

            data: [
                <%= today != null ? today : 0 %>,
                <%= weekly != null ? weekly : 0 %>,
                <%= monthly != null ? monthly : 0 %>,
                <%= yearly != null ? yearly : 0 %>,
                <%= total != null ? total : 0 %>
            ],

            backgroundColor: [
                "#00C853",
                "#2196F3",
                "#FF9800",
                "#9C27B0",
                "#F44336"
            ],

            borderColor: [
                "#00C853",
                "#2196F3",
                "#FF9800",
                "#9C27B0",
                "#F44336"
            ],

            borderWidth:2,

            borderRadius:12,

            barThickness:60

        }]

    },

    options: {

        responsive:true,

        maintainAspectRatio:false,

        animation:{
            duration:1500
        },

        plugins:{

            legend:{
                display:false
            },

            title:{
                display:true,
                text:"जयदीप ऑटो सर्व्हिसेस - कमाई अहवाल",
                font:{
                    size:20,
                    weight:'bold'
                },
                color:"#0d47a1"
            }

        },

        scales:{

            x:{

                grid:{
                    display:false
                },

                ticks:{
                    font:{
                        size:14,
                        weight:'bold'
                    }
                }

            },

            y:{

                beginAtZero:true,

                grid:{
                    color:"#e0e0e0"
                },

                ticks:{
                    stepSize:500
                }

            }

        }

    }

});

</script>
   
</body>

</html>