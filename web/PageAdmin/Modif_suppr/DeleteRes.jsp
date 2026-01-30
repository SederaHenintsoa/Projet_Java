 
       <%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.*" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        
        <% 
            String idRes = request.getParameter("id_res");
            if(idRes != null && !idRes.isEmpty()){
                int ident = Integer.parseInt(idRes);
                
                Connection conn =null;
                PreparedStatement dstmt = null;
                
                try{
                    Class.forName("oracle.jdbc.driver.OracleDriver");
          
                   conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
                    String suppression = "DELETE FROM listes_reservation WHERE id_res =?";
                    dstmt = conn.prepareStatement(suppression);
                    dstmt.setInt(1, ident);
                    
                    int rowsDelete = dstmt.executeUpdate();
                    
                    if(rowsDelete > 0){
                        response.sendRedirect("../ReservationRecent.jsp");
                    }else{
                        out.println("<p style='color:red;'> Aucune suppression effectuer!</p>");
                    }
                } catch(Exception e){
                    e.printStackTrace();
                    out.println("<p style='color: red;'>Erreur: "+ e.getMessage()+"</p>");
                } finally{
                    if(dstmt != null)dstmt.close();
                    if(conn != null) conn.close();
                }
            }else{
                out.println("non valide");
            }
        %>
    </body>
</html>
