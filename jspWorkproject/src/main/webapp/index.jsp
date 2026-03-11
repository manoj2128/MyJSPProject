<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%
pro.Data.Data d = (pro.Data.Data)application.getAttribute("data");
java.util.List list = d.getData();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manoj-Manager</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    min-height:100vh;
    background: linear-gradient(#0f2027,#203a43,#2c5364,#00c6ff);
    background-size:400% 400%;
    
    padding:40px 20px;
}

@keyframes gradientBG{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

.page-title{
    text-align:center;
    color:white;
    font-size:36px;
    font-weight:600;
    margin-bottom:40px;
    letter-spacing:1px;
}

/* Glass Card */
.section{
    max-width:950px;
    margin:30px auto;
    padding:35px;
    border-radius:20px;
    backdrop-filter:blur(20px);
    background:rgba(255,255,255,0.1);
    border:1px solid rgba(255,255,255,0.2);
    box-shadow:0 8px 32px rgba(0,0,0,0.25);
    transition:0.4s ease;
}

.section:hover{
    transform:translateY(-8px);
    box-shadow:0 15px 40px rgba(0,0,0,0.4);
}

.section h2{
    text-align:center;
    margin-bottom:25px;
    color:#fff;
    font-weight:500;
}

/* Table Layout */
.form-table{
    width:100%;
    border-spacing:15px;
}

.form-table td{
    color:white;
    font-size:14px;
}

/* Inputs */
input, select{
    width:100%;
    padding:12px;
    border-radius:12px;
    border:none;
    outline:none;
    background:rgba(255,255,255,0.2);
    color:white;
    transition:0.3s;
}

input::placeholder{
    color:#eee;
}

input:focus, select:focus{
    background:rgba(255,255,255,0.35);
    box-shadow:0 0 10px rgba(255,255,255,0.5);
}

/* Buttons */
.btn{
    width:100%;
    padding:14px;
    border:none;
    border-radius:30px;
    font-weight:bold;
    letter-spacing:1px;
    cursor:pointer;
    transition:0.4s ease;
}

.insert-btn{
    background:linear-gradient(45deg,#00f260,#0575e6);
    color:white;
}

.insert-btn:hover{
    transform:scale(1.05);
    box-shadow:0 8px 20px rgba(0,0,0,0.4);
}

.list-btn{
    background:linear-gradient(45deg,#ff512f,#dd2476);
    color:white;
}

.list-btn:hover{
    transform:scale(1.05);
    box-shadow:0 8px 20px rgba(0,0,0,0.4);
}

.update-btn{
    background:linear-gradient(45deg,#8e2de2,#4a00e0);
    color:white;
}

.update-btn:hover{
    transform:scale(1.05);
    box-shadow:0 8px 20px rgba(0,0,0,0.4);
}

/* Checkbox Row */
.checkbox-row{
    display:flex;
    align-items:center;
    gap:10px;
    cursor:pointer;
}

.checkbox-row input{
    width:auto;
    cursor:pointer;
}

/* Responsive */
@media(max-width:768px){
    .form-table td{
        display:block;
        width:100%;
    }
}
/* Modern Select Style */
/* DELETE SECTION */
.delete-btn{
    background:linear-gradient(45deg,#ff416c,#ff0000);
    color:white;
}

.delete-btn:hover{
    transform:scale(1.05);
    box-shadow:0 8px 20px rgba(0,0,0,0.4);
}

.delete-select{
    width:100%;
    padding:12px 40px 12px 15px;
    border-radius:12px;
    border:1px solid rgba(255,255,255,0.4);
    outline:none;
    background:rgba(255,255,255,0.15);
    color:white;
    font-size:14px;
    cursor:pointer;
    appearance:none;
    -webkit-appearance:none;
    -moz-appearance:none;
    transition:0.3s ease;
}

.delete-select:focus{
    box-shadow:0 0 12px rgba(255,0,0,0.7);
}
</style>
</head>

<body>


<div class="page-title">Employee Management </div>

<!-- INSERT -->
<div class="section">
<h2>Insert Employee</h2>
<form id="empForm" action="EmployeeDetails.jsp" method="POST" onsubmit="setTimeout(clearForm,500)">
<table class="form-table">
<tr>
<td>First Name</td>
<td><input type="text" name="firstName" placeholder="Enter First Name" required></td>
</tr>
<tr>
<td>Last Name</td>
<td><input type="text" name="lastName" placeholder="Enter Last Name" required></td>
</tr>
<tr>
<td>Age</td>
<td><input type="number" name="Age" placeholder="Enter Age" required></td>
</tr>
<tr>
<td>Phone</td>
<td><input type="text" name="phNumber" placeholder="Enter Phone Number" required></td>
</tr>
<tr>
<td>Join Date</td>
<td><input type="datetime-local" name="JoinDate" required></td>
</tr>
<tr>
<td colspan="2">
<input type="submit" value="Add Employee" class="btn insert-btn">
</td>
</tr>
</table>
</form>
</div>

<!-- LIST -->
<div class="section">
<h2>View Records</h2>
<form action="Detailstable.jsp" method="POST">
<input type="submit" value="Open Employee Table" class="btn list-btn">
</form>
</div>



<!-- UPDATE -->
<div class="section">
<h2>Update Employee</h2>

<sql:setDataSource var="myDB"
driver="com.mysql.cj.jdbc.Driver"
url="jdbc:mysql://localhost:3306/ProjectTable"
user="root"
password="M1a2n3o4@21"/>

<sql:query dataSource="${myDB}" var="ids">
select id from EmployeesDetails
</sql:query>

<form action="Updatepage.jsp" id="updatere" method="POST"onsubmit="setTimeout(upform,500)">
<table class="form-table">

<tr>
<td>Select ID</td>
<td>
<select name="myId"
    style="
        width:100%;
        padding:12px 40px 12px 15px;
        border-radius:12px;
        border:1px solid rgba(255,255,255,0.4);
        outline:none;
        background:rgba(255,255,255,0.15);
        color:white;
        font-size:14px;
        cursor:pointer;
        appearance:none;
        -webkit-appearance:none;
        -moz-appearance:none;
        transition:0.3s ease;
    "
    onfocus="this.style.boxShadow='0 0 12px rgba(0,255,255,0.7)'"
    onblur="this.style.boxShadow='none'"
>
 <option value="Select-ID">Select ID</option>
<c:forEach var="row" items="${ids.rows}">

    <option value="${row.id}" style="background-color:black; color:white;">
        ${row.id}
    </option>
</c:forEach>

</select>
</td>
</tr>

<tr><td colspan="2" class="checkbox-row">
<input type="checkbox" name="myField" value="firstName"> First Name
</td></tr>
<tr><td colspan="2">
<input type="text" name="firstNameInput" placeholder="New First Name">
</td></tr>

<tr><td colspan="2" class="checkbox-row">
<input type="checkbox" name="myField" value="lastName"> Last Name
</td></tr>
<tr><td colspan="2">
<input type="text" name="lastNameInput" placeholder="New Last Name">
</td></tr>

<tr><td colspan="2" class="checkbox-row">
<input type="checkbox" name="myField" value="phoneNumber"> Phone
</td></tr>
<tr><td colspan="2">
<input type="text" name="phoneNumberInput" placeholder="New Phone">
</td></tr>

<tr><td colspan="2" class="checkbox-row">
<input type="checkbox" name="myField" value="Age"> Age
</td></tr>
<tr><td colspan="2">
<input type="text" name="AgeInput" placeholder="New Age">
</td></tr>

<tr><td colspan="2" class="checkbox-row">
<input type="checkbox" name="myField" value="JoinDate"> Join Date
</td></tr>
<tr><td colspan="2">
<input type="datetime-local" name="JoinDateInput">
</td></tr>

<tr>
<td colspan="2">
<input type="submit" value="Update Employee" class="btn update-btn">
</td>
</tr>

</table>
</form>
</div>
 </div>


<div class="section">

<h2>Delete Employee</h2>

<form action="Deletepage.jsp" id="del" method="POST"onsubmit="setTimeout(delform,500)">
<table class="form-table">

<tr>
<td>Select ID</td>
<td>
<select name="myDeleteId" class="delete-select">
<option value="Select-ID">Select  ID</option>
<c:forEach var="myId" items="${ids.rows}">
<option value="${myId.id}" style="background:black;color:white;">
${myId.id}
</option>
</c:forEach>
</select>
</td>
</tr>

<tr>
<td colspan="2">
<input type="submit" value="Delete Employee" class="btn delete-btn">
</td>
</tr>

</table>
</form>
</div>

<script>
function clearForm(){
    document.getElementById("empForm").reset();
}
function upform(){
	document.getElementById("updatere").reset();
}
function delform(){
	document.getElementById("del").reset();
}
</script>
</body>
</html>