<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Réservation_Voyage</title>
        <link rel="stylesheet" href="./bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
        <link rel="stylesheet" href="./fontawesome-free-6.5.1-web/css/all.min.css"/>
        <script src="./bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="icon" href="./fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
        <link rel="stylesheet" href="styleAccueil.css">
    </head>
    <body>
        <header class="navigation">
        <nav class="navbar navbar-expand-lg" id="navbar">
         <div class="container">
             <a class="navbar-brand" href="Accueil.jsp" id="logo"><span>CooP</span>-Res</a>
           <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mynavbar">
               <span><i class="fa-solid fa-bars"></i></span>
           </button>
           <div class="collapse navbar-collapse" id="mynavbar">
             <ul class="navbar-nav me-auto" id="nav-list">
               <li class="nav-item">
                 <a class="nav-link active" href="Accueil.jsp">Accueil</a>
               </li>
                <li class="nav-item">
                 <a class="nav-link" href="#Gallery">Offres</a>
               </li>
               <li class="nav-item">
                 <a class="nav-link" href="#services">Services</a>
               </li>
               <li class="nav-item">
                 <a class="nav-link" href="MenuPage/login.jsp">Coopératives</a>
               </li>
               <li class="nav-item">
                 <a class="nav-link" href="info.jsp">Infos</a>
               </li>
               <li class="nav-item">
                 <a class="nav-link" href="Apropos.jsp">A propos</a>
               </li >
               <!--<li class="nav-item">-->
                   <a  href="MenuPage/login.jsp"  class="login nav-link"><i class="fa fa-user-circle me-4" ></i></a>  
               <!--</li>-->
             </ul>

           </div>
         </div>
       </nav>
    
      </header>
        <!-- Navigation fin -->
        
        <!--Home Section-->
        <div class="home">
            <div class="content">
                <h5> Bienvenu Dans CooP-Res</h5>
                <h2>Visiter <span class="changecontent"></span></h2>
                <p>Lorem ipsum dolor sit, amet consectetur adipisicing elit. Distinctio, inventore.
                Lorem ipsum dolor sit.</p>
                <a href="#Gallery">Reserver maintenant</a>
            </div>
        </div>
        <!--Home Section-->
        
        <!--section de gallery-->
        <section class="Gallery" id="Gallery">
            <div class="container">
                <div class="main-text">
                    <h2><span>Espace </span> Reservations</h2>
                </div>
                
                <div class="row">
                    <div class="col-md-6 py-3 py-md-0">
                        <div class="card">
                            <img src="./images/3f676e70be604bd8dad22921df39e0e4.jpg" alt="">        
                        </div>
                    </div>
                    <div class="col-md-6 py-3 py-md-0">
                        <form action="#">
                            <input type="text" class="form-control" placeholder="Entrez Destination" />
                            <input type="text" class="form-control" placeholder="Passager (nombres)" />
                            <input type="date" class="form-control" placeholder="Arrivé" />
                            <input type="date" class="form-control" placeholder="Départ" />
                            <textarea class="form-control" rows="5" name="text" placeholder="Entrez votre Email & Détails"></textarea>
                            <!--<input type="submit" value="Envoyer maintenant" class="submit">-->
                            <div class="submit">
                            <!--<input type="submit" id="lien" value="Envoyer">-->
                                <a href="MenuPage/login.jsp" id="lien" style="text-decoration: none;">Envoyer maintenant</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </section>
        
        <!--section de gallery-->
        
        <!--Section package start-->
        <section class="packages" id="Gallery">
            <div class="container">
                
                <div class="main-txt">
                    <h2><span>Paques</span> de Voyages</h2>
                </div>
                
                <div class="row" style="margin-top: 20px;">
                        
                    <div class="col-md-4 py-3 py-md-0">
                            
                        <div class="card">
                            <!--<img src="./images/MagazinePic-01-2.3.001-bigpicture_01_7.jpg-1.jpg" alt="">-->
                            <img src="./images/Mantasoa.jpg" alt="">
                            <div class="card-body"> 
                                <h3>MANTASOA</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                <div class="star">
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star "></i>
                                    <i class="fa-solid fa-star "></i>
                                </div>
                                <h6>Prix: <strong>50.000 Ar</strong></h6>
                                <!--<a href="#Gallery">Voyager</a>-->
                                 <button type="button" class="btn btn-warning btn-sm text-white" data-bs-toggle="modal" data-bs-target="#myModal">
                              Voyager
                            </button>

                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-4 py-3 py-md-0">
                            
                        <div class="card">
                            <!--<img src="./images/7dafa8f76220b9eadb88e9ccae93ea43.jpg" alt="">-->
                            <img src="./images/SaintMarie2.jpg" alt="">
                            <div class="card-body"> 
                                <h3>SAINT MARIE</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                <div class="star">
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star "></i>
                                    <i class="fa-solid fa-star "></i>
                                </div>
                                <h6>Prix: <strong>200.000 Ar</strong></h6>
                                <!--<a href="#Gallery">Voyager</a>-->
                                 <button type="button" class="btn btn-warning btn-sm text-white" data-bs-toggle="modal" data-bs-target="#myModal">
                              Voyager
                            </button>

                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-4 py-3 py-md-0">
                            
                        <div class="card">
                            <!--<img src="./images/ed8026368789790422b1dafeb28960bd.jpg" alt="">-->
                            <img src="./images/madagascar_nosy_be.jpg" alt="">
                            <div class="card-body"> 
                                <h3>NOSY BE</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                <div class="star">
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star "></i>
                                    <i class="fa-solid fa-star "></i>
                                </div>
                                <h6>Prix: <strong>100.000 Ar</strong></h6>
                                <!--<a href="#Gallery">Voyager</a>-->
                                 <button type="button" class="btn btn-warning  btn-sm text-white" data-bs-toggle="modal" data-bs-target="#myModal">
                              Voyager
                            </button>

                            </div>
                        </div>
                    </div>
                    
                    
                </div>
                 <div class="row" style="margin-top: 20px;">
                        
                    <div class="col-md-4 py-3 py-md-0">
                            
                        <div class="card">
                            <img src="./images/PAIN DE SUCRE - Diego 2.jpg" alt="">
                            <div class="card-body"> 
                                <h3>DIEGO SUAREZ</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                <div class="star">
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star "></i>
                                    <i class="fa-solid fa-star "></i>
                                </div>
                                <h6>Prix: <strong>100.000 Ar</strong></h6>
                                <!--<a href="#Gallery">Voyager</a>-->
                                <button type="button" class="btn btn-warning btn-sm text-white" data-bs-toggle="modal" data-bs-target="#myModal">
                              Voyager
                            </button>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-4 py-3 py-md-0">
                            
                        <div class="card">
                            <!--<img src="./images/7dafa8f76220b9eadb88e9ccae93ea43.jpg" alt="">-->
                            <img src="./images/Morondava2.jpeg" alt="">
                            <div class="card-body"> 
                                <h3>MORONDAVA</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                <div class="star">
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star "></i>
                                    <i class="fa-solid fa-star "></i>
                                </div>
                                <h6>Prix: <strong>80.000 Ar</strong></h6>
                                <!--<a href="#Gallery">Voyager</a>-->
                                <button type="button" class="btn btn-warning btn-sm text-white" data-bs-toggle="modal" data-bs-target="#myModal">
                              Voyager
                            </button>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-4 py-3 py-md-0">
                            
                        <div class="card">
                            <!--<img src="./images/ed8026368789790422b1dafeb28960bd.jpg" alt="">-->
                            <img src="./images/IsaloNationalPark-FenetreIsalo_7144.jpeg" alt="">
                            <div class="card-body"> 
                                <h3>ISALO</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                <div class="star">
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star checked"></i>
                                    <i class="fa-solid fa-star "></i>
                                    <i class="fa-solid fa-star "></i>
                                </div>
                                <h6>Prix: <strong>80.000 Ar</strong></h6>
<!--                                <a href="#Gallery">Voyager</a>-->
                                
                                <!--Modal content-->

                            <button type="button" class="btn btn-warning btn-sm text-light" data-bs-toggle="modal" data-bs-target="#myModal">
                              Voyager
                            </button>

                            <!-- The Modal -->
                            <div class="modal" id="myModal">
                              <div class="modal-dialog" style="color: #777">
                                <div class="modal-content bg-secondary" >

                                  <!-- Modal Header -->
                                  <div class="modal-header bg-info">
                                      <h4 class="modal-title  "><i class="far fa-bell" style="font-size:30px;color:red"></i> Notification</h4>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                  </div>

                                  <!-- Modal body -->
                                  <div class="modal-body text-light" >
                                   Pour effectuer la reservation, vous devrez créer un compte ou se connecter 
                                   Afin de bénéficier toute la fonctionnalité de l'application!!!
                                   Merci pour votre comprehension!!!
                                  </div>

                                  <!-- Modal footer -->
                                  <div class="modal-footer">
                                    <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Fermer</button>
                                  </div>

                                </div>
                              </div>
                            </div>
                                <!--Modal content-->
                                
                            </div>
                        </div>
                    </div>
                    
                    
                </div>
            </div>
        </section>    
        
        <!--Service container-->
        
        <section class="services" id="services">
            <div class="container">
                
                <div class="main-txt">
                    <h2><span>Ser</span>vices</h2>    
                </div>
                
                <div class="row" style="margin-top: 30px;">
                    
                    <div class="col-md-4 py-3 py-md-0">
                        <div class="card">
                            <i class="fas fa-hotel"></i>
                            <div class="card-body">
                                <h3>Hotel d'Hôtes</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 py-3 py-md-0">
                        <div class="card">
                            <i class="fas fa-utensils"></i>
                            <div class="card-body">
                                <h3>Reasto & Bar</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                
                            </div>
                        </div>
                    </div>
                        
                     <div class="col-md-4 py-3 py-md-0">
                        <div class="card">
                            <i class="fas fa-bullhorn"></i>
                            <div class="card-body">
                                <h3>Navigation rapides</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                
                            </div>
                        </div>
                    </div>

 
                <div class="row" style="margin-top: 30px;">
                    
                    <div class="col-md-4 py-3 py-md-0">
                        <div class="card">
                            <i class="fas fa-globe-asia"></i>
                            <div class="card-body">
                                <h3>Parcourir les régions</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 py-3 py-md-0">
                        <div class="card">
                            <i class="fa fa-search"></i>
                            <div class="card-body">
                                <h3>Recherches de lieu</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                
                            </div>
                        </div>
                    </div>
                        
                     <div class="col-md-4 py-3 py-md-0">
                        <div class="card">
                            <i class="fas fa-hiking"></i>
                            <div class="card-body">
                                <h3>Voyager</h3>
                                <p>Lorem ipsum, dolor sit amet consectetur adipisicing elit. Animi, ipsam?</p>
                                
                            </div>
                        </div>
                    </div>                    
                </div>
        </section>
        <!--Service container-->
        
        
        <!--footer-->
        <footer id="footer">
            <h1><span>Voy</span>ager</h1>
            <P>Liens Media sociaux</P>
            <div class="social-links">
                <i class="fa-brands fa-twitter"></i>
                <i class="fa-brands fa-facebook"></i>
                <i class="fa-brands fa-youtube"></i>
                <i class="fa-brands fa-pinterest-p"></i>
            </div>
            
            <div class="credit">
                <p>Designed BY <a href="#">Recherche Design for travel</a></p>
            </div>
            
            <div class="copyrigth">
                <p>&copy;Copyright Design for Travel. All Right Reserved</p>
            </div>
        </footer>
        <!--footer-->
        <!--end-->

     </body>
</html>
