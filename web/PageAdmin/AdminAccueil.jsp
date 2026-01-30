<%@page contentType="text/html" pageEncoding="UTF-8"%>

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
        <link rel="stylesheet" href="../bootstrap-5.3.2-dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="../fontawesome-free-6.5.1-web/css/all.min.css">
        <script src="../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="stylesheet" href="../MenuPage/style.css"> 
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
            
            <form action="../logout" method="post">
                <button type="submit" class="btn btn-danger btn-sm"><i class="fas fa-sign-out-alt"></i></button>
            </form>
        </div>
    </div>
  </div>
</nav>
        
        <div class="conteneur">
            <section class="menu">
                <div class="container">
                    <ul class="list">
                        <li><a href="#?user_id=<%=request.getParameter("user_id")%>">Accueil</a></li>
                        <li><a href="listesClient.jsp?user_id=<%=request.getParameter("user_id")%>">Listes Clients</a></li>
                        <li><a href="ReservationRecent.jsp?user_id=<%=request.getParameter("user_id")%>">Listes Resrvations</a></li>
                        <li>  <form action="../logout" method="post">
                                <button type="submit" class="btn btn-default text-light">
                                    Deconnexion</button>
                         </form></li>
                    </ul>
                </div>
            </section>
            <div class="display-box">
                <div class="box-content">
                    <a href="AddCoop.jsp?user_id=<%=request.getParameter("user_id")%>" class="lien text-center">
                        <div class="box">
                            <h4> <i class="fa fa-plus-square"></i></h4>
                            <p> Insertion des nouveaux Coopératives</p>
                        </div>
                    </a>
                    <a href="infoCoop.jsp?user_id=<%=request.getParameter("user_id")%>" class="lien text-center">
                        <div class="box">
                            <h4> <i class="fas fa-clone"></i></h4>
                            <p> Voir Information des coopératives</p>
                        </div>
                    </a>
                      <a href="ReservationRecent.jsp?user_id=<%=request.getParameter("user_id")%>" class="lien text-center">
                        <div class="box">
                            <h4> <i class="fas fa-chalkboard"></i></h4>
                            <p> Consulter les reservations récents</p>
                        </div>
                    </a>
                </div>
            </div>
        </div>
        <footer>
     
        <div class="end2">
          <p class="apps">Copyright 2025  <i class="fa fa-copyright"></i></p>
        </div>
    </footer> 
        <%  
    }
%>
 
    </body>
</html>
