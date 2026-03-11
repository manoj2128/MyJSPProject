<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
    <%pro.Data.Data d = (pro.Data.Data)application.getAttribute("data");
    java.util.List list = d.getData();%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<style>

body{
    margin:0;
    padding:40px;
    font-family:'Segoe UI',sans-serif;
    background:linear-gradient(135deg,#eef2f3,#8e9eab);
}

/* Container */
.table-container{
    width:95%;
    max-width:1100px;
    margin:auto;
    background:#ffffff;
    padding:30px;
    border-radius:15px;
    box-shadow:0 10px 30px rgba(0,0,0,0.1);
}

/* Title */
.table-container h2{
    text-align:center;
    margin-bottom:25px;
    color:#2c3e50;
}

/* Table */
table{
    width:100%;
    border-collapse:collapse;
    overflow:hidden;
    border-radius:10px;
}

/* Header */
thead{
    background:linear-gradient(45deg,#667eea,#764ba2);
    color:white;
}

th{
    padding:14px;
    text-align:left;
    font-size:15px;
}

/* Body */
td{
    padding:12px;
    border-bottom:1px solid #f1f1f1;
    font-size:14px;
    color:#333;
}

/* Zebra */
tbody tr:nth-child(even){
    background:#f8f9fa;
}

/* Hover */
tbody tr:hover{
    background:#e3f2fd;
    transition:0.3s;
    transform:scale(1.01);
}

/* Responsive Scroll */
.table-responsive{
    overflow-x:auto;
}

</style>
</head>
<body>

<sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver"
         url="jdbc:mysql://localhost:3306/ProjectTable"
         user="root"  password="M1a2n3o4@21"/>
         
         <sql:query dataSource="${myDB}" var="result">
         
         select * from EmployeesDetails
         </sql:query>
 
 
<div class="table-container">
    <h2>Employee Records</h2>

    <div class="table-responsive">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Age</th>
                    <th>Phone Number</th>
                    <th>Join Date</th>
                </tr>
            </thead>

            <tbody>
               <c:forEach var="row" items="${result.rows}">
<tr>
    <td>${row.Id}</td>
    <td>${row.firstName}</td>
    <td>${row.lastName}</td>
    <td>${row.Age}</td>
    <td>${row.phoneNumber}</td>
    <td>${row.JoinDate}</td>
</tr>
</c:forEach>

            </tbody>
        </table>
    </div>
</div>
<form action="index.jsp">
<button class="back-btn"  onClick="index.jsp" >⬅ Go to Insert Page </button>
</form>
</body>
</html>