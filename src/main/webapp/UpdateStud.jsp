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
<c:set var="name" value="${param.name}" />
<c:set var="email" value="${param.email}" />
<c:set var="password" value="${param.password}" />
<c:set var="mobile" value="${param.mobile_no}" />
<c:set var="address" value="${param.address}" />
<c:set var="gender" value="${param.gender}" />
<c:set var="dob" value="${param.dob}" />
<c:set var="state" value="${param.state}" />
<c:set var="course" value="${param.course}" />
<%-- <c:set var="suject" value="${param.subject}" /> --%>
<c:set var="subjects" value="${paramValues.skills}" />
<c:set var="subject" value="" />

<c:forEach var="s" items="${subjects}">
    <c:set var="subject" value="${subject}${s}," />
</c:forEach>

<sql:setDataSource
    var="db"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/newdb"
    user="root"
    password="root" />


<sql:update dataSource="${db}">
    update admission 
    set name=?,email=?,password=?,mobile_no=?,address=?,dob=?,gender=?,state=?,course=?,subject=?
    where id=?;

    <sql:param value="${name}" />
    <sql:param value="${email}" />
    <sql:param value="${password}" />
    <sql:param value="${mobile}" />
    <sql:param value="${address}" />
    <sql:param value="${dob}" />
    <sql:param value="${gender}" />
    <sql:param value="${state}" />
    <sql:param value="${course}" />
    <sql:param value="${subject}" />
    <sql:param value="${id}" />
</sql:update>

<c:import url="HomeStud.jsp"></c:import>
<h2 style="color:green">Updated Successfully..</h2>

</body>
</html>