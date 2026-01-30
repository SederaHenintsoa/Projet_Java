<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Inscription_Page</title>
         <link rel="stylesheet" href="../bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="../fontawesome-free-6.5.1-web/css/all.min.css"/>
        <script src="../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="icon" href="../fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
    </head>
    <body>
        <div class="d-flex justify-content-center align-items-center vh-100">
            <div class="w-500 shadow p-5 rounded-4">
               <form method="POST" action="../Account_Admin">
               <div class="d-flex justify-content-center align-items-center flex-column">
<!--                    <h3 class="mb-3 align-items-center">Bienvenue dans <br>l'application Coop-Res</h3>-->
                     <i class="fa fa-user-circle fs-1 mb-2"></i>
                    <h5 class="display-2 fs-1 text-center mb-2">Creation compte</h5>
                </div>
                   <div class="mb-3">
                     <label for="Nom" class="form-label">Nom de l'Admin</label>
                     <input type="text" class="form-control"  placeholder="Entrez Votre Nom" name="nom_admin" required>
                   </div>
                   <div class="mb-3">
                       <label for="pwd" class="form-label">Votre mot de passe</label>
                     <input type="password" class="form-control" placeholder="Entrez Mot de passe" name="pass_admin" required>
                   </div>
                    <input type="submit"  value="Se connecter" class="btn btn-success  w-100">
             
                   <p class="mt-3">Bon contrôle à vous!</p>
                   <!--<button type="submit" class="btn btn-secondary border w-100 ">-->
                   <a href="../Accueil.jsp">Menu principal</a>
                   <!--</button>-->
               </form>
            </div>
        </div>
    </body>
</html>
