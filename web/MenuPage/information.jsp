<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.io.PrintWriter"%>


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
                 //            Class.forName("com.mysql.jdbc.Driver");
                Class.forName("oracle.jdbc.driver.OracleDriver");
//              Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/reservation","root","");
                Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
                Statement stmt =conn.createStatement();
                String ordre ="SELECT * FROM listes_cooperative NATURAL JOIN Cooperative WHERE Cooperative LIKE '%"+request.getParameter("recherche")+"%'";
                ResultSet res=stmt.executeQuery(ordre);
                while(res.next()){
                %>
                    <div class="container mt-3">
                    <h2 class="text-white text-center">Resulat du recherche</h2>
                     <div class="container " style="display: flex; justify-content: flex-end">
                  <a class="btn btn-warning" href="information.jsp?user_id=<%=request.getParameter("user_id")%>" style="text-decoration: none; color:black;">Close</a>
              </div>
                     <div class="table-responsive">
                      <table class="table table-bordered ">
                        <thead class="table table-success table">
                        <tr >
                          <th>Nom du coopérative</th>
                          <th>Point de départ</th>
                          <th>Destination</th>
                          <th>Adresse Email</th>
                          
                        </tr>
                      </thead>
                           <tbody>
            <tr>
                <td><%=res.getString("Cooperative")%></td>
                <td><%=res.getString("point_ville")%></td>
                <td><%=res.getString("Destination")%></td>
                <td><%=res.getString("email")%></td>
            </tr> 
            
        </tbody>
                      </table>
                              <%
                                }    
                    }
    }catch(SQLException e){
        e.printStackTrace();
}
                    %>
               
<div class="container ">
  <h2 class="text-white text-center">Voici la liste des reservations récents</h2>
   <div class="container " style="display: flex; justify-content: center">
                  <a class="form-control text-center " href="Content_Menu.jsp?user_id=<%=request.getParameter("user_id")%>" style="text-decoration: none; color:black;">Retour au Menu principal</a>
              </div>
   <div class="table-responsive mt-3">
    <table class="table table-bordered ">
      <thead class="table table-success table">
      <tr >
        <th>Nom du coopérative</th>
        <th>Point de départ</th>
        <th>Adresse Email</th>
        <th></th>
      </tr>
    </thead>
 <%
//     PrintWriter mess = response.getWriter();
     try{
       //            Class.forName("com.mysql.jdbc.Driver");
        Class.forName("oracle.jdbc.driver.OracleDriver");
//            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/reservation","root","");
        Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
        String listes = "SELECT * FROM listes_cooperative NATURAL JOIN cooperative ";
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(listes);
        
        while(rs.next()){ %>
        <tbody>
            <tr>
                <td><%=rs.getString("Cooperative")%></td>
                <td><%=rs.getString("point_ville")%></td>
                <td><%=rs.getString("Destination")%></td>
                <td><%=rs.getString("email")%></td>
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