<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<div class="welcome">${sessionScope.user}</div>
<c:if test="${sessionScope.user != null}">
   <c:out value="Logout SuccessFully"> </c:out>
   <%@page import='LoginStud.jsp' %>
</c:if>

</body>
</html> --%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:remove var="user" scope="session" />
<%-- <%
    session.invalidate();   // destroy session
%> --%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logout</title>

<style>
    body {
        font-family: Arial;
        background-color: #eef2f7;
        text-align: center;
    }

    .box {
        width: 350px;
        margin: 80px auto;
        background: #ffffff;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 0 15px rgba(0,0,0,0.2);
    }

    a {
        text-decoration: none;
        color: #007bff;
        font-weight: bold;
    }
</style>
</head>

<body>

<%-- <div class="box">
    <h2>Logout Successful</h2>
    <p>You have been logged out.</p>
<c:import url="LoginStud.jsp"></c:import>
    <a href="LoginStud.jsp">Click to Login Again</a>
</div> --%>
<h3 style="color:green">Logout Successfully</h3>
<c:import url="LoginStud.jsp"></c:import>

</body>
</html>
