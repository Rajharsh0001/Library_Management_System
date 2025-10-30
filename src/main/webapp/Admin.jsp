<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<%
	response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
	 if(session.getAttribute("username")==null)
	 {
		 response.sendRedirect("login.jsp");
	 }
%>
<div class="logout">
<h1 ><strong>Welcome to the Library Management System</strong></h1>
<p><%@ include file="Logout.html" %></p>
</div>
<style>
	
	hr {
    	border: none;
            border-top: 2px solid #333; 
            width: 80%; 
            margin: 20px auto;
	}
	
	.row{
		display: flex;
		gap: 150px;
	}
	.logout{
		display: flex;
		justify-content:flex-end;
		gap:150px;
	}
	h1{
		text-align:center;
	}
 	.ex {
        display: inline-flex;
        gap: 20px;
      }
      .cont {
        text-align:center;
        height: 400px;
        width: 350px;
        border-radius: 0.1cm;
        background-color: #B6C4B6;
        transition: transform 0.3s ease-in-out;
      }
      .card {
        width: 100%;
        height: 300px;
        background-color: #B6C4B6;
        
      }
      .cont:hover {
            transform: scale(1.06); 
        }
      .img {
        width: 100%;
      }
    body {
      font-family: Arial, sans-serif;
      margin: 0;
      padding: 0;
    }

    nav {
      background-color: green;
      overflow: hidden;
    }

    nav a {
      float: left;
      display: block;
      color: white;
      text-align: center;
      padding: 14px 16px;
      text-decoration: none;
    }

    nav a:hover {
      background-color: #ddd;
      color: black;
    }

    .dropdown {
      float: left;
      overflow: hidden;
    }

    .dropdown .dropbtn {
      font-size: 16px;
      border: none;
      outline: none;
      color: white;
      padding: 14px 16px;
      background-color: inherit;
      font-family: inherit;
      margin: 0;
    }

    nav a, .dropdown:hover .dropbtn {
      background-color: green;
    }

    .dropdown-content {
      display: none;
      position: absolute;
      background-color: #f9f9f9;
      min-width: 160px;
      box-shadow: 0px 8px 16px 0px rgba(0, 0, 0, 0.2);
      z-index: 1;
    }

    .dropdown-content a {
      float: none;
      color: black;
      padding: 12px 16px;
      text-decoration: none;
      display: block;
      text-align: left;
    }

    .dropdown-content a:hover {
      background-color: #ddd;
    }

    .dropdown:hover .dropdown-content {
      display: block;
    }
    
    .card {
  box-shadow: 0 4px 8px 0 rgba(0,0,0,0.2);
  transition: 0.3s;
  border-radius: 5px; 
}
.quote >img{
	heigth:500px;
	width: 60%;
}
.quote{
	display: flex;
	gap: 20px;
	background-color: black;
	color: white;
}
img {
  border-radius: 5px 5px 0 0;
}
   
.carousel-cont { 
    
    justify-content: center; 
    align-items: center; 
    box-sizing: border-box;
} 
  
.carousel { 
    position: relative; 
    width: 100%; 
    height: 550px; 
    overflow: hidden; 
    background-color: #cdcdcd; 
} 
  
.carousel-item .slide-image { 
    width: 100%; 
    height: 550px; 
    background-size: cover; 
    background-repeat: no-repeat; 
} 
  
.carousel-item { 
    position: absolute; 
    width: 100%; 
    height: 550px; 
    border: none; 
    top: 0; 
    left: 100%; 
} 
  
.carousel-item.active { 
    left: 0; 
    transition: all 0.5s ease-out; 
} 
  
.carousel-item div { 
    height: 100%; 
} 
  
.red { 
    background-color: red; 
} 
  
.green { 
    background-color: green; 
} 
  
.yellow { 
    background-color: yellow; 
} 
  
.violet { 
    background-color: violet; 
}
.col-md-12{
align-item:center;
color:#333
}

    @media (max-width: 600px) {
      nav a, .dropdown .dropbtn {
        float: none;
        display: block;
        text-align: left;
        width: 100%;
        box-sizing: border-box;
      }

      .dropdown {
        display: block;
      }

      .dropdown-content {
        box-sizing: border-box;
        width: 100%;
        position: static;
      }
       
    }
  </style>
</head>
<body>
  <nav>
    <a href="#">Home</a>
    <a href="#">Books</a>
    <div class="dropdown">
      <button class="dropbtn">Categories</button>
      <div class="dropdown-content">
        <a href="#">Fiction</a>
        <a href="#">Mystery</a>
        <a href="#">Finance</a>
        <a href="#">Motivational</a>
        <a href="#">Self-help</a>
      </div>
    </div>
    <a href="#">Members</a>
    <a href="#">About Us</a>
  </nav>

  <div style="padding: 20px;">
  </div>
<div class="carousel-cont">
  <div class="carousel"> 
        <div class="carousel-item"> 
            <div class="slide-image"
                style="background-image:  
url('https://wallpapercave.com/wp/wp3781073.jpg');"> 
            </div> 
        </div> 
        <div class="carousel-item"> 
            <div class="slide-image"
                style="background-image:  
url('https://i.pinimg.com/originals/aa/2b/5d/aa2b5dde1fbc9a1b3fc82a8a238f0631.jpg');"> 
            </div> 
        </div> 
        <div class="carousel-item"> 
            <div class="slide-image"
                style="background-image:  
url('https://wallpapercave.com/wp/wp7406306.png');"> 
            </div> 
        </div> 
        <div class="carousel-item"> 
            <div class="slide-image"
                style="background-image:  
url('https://wallpaperaccess.com/full/266326.jpg');">
            </div> 
        </div> 
    </div>
    <script >
   

</script>
    
 <div style="padding: 20px;">
  </div>
 </div><br><br>
<div class="ex">
      <div class="cont">
          <img src="https://wallpapercave.com/wp/wp4430596.jpg" alt="" class="card"/>
          <p><a href="ViewBook"><em>ViewBook</em></a><p>
        </div>
     
      <div class="cont">
        
          <img src="https://th.bing.com/th/id/OIP.zoH82Tf4u8M8-_b1ECOFiwHaE8?rs=1&pid=ImgDetMain" alt="" class="card"/>
          <p><a href="AddBook.jsp"><em>Add Book</em></a></p>
        </div>
    
      <div class="cont">
          <img src="https://www.ceoiq.com/wp-content/uploads/2015/01/83163717.jpg" alt="" class="card"/>
          <p><a href="DeleteBook.jsp"><em>Delete Book</em></a></p>
        </div>
        
        <div class="cont">
          <img src="https://th.bing.com/th/id/OIP.hxcUheyfQkl1dKghCHaqmAHaEK?rs=1&pid=ImgDetMain" alt="" class="card"/>
          <p><a href="addIssue.jsp"><em>Issued book</em></a></p>
        </div>
      </div>
<br><br>
<footer class="footer" style="background-color:black; color:white">
      <div class="container">
        <div class="row">
          <div class="col-md-4">
            <h4>About Us</h4>
            <p>
              Welcome to OUR LIBRARY, your trusted source for books and
              resources.<br>Explore our extensive collection and enhance your
              reading experience.
            </p>
          </div>
          <div class="col-md-4">
            <h4>Contact Information</h4>
            <p>
              <i class="fas fa-map-marker-alt"></i> [Library Address, City,
              State, ZIP]
            </p>
            <p><i class="fas fa-phone"></i> [Phone Number]</p>
            <p>
              <i class="fas fa-envelope"></i>
              <a href="mailto:info@yourlibrary.com">info@yourlibrary.com</a>
            </p>
          </div>
          <div class="col-md-4">
            <h4>Quick Links</h4>
            <ul>
              <li><a href="">Home</a></li>
              <li><a href="">Catalog</a></li>
              <li><a href="">Events</a></li>
              <li><a href="">Membership</a></li>
              <li><a href="">Contact</a></li>
            </ul>
          </div>
        </div>
      </div><hr>
      <div class="bottom-bar">
        <div class="container">
          <div class="row">
            <div class="col-md-12">
              <p>
                 &copy; 2023 OUR LIBRARY. All Rights Reserved. | Designed
                by [harsh,rakshyandha,aniket,subha]
              </p>
            </div>
          </div>
        </div>
      </div>
    </footer>
</body>
</html>