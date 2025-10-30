<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import ="java.util.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body >

<table style="font-family:sans-serif;border-collapse:collapse;width:100%" border=1 align="centre">
	<tr>
		<th>BOOK ID</th>
		<th>USER NAME</th>
		<th>ISSUE-DATE</th>
		<th>RETURN-DATE</th>
		<th>STATUS</th>
	</tr>
<%
    
    ArrayList<String[]> issue = (ArrayList<String[]>)request.getAttribute("issue");
    for(int i=0; i<issue.size(); i++)
    {
    	String[] issuebook=(String[])issue.get(i);
%>
<tr>
	<td><%=issuebook[0]%></td>
	<td><%=issuebook[1]%></td>
	<td><%=issuebook[2]%></td>
	<td><%=issuebook[3]%></td>
	<td><%=issuebook[4]%></td>
</tr>
<%
    }
%>
</table>
</body>
</html>