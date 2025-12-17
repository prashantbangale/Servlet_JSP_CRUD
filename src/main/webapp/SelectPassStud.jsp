<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<style >
   body {
        font-family: Arial;
        background-color: #eef2f7;
        text-align: center;
    }
</style>
</head>
<body>

<!-- Get form parameters -->
<c:set var="name" value="${param.uname}" />
<c:set var="password" value="${param.upassword}" />

<!-- Database connection -->
<sql:setDataSource
    var="db"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/newdb"
    user="root"
    password="root" />

<!-- Check login -->
<sql:query var="result" dataSource="${db}">
    SELECT * FROM register WHERE name = ? AND password = ?
    <sql:param value="${name}" />
    <sql:param value="${password}" />
</sql:query>

<!-- Login validation -->
<c:choose>
    <c:when test="${not empty result.rows}">
        <!-- Store username in session -->
        <c:set var="user" value="${name}" scope="session" />

        <!-- Redirect to home page -->
        <c:redirect url="HomeStud.jsp" />
    </c:when>

    <c:otherwise>

        <h3 style="color:red">Incorrect Username or Password</h3>
        <c:import url="LoginStud.jsp" />
       
    </c:otherwise>
</c:choose>

</body>
</html>
