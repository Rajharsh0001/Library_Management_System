<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import ="java.util.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body >
<table style="font-family:sans-serif;border-collapse:collapse;width:100%">
	<tr>
		<td>BID</td>
		<td>BNAME</td>
		<td>GENRE</td>
		<td>PRICE</td>
	</tr>
<%
    
    ArrayList<String[]> book = (ArrayList<String[]>)request.getAttribute("book");
    for(int i=0; i<book.size(); i++)
    {
    	String[] bookView=(String[])book.get(i);
%>
<tr>
	<td><%=bookView[0]%></td>
	<td><%=bookView[1]%></td>
	<td><%=bookView[2]%></td>
	<td><%=bookView[3]%></td>
</tr>
<%
    }
%>
</table>
</body>
</html>