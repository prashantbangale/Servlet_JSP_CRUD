<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<c:set var="id" value="${param.id}" />
<sql:setDataSource
    var="db"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/newdb"
    user="root"
    password="root" />


<sql:update dataSource="${db}">
   delete from admission where id=?;
    <sql:param value="${id}" />
</sql:update>

<c:import url="HomeStud.jsp"></c:import>
<h2 style="color:green">Record Deleted Successfully..</h2>

</body>
</html>