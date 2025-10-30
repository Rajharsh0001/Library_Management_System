<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
@import url('https://font.googleapis.com/css2?family=Poopins:wght@100;300;400;500;600&display=swap');
.container {
  position: relative;
  text-align: center;
  color: white;
  padding: 20px;
}

.ct{
   		background-color:#F2F1EB ;
   		text-align:center;
   		height: 50px;
   		width: 20%;
        border: 0;
        border-radius: 5px;
        outline: solid;
   	}
.option{
display : flex;
gap: 50px;
}

.top-left {
  position: absolute;
  top: 8px;
  left: 16px;
  padding: 50px;
  font-size: 50px;
  color: #013a63;
}
.image{
    border:none;
    outline: none;
    float:right;
}
.text{
    color: black;
    position: relative;
    top: 8px;
    left: 16px;
    padding: 100px 0px 10px 0px ;
    text-align: left;
   
}
:root{
    --green: #2e8351;
    --dark-color: #297e4d;
    --black: #444;
    --light-color: #666;
    --border: .1rem solid rgb(0,0,0,.1);
    --border: .1rem solid var(--black);
    --box-shadow: 0 .5rem 1rem rgba(0,0,0,.1);


}
p{
	font-size:12px;
}
*{
    font-family: 'Poppins', sans-serif;
    margin: 0; padding: 0;
    box-sizing: border-box;
    outline: none; border: none;
    text-decoration: none;
    text-transform: capitalize;
    transition: all .2s linear;
    transition: widht none;

}

html{
    font-size: 62.5%;
    overflow-x: hidden;
    scroll-behavior: smooth;
    scroll-padding-top: 5rem;
}

html::-webkit-scrollbar{
    width: 1rem;
}

html::-webkit-scrollbar-track{
    background: transparent;
}

html::-webkit-scrollbar-thumb{
    background: var(--black);
}


.header .header-1{
    background: #fff;
    padding: 1.5rem 9%;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.header .header-1 .logo{
    font-size: 2.5rem;
    font-weight: bolder;
    color: var(--black);
}

.header .header-1 .logo i{
    color: var(--green);
}

.header .header-1 .search-form{
    width: 50rem;
    height: 5rem;
    border: var(--border);
    overflow: hidden;
    background: #fff;
    display: flex;
    align-items: center;
    border-radius: .5rem;
}

.header .header-1 .search-form input{
    font-size: 1.6rem;
    padding:  0 1.2rem;
    height: 100%;
    width: 100%;
    text-transform: none;
    color: var(--black);
}
.header .header-1 .search-form label{
    font-size: 2.5rem;
    padding-right: 1.5rem;
    color: var(--black);
}

.header .header-1 .search-form label:hover{
    color:var(--green);
}

.header .header-1 .icons div,
.header .header-1 .icons a{
    font-size: 2.5rem;
    margin-left: 1.5rem;
    color: var(--black);
    cursor: pointer;
}

.header .header-1 .icons div:hover,
.header .header-1 .icons a:hover{
    color:var(--green);
}

#search-btn{
    display: none;
}

.header .header-2{
    background: var(--green);
}

.header .header-2 .navbar{
    text-align: center;
}

.header .header-2 .navbar a{
    color: #fff;
    display: inline-block;
    padding: 1.2rem;
    font-size: 1.7rem;
}

.header .header-2 .navbar a:hover{
    background: var(--dark-color);
}


.header .header-2.active{
    position: fixed;
    top:0; left:0; right:0;
    z-index: 1000;
}

.bottom-navbar{
    text-align: center;
    background: var(--green);
    position: fixed;
    bottom: 0; left: 0; right: 0;
    z-index: 1000;
    display: none;
}


.bottom-navbar a{
    font-size: 2.5rem;
    padding: 2rem;
    color: #fff;
}

.bottom-navbar a:hover{
    background: var(--dark-color);
}
.image{
  
    border:none;outline: none;float:right;
}

@media (max-width:991px) {
    html{
        font-size: 55%;
    }

   

    .header .header-1{
        padding: 2rem;
    }
    
}

@media (max-width:768px){

    html{
        scroll-padding-top: 0;
    }

    body{
       padding-bottom: 6rem; 
    }

    
    .header .header-2{
        display: none;
    }

    .bottom-navbar{
        display: block;
    }

    #search-btn{
        display: inline-block; 
    }

    .header .header-1{
        box-shadow: var(--box-shadow);
    }
    
    .header .header-1 .search-form{
        position: absolute;
        top: 115%; right: 2rem;
        width: 90%;
        box-shadow: var(--box-shadow);
    }

    .header .header-1 .search-form.header-2.active{
        top: 115%;
    }
}
.logout{
	display: flex;
	justify-content: flex-end;
}
@media (max-width:450px){
    html{
        font-size: 50%;
    }
}
</style>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>
<body>
<div class="logout">
	<%@ include file="Logout.html" %>
</div>
    <header class="header">
        <div class="header-1">
            <a href="#" class="logo"> <i class="fas fa-book"></i>Library Management</a>
            <form action="" class="search-form">
                <input type="search" name="" placeholder="search here.." id="search-box">
                <label for="search-box" class="fas fa-search"></label>
            </form>
            <div class="icons">
                <div id="search-btn" class="fas fa-search"></div>
                <a href="#" class="fas fa-book"></a>
                <a href="#" class="fas fa-heart"></a>
                <div id="login-btn" class="fas fa-user"></div>
            </div>
        </div>

        <div class="header-2">
            <nav class="navbar">
                <a href="#home">home</a>
                <a href="#arrivals">arrivals</a>
                <a href="#featured">Featured</a>
                <a href="#reviews">reviews</a>
                <a href="#contact">contact</a>
            </nav>
        </div>
    </header>
    <nav class="bottom-navbar">
        <a href="#home" class="fas fa-home"></a>
        <a href="#arrivals" class="fas fa-list"></a>
        <a href="#featured" class="fas fa-tags"></a>
        <a href="#reviews" class="fas fa-comments"></a>
        <a href="#blogs" class="fas fa-blogs"></a>
    </nav>

    <!-- Home section starts -->
    <section class="home " id="home">
        <div class="row">
            <div class="books-slider">
               <div class="wraper">
                <a href="#"><img src="" alt=""></a>
               <a href="#"><img src="" alt=""></a>
               <a href="#"><img src="" alt=""></a>
               <a href="#"><img src="" alt=""></a>
               </div> 
            </div>
        </div>
    </section>
    <script>
    
    </script>
<body>
<div class="image">
    <img src="https://img.freepik.com/premium-vector/various-people-with-smart-gadgets-books-background-education-skill-improvement-concept-vector_985641-683.jpg" alt="Snow" style="width:100%;">
</div>
<%
	response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
	 if(session.getAttribute("username")==null)
	 {
		 response.sendRedirect("login.jsp");
	 }
%>
<div class="container">
  <div class="top-left"><b>Welcome User!!!</b>
  </div>
</div>

<div class="text">
    <p>The Online Library Management System is a web-based application designed to facilitate <br> efficient library operations. Users can register, search, and browse through <br> a comprehensive catalog of books,  viewing details such as title, author, and availability. <br>The system enables seamless book reservation, check-out, return, and renewal processes,<br> while also managing fines for overdue items. Personalized user profiles provide access <br>
         to borrowing history and account details. <br>Librarians benefit from a dedicated dashboard for inventory management and handling book requests. <br> Automated notifications keep users informed about due dates and reservation confirmations. <br> With a focus on user-friendly interfaces and robust security measures, the system aims <br> to enhance the overall library experience by providing a convenient and organized platform <br>for users to interact with the library's resources.</p>
</div>
<div class="container">
</div>

<div class="option"><br><br>

<div class="ct"><h1><a href="ViewBook"><em>VIEW BOOK</em></a><br></h1></div><br><br>
<div class="ct"><h1><a href="MyBook"><em>My ISSUED BOOKS</em></a><br></h1></div>

</div>
</body>
</html>