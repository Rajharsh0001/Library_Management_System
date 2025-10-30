<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<style>
    *{
        padding: 0;
        margin: 0;
        font-family: sans-serif;
    }
    body{
        background-image: url('https://wallpapers.com/images/high/writter-letter-and-reference-book-rgpunhrx5w7b2u8w.webp');
        background-size: cover;
        color: #fff;
    }
    .registration-form{
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        width: 350px;
    }

    .registration-form h1{
        font-size: 40px;
        text-align: center;
        text-transform: uppercase;
        margin: 40px 0;

    }

    .registration-form p{
        font-size: 20px;
        margin: 15px 0;
    }

    .registration-form input{
        font-size: 16px;
        padding: 15px 10px;
        width: 100%;
        border: 0;
        border-radius: 5px;
        outline: none;
    }
    .registration-form button{
        font-size: 18px;
        font-weight: bold;
        margin: 20px 0;
        padding: 10px 15px;
        width: 50%;
        border: 0;
        border-radius: 5px;
        background-color: #fff;
    }
    .registration-form button:hover{
        color: green;
    }
</style>
<body style="background-color:black">


 <div class="registration-form">
        <h1>ENTER THE INFORMATION TO Add Book</h1>
        <form action="AddBook" method="post">
            <p>Book Id</p>
            <input type="text" name="BID" placeholder="BID">
            <p>Book Name</p>
            <input type="text" name="BNAME" placeholder="BNAME"><br>
 	        <p>Genre</p>
            <input type="text" name="GENRE" placeholder="GENRE"><br>
 	        <p>Price</p>
            <input type="number" name="PRICE" placeholder="PRICE"><br><br>
            <input type="submit" value="Add">
 			</form><br>
 			<form action="ViewBook" >
 			<input type="submit" value="Back">
 			</form><br>
    </div>
 <%
	if(session.getAttribute("msg")!=null){
		out.print(session.getAttribute("msg"));
		session.setAttribute("msg", null);
	}
%>
</body>
</html>