<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<style>
.f{
	font-size: 20px;
    margin: 15px 0;
}
.beauty input{
 		font-size: 16px;
        padding: 15px 10px;
        width: 15%;
        border: 0;
        border-radius: 5px;
        outline: solid;
        }
   .button{
   		background-color:#F2F1EB ;
   		text-align:center;
   		height: 50px;
   		width: 15%;
        border: 0;
        border-radius: 5px;
        outline: solid;
   	}
</style>
<body>
<img src=https://www.edusys.co/images/library.png style="border:none;outline: none;float:right">
<h1>ENTER THE INFORMATION</h1>
<div class="beauty">
 <form action="addIssue" method="post">
 	<div class="f">BOOK ID<br><input type="number" name="BID" placeholder="BID"><br></div>
 	<div class="f">USER NAME<br><input type="text" name="UNAME" placeholder="UNAME"><br></div>
 	<div class="f">ISSUE_DATE<br><input type="Date" name="ISSUE_DATE" placeholder="ISSUE_DATE"><br></div>
 	<div class="f">RETURN_DATE<br><input type="Date" name="RETURN_DATE" placeholder="RETURN_DATE"><br></div><br>
 	<input type="submit" value="Add">
 </form><br>
 	<a href="Issue"><div class="button">Back</div></a>
</div>
 <%
	if(session.getAttribute("msg")!=null){
		out.print(session.getAttribute("msg"));
		session.setAttribute("msg", null);
	}
%>
</body>
</html>