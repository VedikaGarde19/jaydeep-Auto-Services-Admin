<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Jaydeep Services | Garage Billing System</title>

<link rel="icon" href="image/logo.jpeg">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link rel="stylesheet" href="CSS/home.css">

</head>


<body>

<br><br><br><br>

<div class="container">

    <!-- Admin Login -->

    <div class="login-box">


        <h2>Admin Login</h2>


        <form action="LoginServlet" method="post">


            <input type="text"
                   name="username"
                   placeholder="Enter Username"
                   required>


            <input type="password"
                   name="password"
                   placeholder="Enter Password"
                   required>


            <button type="submit">
                Login
            </button>


        </form>


    </div>


</div>



</body>

</html>