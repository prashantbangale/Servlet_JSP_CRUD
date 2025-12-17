<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%>

<c:set var="id" value="${param.id}" />

<sql:setDataSource
    var="db"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/newdb"
    user="root"
    password="root" />

<sql:query var="rs" dataSource="${db}">
    SELECT * FROM admission WHERE id = ?
    <sql:param value="${id}" />
</sql:query>
<style>
    body {
        font-family: Arial;
        background-color: #f4f4f4;
    }
    .container {
        width: 450px;
        margin: auto;
        background: #ffffff;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0px 0px 10px gray;
    }
    input, select {
        width: 100%;
        padding: 2px;
        margin: 3px ;
    } 
</style>
<html>
<body>
<div class="container">
<h2>Update Student Details</h2>

<form action="UpdateStud.jsp">
<c:forEach var="row" items="${rs.rows}">
<input type="hidden" name="id" value="${row.id}">

Name:
<input type="text" name="name" value="${row.name}"><br>

Email:
<input type="email" name="email" value="${row.email}"><br>

Password:
<input type="password" name="password" value="${row.password}"><br>

Mobile:
<input type="text" name="mobile_no" value="${row.mobile_no}"><br>

Address:
<input type="text" name="address" value="${row.address}"><br>

DOB:
<input type="date" name="dob" value="${row.dob}"><br>

Gender:
<input type="radio" name="gender" value="Male" ${row.gender=='Male'?'checked':''}>Male
<input type="radio" name="gender" value="Female" ${row.gender=='Female'?'checked':''}>Female
<br>

State:
<input type="text" name="state" value="${row.state}"><br>

Course:
<input type="text" name="course" value="${row.course}"><br>

Subject:
<input type="text" name="subject" value="${row.subject}"><br>

<input type="submit" value="Update"> <br>
<a href='HomeStud.jsp'>Click to Home</a>

</form>
</c:forEach>
</div>
</body>
</html>
 --%>
 
 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%>

<c:set var="id" value="${param.id}" />

<sql:setDataSource
    var="db"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/newdb"
    user="root"
    password="root" />

<sql:query var="rs" dataSource="${db}">
    SELECT * FROM admission WHERE id = ?
    <sql:param value="${id}" />
</sql:query>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #eef2f7;
    }

    .container {
        width: 450px;
        margin: 40px auto;
        background: #ffffff;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 0 15px rgba(0,0,0,0.2);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    label {
        font-weight: bold;
        display: block;
        margin-top: 10px;
    }

    input[type=text],
    input[type=email],
    input[type=password],
    input[type=date],
    select {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border-radius: 5px;
        border: 1px solid #ccc;
    }

    .radio-group label,
    .skills-group label {
        font-weight: normal;
        display: inline-block;
        margin-right: 10px;
    }

    input[type=radio],
    input[type=checkbox] {
        width: auto;
        margin-right: 5px;
    }

    .skills-group {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 6px;
        margin-top: 8px;
    }

    input[type=submit] {
        margin-top: 20px;
        width: 100%;
        padding: 10px;
        background-color: #28a745;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
    }

    input[type=submit]:hover {
        background-color: #1e7e34;
    }

    a {
        display: block;
        text-align: center;
        margin-top: 15px;
        text-decoration: none;
        color: #007bff;
    }

    hr {
        margin: 20px 0;
    }
</style>
</head>

<body>

<div class="container">
<h2>Update Student Details</h2>

<c:forEach var="row" items="${rs.rows}">
<form action="UpdateStud.jsp" method="post">

<input type="hidden" name="id" value="${row.id}">

<label>Full Name</label>
<input type="text" name="name" value="${row.name}">

<label>Email</label>
<input type="email" name="email" value="${row.email}">

<label>Password</label>
<input type="password" name="password" value="${row.password}">

<label>Mobile</label>
<input type="text" name="mobile_no" value="${row.mobile_no}">

<label>Address</label>
<input type="text" name="address" value="${row.address}">

<label>Date of Birth</label>
<input type="date" name="dob" value="${row.dob}">

<hr>

<label>Gender</label>
<div class="radio-group">
    <label>
        <input type="radio" name="gender" value="Male"
        ${row.gender=='Male'?'checked':''}> Male
    </label>
    <label>
        <input type="radio" name="gender" value="Female"
        ${row.gender=='Female'?'checked':''}> Female
    </label>
</div>

<label>State</label>
<input type="text" name="state" value="${row.state}">

<label>Course</label>
<input type="text" name="course" value="${row.course}">

<hr>

<label>Technical Skills</label>
<div class="skills-group">
    <label>
        <input type="checkbox" name="skills" value="Java"
        ${row.subject.contains('Java')?'checked':''}> Java
    </label>
    <label>
        <input type="checkbox" name="skills" value="HTML"
        ${row.subject.contains('HTML')?'checked':''}> HTML
    </label>
    <label>
        <input type="checkbox" name="skills" value="CSS"
        ${row.subject.contains('CSS')?'checked':''}> CSS
    </label>
    <label>
        <input type="checkbox" name="skills" value="JavaScript"
        ${row.subject.contains('JavaScript')?'checked':''}> JavaScript
    </label>
    <label>
        <input type="checkbox" name="skills" value="React"
        ${row.subject.contains('React')?'checked':''}> React
    </label>
    <label>
        <input type="checkbox" name="skills" value="MySQL"
        ${row.subject.contains('MySQL')?'checked':''}> MySQL
    </label>
</div>

<input type="submit" value="Update Student">

</form>
</c:forEach>

<a href="HomeStud.jsp">Go to Home</a>
</div>

</body>
</html>
 