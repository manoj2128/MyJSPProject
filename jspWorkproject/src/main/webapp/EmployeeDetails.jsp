<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*,java.util.*,java.text.*" isELIgnored="false"%>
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
<title>Manager-Manoj</title>
<style>
    body{
        margin: 0;
        padding: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #d4edda, #c3e6cb);
        font-family: Arial, sans-serif;
    }

    .success-box{
        background-color: #ffffff;
        padding: 40px 60px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        animation: fadeIn 0.5s ease-in-out;
    }

    .success-box h1{
        color: #155724;
        margin-bottom: 25px;
    }

    .back-btn{
        display: inline-block;
        padding: 10px 25px;
        background-color: #28a745;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-weight: bold;
        transition: 0.3s;
    }

    .back-btn:hover{
        background-color: #218838;
        color: white;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }
</style>
</head>
<body>


<%String fName=request.getParameter("firstName");
String lName=request.getParameter("lastName");
String ageStr=request.getParameter("Age");
String phNumber=request.getParameter("phNumber");

int age=Integer.parseInt(ageStr);

String jDateStr=request.getParameter("JoinDate");

java.sql.Date jDate=null;

try
{
	SimpleDateFormat s=new SimpleDateFormat("yyyy-MM-dd'T'hh:mm");
	jDate=new java.sql.Date(s.parse(jDateStr).getTime());
	
}
catch(ParseException pe)
{
	pe.printStackTrace();
}




%>

<sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver"
         url="jdbc:mysql://localhost:3306/ProjectTable"
         user="root"  password="M1a2n3o4@21"/>
         
 <sql:update dataSource="${myDB}" var="count">
 
 insert into  EmployeesDetails(firstName,lastName,Age,phoneNumber,JoinDate) values (?,?,?,?,?)
 
 <sql:param value="<%=fName%>"></sql:param>
 <sql:param value="<%=lName%>"></sql:param>
 <sql:param value="<%=age%>"></sql:param>
 <sql:param value="<%=phNumber%>"></sql:param>
 <sql:param value="<%=jDate%>"></sql:param>
 
 
 
 
 </sql:update>



<div class="success-box">
        <h1>🎉 ${count} Record(s) Inserted Successfully ✅</h1>
        <button class="back-btn"> <a href="index.jsp" >⬅ Go to Insert Page </a></button>
        
    </div>

</body>
</html>