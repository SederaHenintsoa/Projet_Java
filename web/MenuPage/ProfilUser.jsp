<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.io.PrintWriter"%>

<% 
    HttpSession sess = request.getSession();
    if(sess == null ||sess.getAttribute("user_name") == null){
        response.sendRedirect("login.jsp?error=No users!");
    }else{

%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Liste_COOP</title>
             <link rel="stylesheet" href="../bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="../fontawesome-free-6.5.1-web/css/all.min.css"/>
        <script src="../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="icon" href="../fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
    </head>
    <body class="">
          <nav class="navbar navbar-expand-sm navbar-dark bg-dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="">COOP-RES</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mynavbar">
      <span class="navbar-toggler-icon"></span>
    </button>
     
    <div class="collapse navbar-collapse" id="mynavbar">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link" href="javascript:void(0)"></a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="javascript:void(0)"></a>
        </li>
        <li class="nav-item">
           
        </li>
        
      </ul>
        
    </div>
      <div class="d-flex">
          <button type="button" class="btn btn-secondary btn-sm me-3">
              <a style="text-decoration: none; color: wheat" href="Content_Menu.jsp?user_name=<%=request.getParameter("user_name")%>&user_id=<%=request.getParameter("user_id")%>" style="text-decoration: none; color: white;">Menu Principal</a>
          </button>
            <form action="../logout" method="post">
                <button type="submit" class="btn btn-danger btn-sm">Deconnexion</button>
            </form>
        </div>
  </div>
</nav>  
       <div class="d-flex justify-content-center bg-secondary align-items-center vh-100">
            <div class="w-400 shadow p-5 rounded bg-light">
                 <div class="d-flex justify-content-center align-items-center flex-column">
<!--                    <h3 class="mb-3 align-items-center">Bienvenue dans <br>l'application Coop-Res</h3>-->
                     <i class="fa fa-user-circle fs-1 mb-2"></i>
                    <h5 class="display-2 fs-1 text-center mb-2">BIENVENUE</h5>
                    <P>VOus êtes connecter en tant que: </P>
                    <i class="fa fa-user"></i>
                    <button type="button" class="btn btn-primary rounded btn-sm me-2 mt-3">
                        <a href="Content_Menu.jsp?user_name=<%=request.getParameter("user_name")%>&user_id=<%=request.getParameter("user_id")%>" style="text-decoration: none; color: white;">
                            <span><c:out value="${sessionScope.user_name}"></c:out></span>
                        </a>
                    </button>
                    <button type="button" class="btn btn-secondary color-light rounded btn-sm me-2 mt-3">
                        <a href="Resultat.jsp?user_name=<%=request.getParameter("user_name")%>&user_id=<%=request.getParameter("user_id")%>"
                               style="text-decoration: none; color: black;">
                                Voir Ma reservation
                        </a>
                    </button>
                            
                </div>
            </div>
        </div>
        
</body>
</html>
<%
    }
%>