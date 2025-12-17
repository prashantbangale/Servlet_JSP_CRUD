<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Register Page</h2>
<form action="AddRegisterStud.jsp">
<input type="text" name="name" placeholder="Enter Your Name "><br><br>
<input type="password" name="password" placeholder="Enter Your Password "><br><br>
<input type="email" name="email" placeholder="Enter Your Email"><br><br>
<input type="text" name="address" placeholder="Enter Your Address"><br><br>
<input type="submit" value="Register">
<a href="LoginStud.jsp">Login Here</a>
</form>

</body>
</html> --%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #eef2f7;
    }

    .container {
        width: 380px;
        margin: 60px auto;
        background: #ffffff;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 0 15px rgba(0,0,0,0.2);
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
    }

    input[type=text],
    input[type=password],
    input[type=email] {
        width: 100%;
        padding: 8px;
        margin: 10px 0;
        border-radius: 5px;
        border: 1px solid #ccc;
    }

    input[type=submit] {
        width: 100%;
        padding: 10px;
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        margin-top: 10px;
    }

    input[type=submit]:hover {
        background-color: #0056b3;
    }

    a {
        display: block;
        margin-top: 15px;
        text-decoration: none;
        color: #007bff;
        font-weight: bold;
    }

    a:hover {
        text-decoration: underline;
    }
</style>
</head>

<body>

<div class="container">
    <h2>Student Registration</h2>

    <form action="AddRegisterStud.jsp" method="post">
        <input type="text" name="name" placeholder="Enter Your Name" required>
        <input type="password" name="password" placeholder="Enter Your Password" required>
        <input type="email" name="email" placeholder="Enter Your Email" required>
        <input type="text" name="address" placeholder="Enter Your Address">

        <input type="submit" value="Register">

        <a href="LoginStud.jsp">Already Registered? Login Here</a>
    </form>
</div>

</body>
</html>
