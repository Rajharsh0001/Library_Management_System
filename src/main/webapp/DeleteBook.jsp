<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body background=https://wallpapercave.com/wp/wp4072652.jpg>

<h1><bold>DELETION OPERATION:--</bold></h1><br>
 <form action="DeleteBook" >
 <h2>Enter the Book's unique ID :<h2><input type="number" name="BID"><br><br>
 <input type="submit" value="done">
 </form>
 <%
	if(session.getAttribute("msg")!=null){
		out.print(session.getAttribute("msg"));
		session.setAttribute("msg", null);
	}
%>
</body>
</html>