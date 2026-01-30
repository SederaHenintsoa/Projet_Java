<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="javax.servlet.http.HttpSession" %>

<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("user_name") == null || sess.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp?error=No users!");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="../bootstrap-5.3.2-dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="../fontawesome-free-6.5.1-web/css/all.min.css">
        <script src="../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="stylesheet" href="style.css"> 
    </head>
    <body>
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
                        <li class="nav-item"></li>
                    </ul>

                    <div class="d-flex">
                        <div class="d-flex user me-3">
                            <button type="button" class="btn btn-success btn btn-sm me-3">
                                <i class="fa fa-user me-1"></i>
                                <a href="ProfilUser.jsp?user_name=${sessionScope.user_name}&user_id=${sessionScope.user_id}" style="text-decoration: none">
                                    <span style="text-decoration: none; color: white"> 
                                        <c:out value="${sessionScope.user_name}" />
                                    </span>
                                </a>
                            </button>

                            <form action="../logout" method="post">
                                <button type="submit" class="btn btn-danger btn-sm me-3" >
                                    <i class="fas fa-sign-out-alt"></i>
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </nav>
                                 
    
            
        <div class="conteneur">
            <section class="menu">
                <div class="container">
                    <ul class="list">
                        <li><a href="#">Accueil</a></li>
                        <li>
                            <a href="ProfilUser.jsp?user_id=${sessionScope.user_id}&user_name=${sessionScope.user_name}" style="text-decoration: none; color: white;">Voir Profil</a>
                        </li>
                        <li>
                            <a href="Reservation.jsp?user_id=${sessionScope.user_id}">Voyage Rapide</a>
                        </li>
                        <li>  
                            <form action="../logout" method="post">
                                <button type="submit" class="btn btn-default text-light">Déconnexion</button>
                            </form>
                        </li>
                    </ul>
                </div>
            </section>
                        
       
            <%
                if(request.getParameter("login") == "Effectuer"){
            %>
                <div class="toast show">
                  <div class="toast-header">
                    Ticket De Reservation
                    <button type="button" class="btn-close" data-bs-dismiss="toast"></button>
                  </div>
                  <div class="toast-body">

                  </div>
                </div>
            <%
                }
            %>
            
       
            <div class="display-box">
                <div class="box-content">
                    <a href="List_cooperative.jsp?user_id=${sessionScope.user_id}&user_name=${sessionScope.user_name}" class="lien text-center">
                        <div class="box">
                            <h4> <i class="fas fa-caravan"></i></h4>
                            <p>Voir les listes des coopératives Disponibles</p>
                        </div>
                    </a>
                    <a href="information.jsp?user_id=${sessionScope.user_id}" class="lien text-center">
                        <div class="box">
                            <h4> <i class="fa fa-car"></i></h4>
                            <p>Voir les Informations concernant les coopératives</p>
                        </div>
                    </a>
                    <a href="supplement.jsp?user_id=${sessionScope.user_id}" class="lien text-center">
                        <div class="box">
                            <h4> <i class="fa fa-car"></i></h4>
                            <p>Information supplémentaire</p>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <footer>
            <div class="end2">
                <p class="apps">Copyright 2025 
                    <i class="fa fa-copyright"></i>
                </p>
            </div>
        </footer>
    </body>
</html>
