<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" import ="java.util.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<table style="font-family:sans-serif;border-collapse:collapse;width:100%">
	<tr>
		<th>BID</th>
		<th>UNAME</th>
		<th>ISSUE-DATE</th>
		<th>RETURN-DATE</th>
		<th>STATUS</th>
	</tr>
<%
    
    ArrayList<String[]> MY = (ArrayList<String[]>)request.getAttribute("MY");
    for(int i=0; i<MY.size(); i++)
    {
    	String[] MYbook=(String[])MY.get(i);
%>
<tr>
	<td><%=MYbook[0]%></td>
	<td><%=MYbook[1]%></td>
	<td><%=MYbook[2]%></td>
	<td><%=MYbook[3]%></td>
	<td><%=MYbook[4]%></td>
</tr>
<%
    }
%>
</table>
</body>
</html>