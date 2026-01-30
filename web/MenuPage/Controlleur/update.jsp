<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement" %>

<% 
    HttpSession sess = request.getSession();
    if(sess == null ||sess.getAttribute("user_name") == null){
        response.sendRedirect("login.jsp?error=No_users!");
    }else{
        
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="../../bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="../../fontawesome-free-6.5.1-web/css/all.min.css"/>
        <script src="../../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="icon" href="../../fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
        <link rel="stylesheet" href="style.css">
    </head>
<body>
      <nav class="navbar navbar-expand-xl navbar-dark bg-dark">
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
            <button type="button" class="btn btn-secondary btn-sm me-3">
                <a href="../Content_Menu.jsp?user_name=<%=request.getParameter("user_name")%>&user_id=<%=request.getParameter("user_id")%>" style="text-decoration: none; color: wheat">
                    Menu Principal
                </a>
            </button>
            <form action="../../logout" method="post">
                <button type="submit" class="btn btn-danger btn-sm">Deconnexion</button>
            </form>
        </div>
    </div>
  </div>
</nav>
      
    <%
        if(request.getParameter("reservation") == "Effectuer"){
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
    <div class="display-box d-flex justify-content-center  align-items-center" style=" position: relative; height: 92.1vh;overflow: hidden; background-color: #999">
    <div class="box-content shadow p-2 rounded"  style=" background: #998.5; height: 98vh; width: 40vw;">
        <div class="container">
            <h2>Veuillez Remplir cette formulaire pour Effectuer votre reservation</h2>
            <form method="post" action="../../UpdateClientRes" >
                <div class="mb-2">
                  <label for="Nom">Nom du Passager:</label>
               
                  <input type="text" class="form-control " value="<c:out value="${sessionScope.user_name}"></c:out>" name="nom_clients" required>
                </div>
 
              <div class="mb-2"> 
                <label for="Nom">Coopérative:</label>
                <input type="text" class="form-control" name="Cooperative" required>
              </div>
 
            <div class="mb-2">
              <label >Point de départ:</label>
              <!--<input type="text" class="form-control" placeholder="Lieu de départ" name="point_depart">-->
               <select class="form-select form-select-sm" id="depart"  name="point_depart">
                  <option value="Antananarivo">Antananrivo</option>
                  <option value="Antsirabe">Antsirabe</option>
                  <option value="Majunga">Majunga</option>
                  <option value="Tamatave">Tamatave</option>
                  <option value="Antsiranana">Antsiranana</option>
                  <option value="Tulear">Tulear</option>
              </select>
        <!--<input type="text" class="form-control" name="point_depart" placeholder="Depart" required="">-->
            </div>
            <div class="mb-3">
              <label >Destination:</label>
              <select class="form-select form-select-sm" id="destination" name="point_arriver">
                  <option value="Antsirabe">Antsirabe</option>
                  <option value="Antananarivo">Antananarivo</option>
                  <option value="Majunga">Majunga</option>
                  <option value="Tamatave">Tamatave</option>
                  <option value="Antsiranana">Antsiranana</option>
                  <option value="Tulear">Tulear</option>
              </select>
                 <!--<input type="text" class="form-control" placeholder="Destination" name="point_arriver" required>-->
            </div>
            <div class="mb-3">
              <label > Date de départ:</label>
              <input type="date" class="form-control" name="date_depart" required>
            </div>
            <div class="mb-3">
              <label > Heure de départ:</label>
              <input type="time" class="form-control"  name="heure_depart" required>
            </div>
            <div class="mb-4">
              <label >Numero de Place: </label>
              <input  type="number"  name="Num_place">
              <label>Classes</label>
              <select name="classes">
                  <option value="VIP">V.I.P</option>
                  <option value="Premium">Premium</option>
              </select>
            </div>
            
            <input type="hidden" name="user_id" value="<%=request.getParameter("user_id")%>" >
            <button type="submit" class="btn btn-primary" >Envoyer</button>
          </form>
        </div>
    </div>
</div>
   <!--Affichage reservation-->
   
    <script>
//                document.querySelector("button".disable)=false;
//                document.getElementById("reservationForm").addEventListener("submit",function(event){
//                    event.preventDefault();
//                    
//                    let depart = document.getElementById("depart").value;
//                    let destination = document.getElementById("destination").value;
//
//                  // verification s'il y a redondance entre choix depart et choix destination
//                  if(depart === destination){
//                    alert("Veuillez choisir deux Endroits differents s'il vous plait!!");
//                    return;
//                  }
//                });
            </script>
</body>
</html>

  <%  
    }
%>      
