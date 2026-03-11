<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.text.*" isELIgnored="false"%>
    <%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%> 
<%
pro.Data.Data d = (pro.Data.Data)application.getAttribute("data");
java.util.List list = d.getData();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Insert title here</title>
<style>

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(#0f2027,#203a43,#2c5364,#00c6ff);
    background-size:400% 400%;
    
    font-family:'Poppins',sans-serif;
}

@keyframes gradientBG{
0%{background-position:0% 50%;}
50%{background-position:100% 50%;}
100%{background-position:0% 50%;}
}

.error-box{
    width:420px;
    padding:40px;
    border-radius:20px;
    backdrop-filter:blur(20px);
    background:rgba(255,255,255,0.12);
    border:1px solid rgba(255,255,255,0.2);
    box-shadow:0 8px 30px rgba(0,0,0,0.35);
    text-align:center;
    color:white;
}

.error-box h1{
    font-size:26px;
    margin-bottom:25px;
}

.back-btn{
    padding:12px 30px;
    border:none;
    border-radius:30px;
    background:linear-gradient(45deg,#ff512f,#dd2476);
    color:white;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.back-btn:hover{
    transform:scale(1.05);
    box-shadow:0 8px 20px rgba(0,0,0,0.4);
}

.success-box{
    width:420px;
    padding:40px;
    border-radius:20px;
    backdrop-filter:blur(20px);
    background:rgba(255,255,255,0.12);
    border:1px solid rgba(255,255,255,0.2);
    box-shadow:0 8px 30px rgba(0,0,0,0.35);
    text-align:center;
    color:white;
}

.success-box h1{
    font-size:26px;
    margin-bottom:15px;
}

.success-box p{
    opacity:0.8;
}
</style>
</head>
<body>

<%
String idStr = request.getParameter("myDeleteId");

if(idStr == null || idStr.equals("") || idStr.equals("Select-ID")){
%>

<div class="error-box">
<h1>⚠ Please Select an ID First</h1>
<button class="back-btn" onclick="history.back()">⬅ Go Back</button>
</div>


<%
}
else
{
int id = Integer.parseInt(idStr);
%>

<sql:setDataSource var="myDB"
driver="com.mysql.cj.jdbc.Driver"
url="jdbc:mysql://localhost:3306/ProjectTable"
user="root"
password="M1a2n3o4@21"/>

<sql:update dataSource="${myDB}" var="count">
delete from EmployeesDetails where id=?
<sql:param value="<%=id%>"/>
</sql:update>

<meta http-equiv="refresh" content="2;URL=index.jsp">

<div class="success-box">
<h1>✅ Record Deleted Successfully</h1>
<p>Redirecting to Home Page...</p>
</div>
<%
}
%>


</body>
</html>