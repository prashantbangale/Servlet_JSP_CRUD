<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>
<style>
 body {
        font-family: Arial;
        background-color: #eef2f7;
        text-align: center;
    }
</style>
</head>

<body>

<c:set var="name" value="${param.name}" />
<c:set var="password" value="${param.password}" />
<c:set var="email" value="${param.email}" />
<c:set var="address" value="${param.address}" />


<sql:setDataSource
    var="db"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/newdb"
    user="root"
    password="root" />


<sql:update dataSource="${db}">
    INSERT INTO register VALUES (?, ?, ?, ?)
    <sql:param value="${name}" />
    <sql:param value="${password}" />
    <sql:param value="${email}" />
    <sql:param value="${address}" />
</sql:update>

<h2 style="color:green">Register Successfully..</h2>
<c:import url="LoginStud.jsp" />


</body>
</html>
