<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Details</title>

<style>
table, th, td {
    border: 2px solid black;
    border-collapse: collapse;
    padding: 5px;
}
</style>

</head>
<body>
<h3>Welcome,</h3> 
<h2 style="color:green"> ${sessionScope.user}</h2>
<hr>
<h2>STUDENT ADMISSION DETAILS</h2>

<button>
    <a href="AddStud.jsp">Add Student</a>
</button>
<br><br>

<!-- Database connection -->
<sql:setDataSource
    var="db"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/newdb"
    user="root"
    password="root" />

<!-- Fetch all employees -->
<sql:query var="result" dataSource="${db}">
    SELECT * FROM admission
</sql:query>

<!-- Display table -->
<table>
    <tr>
        <th>Id</th>
        <th>Name</th>
        <th>Email</th>
        <th>Password</th>
         <th>Mobile_no</th>
        <th>Address</th>
        <th>DOB</th>
        <th>Gender</th>
         <th>State</th>
        <th>Course</th>
        <th>Subject</th>
        <th colspan="2">Action</th>
    </tr>
    <c:forEach var="row" items="${result.rows}">
        <tr>
            <td>${row.id}</td>
            <td>${row.name}</td>
            <td>${row.email}</td>
            <td>${row.password}</td>
            <td>${row.mobile_no}</td>
            <td>${row.address}</td>
            <td>${row.dob}</td>
            <td>${row.gender}</td>
            <td>${row.state}</td>
            <td>${row.course}</td>
            <td>${row.subject}</td>
            <td>
                <a href="EditStud.jsp?id=${row.id}">Edit</a>
            </td>
            <td>
                <a href="DeleteStud.jsp?id=${row.id}">Delete</a>
            </td>
        </tr>
    </c:forEach>

</table><br>
<hr>
<button><a href="ShowPassword.jsp">Login Password</a></button>
</body>
</html>
 --%>
 
 
 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Admission Details</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #eef2f7;
    }

    .container {
        width: 95%;
        margin: 30px auto;
        background: #ffffff;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 0 15px rgba(0,0,0,0.2);
    }

    h2, h3 {
        text-align: center;
        margin: 5px 0;
    }

    .welcome {
        text-align: center;
        color: green;
        font-size: 25px;
        margin-bottom: 15px;
    }

    .top-bar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 15px;
    }

    .btn {
        padding: 8px 14px;
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 5px;
        text-decoration: none;
        font-size: 14px;
        cursor: pointer;
    }

    .btn:hover {
        background-color: #0056b3;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        font-size: 14px;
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

    .action a {
        margin: 0 4px;
        color: #007bff;
        text-decoration: none;
        font-weight: bold;
    }

    .action a:hover {
        text-decoration: underline;
    }

    .footer-btn {
        text-align: center;
        margin-top: 20px;
    }
</style>

</head>
<body>

<div class="container">

    <h3>Welcome</h3>
    <div class="welcome">${sessionScope.user}</div>
    <hr>

    <h2>STUDENT ADMISSION DETAILS</h2>

    <div class="top-bar">
        <a href="AddStud.jsp" class="btn">➕ Add Student</a>
        <a href="ShowPassword.jsp" class="btn">🔐 Login Password</a>
    </div>

    <!-- Database Connection -->
    <sql:setDataSource
        var="db"
        driver="com.mysql.cj.jdbc.Driver"
        url="jdbc:mysql://localhost:3306/newdb"
        user="root"
        password="root" />

    <!-- Fetch Records -->
    <sql:query var="result" dataSource="${db}">
        SELECT * FROM admission
    </sql:query>

    <!-- Data Table -->
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Password</th>
            <th>Mobile</th>
            <th>Address</th>
            <th>DOB</th>
            <th>Gender</th>
            <th>State</th>
            <th>Course</th>
            <th>Skills</th>
            <th colspan="2">Action</th>
        </tr>

        <c:forEach var="row" items="${result.rows}">
            <tr>
                <td>${row.id}</td>
                <td>${row.name}</td>
                <td>${row.email}</td>
                <td>${row.password}</td>
                <td>${row.mobile_no}</td>
                <td>${row.address}</td>
                <td>${row.dob}</td>
                <td>${row.gender}</td>
                <td>${row.state}</td>
                <td>${row.course}</td>
                <td>${row.subject}</td>
                <td class="action">
                    <a href="EditStud.jsp?id=${row.id}">Edit</a>
                </td>
                <td class="action">
                    <a href="DeleteStud.jsp?id=${row.id}"
                       onclick="return confirm('Are you sure you want to delete?')">
                       Delete
                    </a>
                </td>
            </tr>
        </c:forEach>
    </table>

    <div class="footer-btn">
        <a href="LogoutStud.jsp" class="btn">Logout</a>
    </div>

</div>

</body>
</html>
 