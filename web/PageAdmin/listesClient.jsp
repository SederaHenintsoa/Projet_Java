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
         <form class="d-flex" >
        <input class="form-control-xl rounded  me-1" type="text" name="recherche" placeholder="Recherche...">
        <input type="submit" class="btn btn-primary btn btn-sm  me-4" value="send">
      </form>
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
            <div class="display-box">
                <div class="box-content">
                  <%  
            try{
            if(request.getParameter("recherche") != null){
                Class.forName("oracle.jdbc.driver.OracleDriver");
          
                Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
        
                Statement stmt =conn.createStatement();
                String ordre ="SELECT * FROM clients WHERE user_name LIKE '%"+request.getParameter("recherche")+"%'";
                ResultSet res=stmt.executeQuery(ordre);
                while(res.next()){
                %>
                
            <div class="container mt-3">
              <h2>Resultat du recherche</h2>
              <div class="container " style="display: flex; justify-content: flex-end">
                  <a class="btn btn-warning" href="listesClient.jsp" style="text-decoration: none; color:black;">Close</a>
              </div>
              <table class="table table-primary mt-2">
                <thead>
                <tr>
                    <th>N°</th>
                    <th>Nom du client</th>
                    <th>Nom de l'utilisateur</th>
                    <th>Genre</th>
                    <th>Téléphone</th>
                    <th>Options</th>
                </tr>
                </thead>
                <tbody>
                <tr>
                    <td><%=res.getString("user_id")%></td>
                    <td><%=res.getString("name")%></td>
                    <td><%=res.getString("user_name")%></td>
                    <td><%=res.getString("categorie")%></td>
                    <td><%=res.getString("user_mobile")%></td>
<!--                        <button type="button" class="btn btn-success">
                            <a href="Modif_suppr/Edit.jsp?user_id=<%=res.getString("user_id")%>" style="text-decoration: none;" >
                                <i class="fa fa-edit"></i>
                            </a>
                        </button>-->
                    
                    <td>
                        <button type="button" class="btn btn-danger">
                            <a href="Modif_suppr/Delete.jsp?user_id=<%=res.getString("user_id")%>" 
                               style="text-decoration: none;"
                               onclick="return confirm('voulez-vous vraiment supprimez ce client?');">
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
                    else if(request.getParameter("recherche") == null) {
                           %>
                           
                           <%
                    }
    }catch(SQLException e){
        e.printStackTrace();
}
                    %>
                    
<div class="container mt-3">
  <h2 class="text-white text-center">Voici la liste des clients Inscritent</h2>
   <div class="table-responsive">
    <table class="table table-bordered">
      <thead class="table table-success">
        <tr>
                    
                    <th>Nom du client</th>
                    <th>Nom de l'utilisateur</th>
                    <th>Genre</th>
                    <th>Téléphone</th>
                    <th>Options</th>
                    
                </tr>
    </thead>
 <%
//     PrintWriter mess = response.getWriter();
     try{
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
        
        String listes = "SELECT * FROM clients";
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(listes);
        
        while(rs.next()){ %>
        <tbody>
            <tr>
                    
                    <td><%=rs.getString("name")%></td>
                    <td><%=rs.getString("user_name")%></td>
                    <td><%=rs.getString("categorie")%></td>
                    <td><%=rs.getString("user_mobile")%></td>
                    <td class="d-flex justify-content-center">
                        <!-- comment <a href="Modif_suppr/Edit.jsp?user_id=<%= rs.getString("user_id")%>&user_name=<%=rs.getString("user_name")%>" 
                        class="btn btn-sm bg-primary me-4" 
                        style="text-decoration: none; color: white; font-weight: 600; font-size: 0.8em;">
                         <i class="fa fa-edit"></i>
                     </a>
                          -->
                     <button type="button" class="btn btn-default btn-lg" style="margin-left: 15px;">
                        <a href="Modif_suppr/DeleteClient.jsp?user_id=<%=rs.getString("user_id")%>" 
                           style="text-decoration: none" onclick="return confirm('Voulez-vous ajouter ce Coopérative ?');">
                           <i class="fas fa-trash text-danger" style="text-decoration: none"></i>
                        </a>        
                    </button>
                    </td>
                        </tr>
                </tbody>
                <%}  
                }catch(Exception e){
                    e.printStackTrace();
                }
            %>

            </table>
        </div>
    </div>
  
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
