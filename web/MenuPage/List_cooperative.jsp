<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.io.PrintWriter"%>
<%@page import="java.sql.PreparedStatement"%>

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
    <body class="bg-secondary">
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
        <input class="form-control-sm me-1" type="text" name="objet" placeholder="Rechercher Cooperative">
        <!--<input type="submit" class="btn btn-primary btn-sm me-4" value="send">-->
          <!--<input type="submit" class="btn btn-primary btn-sm me-4" value="send" data-bs-toggle="modal" data-bs-target="#myModal">Envoyer-->   
          <button type="button" class="btn btn-primary btn-sm me-2"  data-bs-toggle="modal"  data-bs-target="#myModal">
              <input type="submit" class="btn btn-default btn-sm" value="Rechercher">
          </button>
              <!--<input type="submit" class="btn btn-primary btn-sm me-4"   value="send">-->
      </form>
                <button type="button" class="btn btn-success btn-sm me-2"><i class="fa fa-user"> </i> 
                    <a href="ProfilUser.jsp?user_id=<%=request.getParameter("user_id")%>" style="text-decoration: none; color: white;"><span><c:out value="${sessionScope.user_name}"></c:out></span></a>
                </button>
            <form action="../logout" method="post">
                <button type="submit" class="btn btn-danger btn-sm me-3" ><i class="fas fa-sign-out-alt"></i></button>
            </form>
    </div>
  </div>
</nav>
      <!-- Button to Open the Modal -->

<!-- The Modal -->
<div class="modal" id="myModal">
  <div class="modal-dialog">
    <div class="modal-content">

      <!-- Modal Header -->
      <div class="modal-header">
        <h4 class="modal-title">Modal Heading</h4>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <!-- Modal body -->
      <div class="modal-body">
        <%  
            try{
            if(request.getParameter("objet") != null){
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
                Statement stmt =conn.createStatement();
                String ordre ="SELECT * FROM listes_cooperative WHERE Cooperative LIKE '%"+request.getParameter("objet")+"%'";
                ResultSet res=stmt.executeQuery(ordre);
                while(res.next()){
                %>
                
            <div class="container mt-3">
              <h2>Liste des Coopérative Dipsonibles</h2>
              
              <table class="table table-primary">
                <thead>
                  <tr>
                    <th>ID Cooperative</th>
                    <th>Coopératives</th>                
                  </tr>
                </thead>
                <tbody>
                  <tr>
                      <td><%=res.getString("listes_id")%></td>
                    <td><a href="Reservation.jsp?coop_id=<%=res.getString("Listes_id")%>"><%=res.getString("Cooperative")%></a></td>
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
        
      </div>

      <!-- Modal footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Close</button>
      </div>

    </div>
  </div>
</div> 
         
<div class="container mt-3">

    
</div>
<div class="container mt-3">
  <h2 class="text-white">LISTES DES COOPERATIVES DISPONIBLE AVEC DESTINATIONS</h2>
  <p class="text-light">Ici vous pouvez voir les listes des coopératives et effectuez votre réservation</p>            
<!--  <div class="d-flex justify-content-center fs-3" >
      <a style="text-decoration: none;  padding:2px 5px; border-radius: 10px; background-color: #555; 
         " class="text-light" href="Accueil.jsp">Menu Principal</a>
  </div>-->
  <table class="table table-hover">
      <thead class="table table-success">
      <tr>
        <th>Numero Listes</th>
        <th>Nom Cooperative</th>
        <th>Email</th>
        
        <th>Options</th>
      </tr>
    </thead>
 <%
//     PrintWriter mess = response.getWriter();
     try{
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
        String listes = "SELECT * FROM listes_cooperative";
//        String clients = "SELECT * FROM clients WHERE user_id = ?";
        Statement stmt = conn.createStatement();
//        Statement stmt2 = conn.createStatement();
        ResultSet rs = stmt.executeQuery(listes);
//        ResultSet rs2 = stmt2.executeQuery(clients);
        
        while(rs.next()){ %>
        <tbody>
            <tr>
                <td><%=rs.getString("Listes_id")%></td>
                <td><%=rs.getString("Cooperative")%></td>
                <td><%=rs.getString("email")%></td>
                <td>
                    <form action="Reservation" method="post">
                        <button type="button" class="btn btn-success">
                            <a href="Reservation.jsp?Cooperative=<%=rs.getString("Cooperative")%>&user_name=<%=request.getParameter("user_name")%>&user_id=<%=request.getParameter("user_id")%>"    
                                                                        style="text-decoration: none; color: white" >Reserver</a></button>
                    </form>   
                </td>
<!--                <td>
                    <a class="btn btn-danger" href = "suppresions?id=">ANNULER</a>
                </td>-->
            </tr> 
            
        </tbody>
     <%}  
     }catch(SQLException e){
//        response.sendRedirect("List_cooperative.jsp");
     }
 %>
    
  </table>
</div>
 
<%  
    }
%>
 
 
</body>
</html>
