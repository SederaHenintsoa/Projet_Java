<%@page contentType="text/html" pageEncoding="UTF-8"%>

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
        <li class="nav-item">
            
        </li>
   
      </ul>
        <div class="d-flex">
            <button type="submit" class="btn btn-secondary btn-sm me-3"><a href="Content_Menu.jsp?user_id=<%=request.getParameter("user_id")%>" style="text-decoration: none; color: white">Menu Principal</a></button>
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
                        <li><a href="Content_Menu.jsp?user_id=<%=request.getParameter("user_id")%>">Accueil</a></li>
                        <li><a href="Reservation.jsp?user_id=<%=request.getParameter("user_id")%>">Voyage Rapide</a></li>
                        <li>  <form action="../logout" method="post">
                                <button type="submit" class="btn btn-default text-light">
                                    Deconnexion</button>
                         </form></li>
                    </ul>
                </div>
            </section>
            <div class="display-box">
                <div class="box-content">
                    <div class="lien text-center">
                        <h4>Modification</h4>
                        <p>Pour effectuer la modification vouz devrez cliquer sur modifier<br> ou
                            appeler directement la coopérative concernée avant 24 heure du départ</p>
                    </div>
                    <div>
                    <h4>Annulation</h4>
                        Chaque Réservation effectuée peuvent être annuler <br> 
                        à tout moment avant le départ
                        </div>
                </div>x
            </div>
        </div>
        <footer>

        <div class="d-flex justify-content-center end2">
          <p class="apps">Copyright 2025  <i class="fa fa-copyright"></i></p>
        </div>
    </footer> 

    </body>
</html>
        <%  
    }
%>
 