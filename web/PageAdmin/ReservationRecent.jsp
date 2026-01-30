<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.io.PrintWriter"%>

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
        <title>Liste_COOP</title>
             <link rel="stylesheet" href="../bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="../fontawesome-free-6.5.1-web/css/all.min.css"/>
        <script src="../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="icon" href="../fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
    </head>
    <body class="bg-secondary">
          <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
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
        <form class="d-flex" >
        <input class="form-control-xl rounded  me-1" type="text" name="recherche" placeholder="Recherche...">
        <input type="submit" class="btn btn-primary btn btn-sm  me-4" value="send">
      </form>
         <form action="../logout" method="post">
                <input type="submit" class="btn btn-danger btn-sm" value="Deconnexion">
            </form>
    </div>
  </div>
</nav>
 <%  
            try{
            if(request.getParameter("recherche") != null){
                Class.forName("oracle.jdbc.driver.OracleDriver");
          
                Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
        
                 Statement stmt =conn.createStatement();
                String ordre ="SELECT * FROM listes_reservation WHERE nom_clients LIKE '%"+request.getParameter("recherche")+"%'";
                ResultSet res=stmt.executeQuery(ordre);
                while(res.next()){
                %>
                
            <div class="container mt-3">
              <h2>Resultat du recherche</h2>
              <div class="container " style="display: flex; justify-content: flex-end">
                  <a class="btn btn-warning" href="ReservationRecent.jsp?user_id=<%=request.getParameter("user_id")%>" style="text-decoration: none; color:black;">Close</a>
              </div>
              <table class="table table-primary mt-2">
                <thead>
                <tr>
                    
                    <th>Nom du client</th>
                    <th>Choix cooperative</th>
                    <th>Départ</th>
                    <th>Destination</th>
                    <th>Date de Départ</th>
                    <th>heure de Départ</th>
                    <th>Choix numero Place</th>
                    
                    <th>Options</th>
                    <th></th>
                </tr>
                </thead>
                <tbody>
                <tr>
                    <td><%=res.getString("nom_clients")%></td>
                    <td><%=res.getString("Cooperative")%></td>
                    <td><%=res.getString("point_depart")%></td>
                    <td><%=res.getString("point_arriver")%></td>
                    <td><%=res.getString("date_depart")%></td>
                    <td><%=res.getString("heure_depart")%></td>
                    <td><%=res.getString("Num_place")%></td>
                    <td>
                        <button type="button" class="btn btn-success">
                            <a href="Modif_suppr/Edit.jsp?id_res=<%=res.getString("id_res")%>" style="text-decoration: none; color: white" >
                                <i class="fa fa-edit"></i>
                            </a>
                        </button>
                </td>
                <td>
                     <a href="Modif_suppr/Edit.jsp?user_id=<%=res.getString("user_id") %>" 
                        class="btn btn-sm bg-primary me-4" 
                        style="text-decoration: none; color: white; font-weight: 600; font-size: 0.8em;">
                         <i class="fa fa-edit"></i>
                     </a>
                    <button type="button" class="btn btn-danger">
                        <a href="Modif_suppr/Delete.jsp?id_res=<%=res.getString("id_res")%>" 
                           onclick="return confirm('voulez-vous vraiment supprimez cette reservation?');"
                           style="text-decoration: none; color: white" >
                            <i class="fas fa-trash"></i>
                        </a>        
                    </button>
                </td>
                </tr>
                </tbody>
              </table>
            </div>
                            <%
                                }    
                    }
    }catch(SQLException e){
        e.printStackTrace();
}
                    %>
                    
<div class="container mt-3">
  <h2 class="text-white text-center">Voici la liste des reservations récents</h2>
  <div class="container mb-3" style="display: flex; justify-content: center">
                  <a class="form-control text-center " href="AdminAccueil.jsp?user_id=<%=request.getParameter("user_id")%>" style="text-decoration: none; color:black;">Retour au Menu principal</a>
              </div>
   <div class="table-responsive">
    <table class="table table-bordered">
      <thead class="table table-success">
          <tr>
        <th>Nom du client</th>
        <th>Choix cooperative</th>
        <th>Départ</th>
        <th>Destination</th>
        <th>Date de Départ</th>
        <th>heure de Départ</th>
        <th>Choix numero Place</th>
        <th>Identificateur du clients</th>
        
        <th>Options</th>
        <th></th>
      </tr>
    </thead>
 <%
//     PrintWriter mess = response.getWriter();
     try{
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
        
        String listes = "SELECT * FROM listes_reservation";
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(listes);
        
        while(rs.next()){ %>
        <tbody>
            <tr>
                
                <td><%=rs.getString("nom_clients")%></td>
                <td><%=rs.getString("Cooperative")%></td>
                <td><%=rs.getString("point_depart")%></td>
                <td><%=rs.getString("point_arriver")%></td>
                <td><%=rs.getString("date_depart")%></td>
                <td><%=rs.getString("heure_depart")%></td>
                <td><%=rs.getString("Num_place")%></td>
                <td><%=rs.getString("user_id")%></td>
                <td>
                        <button type="button" class="btn btn-success">
                            <a href="Modif_suppr/EditRes.jsp?id_res=<%=rs.getString("id_res")%>&user_id=<%=rs.getString("user_id")%>" style="text-decoration: none; color: white" >
                                <i class="fa fa-edit"></i>
                            </a>
                        </button>
                </td>
                <td>
                    <button type="button" class="btn btn-danger">
                        <a href="Modif_suppr/DeleteRes.jsp?id_res=<%=rs.getString("id_res")%>"
                           onclick="return confirm('voulez-vous vraiment supprimez ce client?');"
                               style="text-decoration: none; color: white" >
                            <i class="fas fa-trash"></i>
                        </a>        
                    </button>
                </td>
            </tr> 
            
        </tbody>
     <%}  
     }catch(SQLException e){
//        response.sendRedirect("List_cooperative.jsp");
     }
 %>
    
  </table>
   </div>
</div>
 
<%  
    }
%>
 
 
</body>
</html>
