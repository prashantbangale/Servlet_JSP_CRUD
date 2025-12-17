<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Admission Form</title>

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
</head>

<body>

<div class="container">
<h2 align="center">Student Admission Application Form</h2>

<form action="InsertStud.jsp">
<hr>
    <label>Full Name</label>
    <input type="text" name="name" placeholder="Enter Full Name" required>

    <label>Email</label>
    <input type="email" name="email" placeholder="Enter Email" required>

    <label>Password</label>
    <input type="password" name="password" placeholder="Create Password" required>

    <label>Mobile Number</label>
    <input type="number" name="mobile" placeholder="Enter Mobile Number" required>

    <label>Address</label>
    <input type="text" name="address" placeholder="Enter Address">

    <label>Date of Birth</label>
    <input type="date" name="dob">
<hr>
    <label>Gender</label><br>
    Male<input type="radio" name="gender" value="Male"> 
    Female<input type="radio" name="gender" value="Female"> 
    <br><br>

    <label>State</label>
    <select name="state">
        <option>Select State</option>
        <option>Maharashtra</option>
        <option>Andhra Pradesh</option>
        <option>Punjab</option>
        <option>Haryana</option>
        <option>Kerala</option>
        <option>Goa</option>
    </select>

    <label>Course Applying For</label>
    <select name="course">
        <option>Select Course</option>
        <option>B.Sc</option>
        <option>B.Com</option>
        <option>BCA</option>
        <option>B.Tech</option>
        <option>MCA</option>
    </select>
<hr>
    <label>Technical Skills</label><br>
    <input type="checkbox" name="skills" value="Java"> Java
    <input type="checkbox" name="skills" value="HTML"> HTML
    <input type="checkbox" name="skills" value="CSS"> CSS
    <input type="checkbox" name="skills" value="JavaScript"> JavaScript
    <input type="checkbox" name="skills" value="React"> React
    <input type="checkbox" name="skills" value="MySQL"> MySQL
    <br><br>

    <input type="submit" value="Apply for Admission">

</form>

<br>
<a href="HomeStud.jsp">Go to Home Page</a>
</div>

</body>
</html>
 --%>
 
 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Admission Form</title>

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
        color: #333;
    }

    label {
        font-weight: bold;
        display: block;
        margin-top: 10px;
    }

    input[type=text],
    input[type=email],
    input[type=password],
    input[type=number],
    input[type=date],
    select {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border-radius: 5px;
        border: 1px solid #ccc;
    }

    .gender-group,
    .skills-group {
        margin-top: 8px;
    }

    .gender-group label,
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
    }

    input[type=submit] {
        margin-top: 20px;
        width: 100%;
        padding: 10px;
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
    }

    input[type=submit]:hover {
        background-color: #0056b3;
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
    <h2>Student Admission Application Form</h2>
<hr>
    <form action="InsertStud.jsp" method="post">

        <label>Full Name</label>
        <input type="text" name="name" placeholder="Enter Your Name" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter Your Email" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter Your Password" required>

        <label>Mobile Number</label>
        <input type="number" name="mobile" placeholder="Enter Your Mobile_No" required>

        <label>Address</label>
        <input type="text" name="address" placeholder="Enter Your Address">

        <label>Date of Birth</label>
        <input type="date" name="dob">

        <label>Gender</label>
        <div class="gender-group">
            <label><input type="radio" name="gender" value="Male"> Male</label>
            <label><input type="radio" name="gender" value="Female"> Female</label>
        </div>

        <label>State</label>
        <select name="state">
            <option value="">Select State</option>
            <option>Maharashtra</option>
            <option>Andhra Pradesh</option>
            <option>Punjab</option>
            <option>Haryana</option>
            <option>Kerala</option>
            <option>Goa</option>
        </select>

        <label>Course Applying For</label>
        <select name="course">
            <option value="">Select Course</option>
            <option>B.Sc</option>
            <option>B.Com</option>
            <option>BCA</option>
            <option>B.Tech</option>
            <option>MCA</option>
        </select>

        <label>Technical Skills</label>
        <div class="skills-group">
            <label><input type="checkbox" name="skills" value="Java"> Java</label>
            <label><input type="checkbox" name="skills" value="HTML"> HTML</label>
            <label><input type="checkbox" name="skills" value="CSS"> CSS</label>
            <label><input type="checkbox" name="skills" value="JavaScript"> JavaScript</label>
            <label><input type="checkbox" name="skills" value="React"> React</label>
            <label><input type="checkbox" name="skills" value="MySQL"> MySQL</label>
        </div>

        <input type="submit" value="Apply for Admission">
    </form>

    <a href="HomeStud.jsp">Go to Home Page</a>
</div>

</body>
</html>
 