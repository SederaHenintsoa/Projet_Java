<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
        <title>Inscription_Page</title>
         <link rel="stylesheet" href="../bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="../fontawesome-free-6.5.1-web/css/all.min.css"/>
        <script src="../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="icon" href="./fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
    </head>
    <body>
        <div class="d-flex justify-content-center  align-items-center vh-100">
            <div class="w-400 shadow p-5 rounded ">
            <form  method="post" action="../LoginServlet">
                <div class="d-flex justify-content-center align-items-center flex-column">
<!--                    <h3 class="mb-3 align-items-center">Bienvenue dans <br>l'application Coop-Res</h3>-->
                     <i class="fa fa-user-circle fs-1 mb-2"></i>
                    <h5 class="display-2 fs-1 text-center mb-2">BIENVENUE</h5>
                </div>
                    <%
                        String Erreur = (String)request.getSession().getAttribute("Nom incorrecte");
                        if(Erreur != null && Erreur.equals("Nom incorrecte")){
                    %>
                        <div class="alert alert-danger" role="alert" id="alert">
                                
                                <p style="display: flex; justify-content: center">  
                                    <span><c:out value="${sessionScope.Erreur}"></c:out>
                                    <a href="login.jsp" style="text-decoration: none; font-size: 0.05em; margin-left: 20px; margin-bottom: 4px">
                                        <i class="fa-solid fa-xmark text-danger fs-5 ">
                                        </i>
                                    </a>
                                    </span>
                                </p>
                                  </div>
                        <%
                            session.removeAttribute("Nom incorrecte");
                            }
                        %>

                        <script>
                            setTimeout(() => {
                                document.getElementById('alert').style.display = 'none';
                            }, 3000);
                        </script>
                   <div class="mb-3">
                     <label for="Nom" class="form-label">Nom de l'utilisateur</label>
                     <input type="text" class="form-control"  placeholder="Entrez Votre Nom" name="user_name" required>
                   </div>
                   <div class="mb-3">
                     <label for="pwd" class="form-label">Mot de passe:</label>
                     <input type="password" class="form-control" placeholder="Entrez Mot de passe" name="user_pass" required>
                   </div>
                    <input type="submit"  value="Se connecter" class="btn btn-success  w-100">
                   <div class="mt-3">
                       <a href="../signup.jsp" style="text-decoration: none">Créer un Compte?</a>
                       <a href="../PageAdmin/Admin.jsp" style="text-decoration:none; margin-top:30px;">   Admnistrateur?</a>
                   </div>
                   <p class="mt-3">Connecter sur l'application pour effectuer votre Réservation!</p>
                   <!--<button type="submit" class="btn btn-secondary border w-100 ">-->
                   <a href="../Accueil.jsp">Menu principal</a>
                   <!--</button>-->
                 </form>
            </div>
        </div>       
    </body>
</html>
