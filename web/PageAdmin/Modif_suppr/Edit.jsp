<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.*" %>

<% 
    HttpSession sess = request.getSession();
    if(sess == null ||sess.getAttribute("nom_admin") == null){
        response.sendRedirect("../Admin.jsp?error=No users!");
    }else{

%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="../../bootstrap-5.3.2-dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="../../fontawesome-free-6.5.1-web/css/all.min.css">
        <script src="../../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="stylesheet" href="../style.css"> 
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
        <li class="nav-item">
            
        </li>
   
      </ul>

        <div class="d-flex">
            
            <form action="../../logout" method="post">
                <button type="submit" class="btn btn-danger btn-sm"><i class="fas fa-sign-out-alt"></i></button>
            </form>
        </div>
    </div>
  </div>
</nav>
        <div class="container mt-3">
         <div class="d-flex justify-content-center align-items-center vh-80">
            <div class="w-500 shadow p-5 rounded-4">
               <form method="post" action="../../UpdateClients">
                <div class="d-flex justify-content-center align-items-center flex-column">
<!--                    <h3 class="mb-3 align-items-center">Bienvenue dans <br>l'application Coop-Res</h3>-->
                          <h2 class="text-center">Mise à jour du Client</h2>
                            <p class="text-center">Veuillez remplir la Formulaire</p>    
                </div>
              <input type="hidden" name="user_id" value="<%= request.getParameter("user_id") %>">

                   <div class="mb-3">
                     <label for="Nom" class="form-label">Noms et Prénoms</label>
                     <input type="text" class="form-control"  name="name" required>
                    </div>
                    <div class="mb-3">
                     <label for="Nom" class="form-label">Nom de l'utilisateur</label>
                     <input type="text" class="form-control"  placeholder="Entrez Votre Nom" name="user_name" required>
                    </div>
                 
                   
                    <div class="mb-3">
                     <label for="numero" class="form-label">Téléphone:</label>
                     <input type="text" class="form-control" placeholder="Entrez votre numero" name="user_mobile" required>
                    </div>
                     <div class="mb-1">
                        <label for="numero">Genre:</label><br>
                     <div class="form-check">
                        <input class="form-check-input" type="radio" id="check1" name="categorie" value="Homme">
                        <label class="form-check-label">Homme</label>
                      </div>
                        <div class="form-check">
                        <input class="form-check-input" type="radio" id="check1" name="categorie"  value="Femme">
                        <label class="form-check-label">Femme </label>
                      </div>
                    </div>
                   <input type="submit" value="Valider" class="btn btn-success  w-100">
                  
                    <div class="mt-3">
                       <a href="MenuPage/login.jsp"  style="text-decoration:none;">Se connecter?</a>
                       <a href="Accueil.jsp">Menu principal</a>
                    </div>
                 </form>
            </div>
        </div>
    </div>

<!--        <footer>
     
        <div class="end2">
          <p class="apps">Copyright 2025  <i class="fa fa-copyright"></i></p>
        </div>
    </footer> -->
        <%  
    }
%>
 
    </body>
</html>

      


