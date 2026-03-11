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

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{
min-height:100vh;
display:flex;
justify-content:center;
align-items:center;
background: linear-gradient(#0f2027,#203a43,#2c5364,#00c6ff);
background-size:400% 400%;
animation:gradientBG 12s ease infinite;
}

@keyframes gradientBG{
0%{background-position:0% 50%;}
50%{background-position:100% 50%;}
100%{background-position:0% 50%;}
}

.success-card{
width:500px;
padding:40px;
border-radius:20px;
text-align:center;
backdrop-filter:blur(20px);
background:rgba(255,255,255,0.1);
border:1px solid rgba(255,255,255,0.2);
box-shadow:0 8px 32px rgba(0,0,0,0.25);
color:white;
}

.success-card h1{
font-size:28px;
margin-bottom:25px;
}

.success-card p{
font-size:16px;
margin-bottom:30px;
}

.btn{
padding:12px 30px;
border:none;
border-radius:30px;
background:linear-gradient(45deg,#00f260,#0575e6);
color:white;
font-weight:bold;
cursor:pointer;
transition:0.3s;
}

.btn:hover{
transform:scale(1.05);
box-shadow:0 8px 20px rgba(0,0,0,0.4);
}
.success-card{
animation:fadeIn 0.5s ease;
}

@keyframes fadeIn{
from{
opacity:0;
transform:translateY(-20px);
}
to{
opacity:1;
transform:translateY(0);
}
}

</style>
</head>
<body>


<%
String idParam = request.getParameter("myId");

if(idParam == null || !idParam.matches("\\d+")) {
%>

<div class="success-card">
<h1 style="color:#ff6b6b;">❌ Invalid ID</h1>
<p>Please select a valid Employee ID.</p>

<button class="btn" onclick="history.back()">
⬅ Go Back
</button>
</div>

<%
return;
}

int myKey = Integer.parseInt(idParam);

String[] myFieldArray = request.getParameterValues("myField");

if(myFieldArray == null){
%>

<div class="success-card">
<h1 style="color:#ff6b6b;">⚠ No Field Selected</h1>
<p>Please select at least one field to update.</p>

<button class="btn" onclick="history.back()">
⬅ Go Back
</button>
</div>

<%
return;
}
%>
<%
String myUpdateQuery = "update EmployeesDetails set ";

for(int i=0;i<myFieldArray.length;i++)
{
    if(i < myFieldArray.length-1)
        myUpdateQuery += myFieldArray[i] + "=?,";
    else
        myUpdateQuery += myFieldArray[i] + "=? where id=?";
}
%>

<c:set var="myQuery" value="<%=myUpdateQuery%>"/>
<c:set var="myKey" value="<%=myKey%>"/>

<sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver" url="jdbc:mysql://localhost:3306/ProjectTable" user="root" password="M1a2n3o4@21"/>
<sql:update dataSource="${myDB}" var="count">
    ${myQuery}

<%for(int k=0;k<myFieldArray.length;k++)
{
String fieldName=myFieldArray[k]+"Input";
if(myFieldArray[k].equals("age"))
{
	int ageValue=Integer.parseInt(request.getParameter(fieldName));%>
	
	<sql:param value="<%=ageValue%>"/>
<%}
else if(myFieldArray[k].equals("joinDate"))
{
	SimpleDateFormat s=new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
	java.util.Date joinDate=null;
	
	try
	{
		joinDate=s.parse(request.getParameter(fieldName));
	}
	catch(ParseException pe)
	{
		pe.printStackTrace();
	}%>
	
	<sql:param value="<%=joinDate%>"/>
	
 <% }

else
{
	String myValue=request.getParameter(fieldName);%>
	<sql:param value="<%=myValue%>"/>
<%}
}%>
<sql:param value="${myKey}"/>
</sql:update>

<div class="success-card">
<h1>✅ Record Updated Successfully</h1>
<p>The employee details were updated successfully.</p>

<button class="btn" onclick="location.href='index.jsp'">
⬅ Back to Dashboard
</button>
</div>


</body>
</html>