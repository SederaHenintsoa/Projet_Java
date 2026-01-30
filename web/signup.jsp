<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Inscription_Page</title>
         <link rel="stylesheet" href="./bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="./fontawesome-free-6.5.1-web/css/all.min.css"/>
        <script src="./bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="icon" href="./fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
    </head>
    <body>
        <div class="d-flex justify-content-center align-items-center vh-100">
            <div class="w-500 shadow p-5 rounded-4">
               <form method="POST" action="Registration">
                <div class="d-flex justify-content-center align-items-center flex-column">
<!--                    <h3 class="mb-3 align-items-center">Bienvenue dans <br>l'application Coop-Res</h3>-->
                     <i class="fa fa-user fs-1"></i>
                    <h5 class="display-2 fs-1 text-center mb-2" style="font-weight: 400;">S'Inscrire Maintenant!</h5>
                </div>
              
                   <div class="mb-3">
                     <label for="Nom" class="form-label">Noms et Prénoms</label>
                     <input type="text" class="form-control"  name="name" required>
                    </div>
                    <div class="mb-3">
                     <label for="Nom" class="form-label">Nom de l'utilisateur</label>
                     <input type="text" class="form-control"  placeholder="Entrez Votre Nom" name="user_name" required>
                    </div>
                    <div class="mb-2">
                     <label for="pwd" class="form-label">Mot de passe:</label>
                     <input type="password" class="form-control" placeholder="Entrez Mot de passe" name="user_pass" required>
                    </div>
                   
                    <div class="mb-3">
                     <label for="numero" class="form-label">Téléphone:</label>
                     <input type="text" class="form-control" placeholder="Entrez votre numero" name="user_mobile" required>
                    </div>
                     <div class="mb-1">
                        <label for="numero">Genre:</label><br>
                     <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="check1" name="option" value="Homme">
                        <label class="form-check-label">Homme</label>
                      </div>
                        <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="check1" name="option"  value="Femme">
                        <label class="form-check-label">Femme </label>
                      </div>
                    </div>
                   <input type="submit" value="S'inscrire" class="btn btn-success  w-100">
                  
                    <div class="mt-3">
                       <a href="MenuPage/login.jsp"  style="text-decoration:none;">Se connecter?</a>
                       <a href="Accueil.jsp">Menu principal</a>
                    </div>
                 </form>
            </div>
        </div>
    </body>
</html>
