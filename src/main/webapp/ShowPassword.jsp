<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>

    footer-btn {
        text-align: center;
        margin-top: 20px;
         padding: 8px 14px;
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 5px;
        text-decoration: none;
        font-size: 14px;
        cursor: pointer;
    }
     footer-btn:hover {
        background-color: #0056b3;
    }
</style>
</head>
<body>
<c:set var="name" value="${sessionScope.user}" />
<c:set var="password" value="${param.upassword}" />
<sql:setDataSource
    var="db"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/newdb"
    user="root"
    password="root" />
<sql:query var="result" dataSource="${db}">
    SELECT * FROM admission  ;
    <sql:param value="${name}" />
    <sql:param value="${password}" />
</sql:query>
<c:import url="HomeStud.jsp"></c:import>
<table>
 <tr>
  <th>Name</th>
  <th>Password</th>
 </tr>
 
 <c:forEach var="row" items="${result.rows}">
        <tr>
            <td>${row.name}</td>
            <td>${row.password}</td>          
        </tr>
    </c:forEach>

</table>
 <div class="footer-btn">
        <a href="HomeStud.jsp">Close Password</a>
    </div>
<!-- <a href="HomeStud.jsp">Click to Close Password</a> -->
<h2 style="color:green">Password Fatched Successfully..</h2>
</body>
</html> --%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Password Details</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #eef2f7;
    }

    .container {
        width: 500px;
        margin: 40px auto;
        background: #ffffff;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 0 15px rgba(0,0,0,0.2);
        text-align: center;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
    }

    th, td {
        border: 1px solid #ccc;
        padding: 8px;
        text-align: center;
    }

    th {
        background-color: #007bff;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    .btn {
        display: inline-block;
        margin-top: 20px;
        padding: 8px 14px;
        background-color: #007bff;
        color: white;
        border-radius: 5px;
        text-decoration: none;
        font-size: 14px;
        cursor: pointer;
    }

    .btn:hover {
        background-color: #0056b3;
    }

    .success {
        margin-top: 15px;
        color: green;
        font-weight: bold;
    }
</style>
</head>

<body>

<div class="container">
<div class="success">
        Password Fetched Successfully..
    </div>

    <h2>Login Password Details</h2>

    <sql:setDataSource
        var="db"
        driver="com.mysql.cj.jdbc.Driver"
        url="jdbc:mysql://localhost:3306/newdb"
        user="root"
        password="root" />

    <sql:query var="result" dataSource="${db}">
        SELECT name, password FROM register
    </sql:query>

    <table>
        <tr>
            <th>Name</th>
            <th>Password</th>
        </tr>

        <c:forEach var="row" items="${result.rows}">
            <tr>
                <td>${row.name}</td>
                <td>${row.password}</td>
            </tr>
        </c:forEach>
    </table>

    <a href="HomeStud.jsp" class="btn">Close Password</a>

   <!--  <div class="success">
        Password Fetched Successfully..
    </div> -->

</div>

</body>
</html>
