
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
          <link rel="stylesheet" href="../bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="../fontawesome-free-6.5.1-web/css/all.min.css"/>
        <script src="../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="icon" href="../fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
        <link rel="stylesheet" href="info.css">
    </head>
    <body>
        <div>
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
            <button type="button" class="btn btn-secondary btn-sm me-3"><a style="text-decoration: none; color: wheat" href="AdminAccueil.jsp?user_id=<%=request.getParameter("user_id")%>">Menu Principal</a></button>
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
                        <li><a href="AdminAccueil.jsp?user_id=<%=request.getParameter("user_id")%>">Accueil</a></li>
                        <li><a href="listesClient.jsp?user_id=<%=request.getParameter("user_id")%>">Listes Clients</a></li>
                        <li><a href="ReservationRecent.jsp?user_id=<%=request.getParameter("user_id")%>">Listes Resrvations</a></li>
                        <li>  <form action="../logout" method="post">
                                <button type="submit" class="btn btn-default text-light">
                                    Deconnexion</button>
                         </form></li>
                    </ul>
                </div>
        </section>
        
        <div class="display2">
          <div class="display">
         <div class="row mt-5">
         <div class="card" style="width:400px">
            <div class="card-body">
                <h6 class="card-title"><i class="fa fa-car"></i> Soatrans</h6>
              <ul>
                  <li><p class="card-text">Destination Disponible:</p></li>
                  <li>Antananarivo</li>
                  <li>Antsirabe</li>
                  <li>Tamatave</li>
                  <li>Majunga</li>
              </ul>
            </div>
        </div>
             <div class="card" style="width:400px">
            <div class="card-body">
                <h6 class="card-title"><i class="fa fa-car"></i> Soatrans</h6>
              <ul>
                  <li><p class="card-text">Destination Disponible:</p></li>
                  <li>Antananarivo</li>
                  <li>Antsirabe</li>
                  <li>Tamatave</li>
                  <li>Majunga</li>
              </ul>
            </div>
        </div>
             <div class="card" style="width:400px">
            <div class="card-body">
                <h6 class="card-title"><i class="fa fa-car"></i> Soatrans</h6>
              <ul>
                  <li><p class="card-text">Destination Disponible:</p></li>
                  <li>Antananarivo</li>
                  <li>Antsirabe</li>
                  <li>Tamatave</li>
                  <li>Majunga</li>
              </ul>
            </div>
        </div>
             <div class="card" style="width:400px">
            <div class="card-body">
                <h6 class="card-title"><i class="fa fa-car"></i> Soatrans</h6>
              <ul>
                  <li><p class="card-text">Destination Disponible:</p></li>
                  <li>Antananarivo</li>
                  <li>Antsirabe</li>
                  <li>Tamatave</li>
                  <li>Majunga</li>
              </ul>
            </div>
        </div>
             <div class="card" style="width:400px">
            <div class="card-body">
                <h6 class="card-title"><i class="fa fa-car"></i> Soatrans</h6>
              <ul>
                  <li><p class="card-text">Destination Disponible:</p></li>
                  <li>Antananarivo</li>
                  <li>Antsirabe</li>
                  <li>Tamatave</li>
                  <li>Majunga</li>
              </ul>
            </div>
        </div>
             <div class="card" style="width:400px">
            <div class="card-body">
                <h6 class="card-title"><i class="fa fa-car"></i> Soatrans</h6>
              <ul>
                  <li><p class="card-text">Destination Disponible:</p></li>
                  <li>Antananarivo</li>
                  <li>Antsirabe</li>
                  <li>Tamatave</li>
                  <li>Majunga</li>
              </ul>
            </div>
        </div>
         </div>
        </div>  
      <!-- fin div conteneur -->
      </div>
      </div>
      <footer>
        <div class="end1">
          <span class="info">Contact<i class=""></i> </span><br/>
          <span class="info">Email <i class="fa fa-globe"></i></span>
        </div>
        <div class="end2">
          <p class="apps">Copyright 2025  <i class="fa fa-copyright"></i></p>
        </div>
    </footer>
  </div>
    </body>
</html>
