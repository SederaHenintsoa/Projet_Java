<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.io.PrintWriter"%>

<%
    HttpSession sess = request.getSession();
    if(sess == null || sess.getAttribute("user_name") == null){
        response.sendRedirect("login.jsp?error=No users!");
        return; // Important pour arrêter l'exécution de la JSP après la redirection
    }
    String userId = (String) sess.getAttribute("user_id"); // Récupération de l'user_id depuis la session
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Liste des Réservations</title>
    <link rel="stylesheet" href="../bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="../fontawesome-free-6.5.1-web/css/all.min.css"/>
    <script src="../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
    <link rel="stylesheet" href="resultat.css"/> <%-- Assurez-vous que ce fichier CSS existe --%>
    <link rel="icon" href="../fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
    <style>
        /* Styles pour les boîtes de réservation */
        .box-conteneur {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 20px;
        }
        .box-child {
            width: 100%;
            max-width: 800px; /* Limiter la largeur pour une meilleure lisibilité */
        }
        .box-display {
            background-color: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .box-display h4 {
            margin-bottom: 20px;
            color: #28a745;
        }
        .box-display ul {
            list-style: none;
            padding: 0;
            margin-bottom: 20px;
        }
        .box-display ul li {
            margin-bottom: 8px;
        }
        .box-display ul li h6 {
            display: inline-block;
            margin-right: 5px;
            font-weight: bold;
            color: #343a40;
        }
        .box-display .text-white.bg-black {
            background-color: #343a40 !important;
            padding: 5px 10px;
            border-radius: 5px;
            font-weight: bold;
        }
        .alert-warning {
            border-left: 5px solid #ffc107;
        }
    </style>
</head>
<body class="bg-light">
    <%-- Barre de navigation --%>
    <nav class="navbar navbar-expand-sm navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="">COOP-RES</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mynavbar">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="mynavbar">
                <ul class="navbar-nav me-auto">
                    <%-- Liens vides, à personnaliser si besoin --%>
                    <li class="nav-item"> <a class="nav-link" href="#"></a> </li>
                    <li class="nav-item"> <a class="nav-link" href="#"></a> </li>
                </ul>
            </div>
            <div class="d-flex">
                <button type="button" class="btn btn-secondary btn-sm me-3">
                    <a href="Content_Menu.jsp?user_name=<%=sess.getAttribute("user_name")%>&user_id=<%=userId%>" style="text-decoration: none; color: wheat">
                        Menu Principal
                    </a>
                </button>
                <form action="../logout" method="post">
                    <button type="submit" class="btn btn-danger btn-sm">Déconnexion</button>
                </form>
            </div>
        </div>
    </nav>

    <div class="box-conteneur">
        <div class="box-child">
            <%
                Connection conn = null;
                java.sql.PreparedStatement pstmt = null;
                ResultSet res = null;
                try {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "system", "sedera27");

                    String ordre = "SELECT * FROM listes_reservation WHERE user_id = ? ORDER BY id_res DESC";
                    pstmt = conn.prepareStatement(ordre);
                    pstmt.setString(1, userId);
                    res = pstmt.executeQuery();

                    boolean hasReservations = false;
                    while (res.next()) {
                        hasReservations = true;
            %>
            <div class="box-display">
                <h4 class="text-center text-success">AFFICHAGE DE VOTRE RESERVATION</h4>
                <ul>
                    <li><h6>Nom du client:</h6> * <%= res.getString("nom_clients") %></li>
                    <li><h6>Coopérative choisie:</h6> * <%= res.getString("Cooperative") %></li>
                    <li><h6>Départ:</h6> * <%= res.getString("point_depart") %></li>
                    <li><h6>Destination:</h6> * <%= res.getString("point_arriver") %></li>
                    <li><h6>Date du départ:</h6> * <%= res.getString("date_depart") %></li>
                    <li><h6>Heure du départ:</h6> * <%= res.getString("heure_depart") %></li>
                    <li><h6>Place N°:</h6> =><span class="text-white bg-black" style="padding: 5px 5px; border-radius: 5px;"> <%= res.getString("Num_place") %></span></li>
                </ul>
                <div class="alert alert-warning">
                    <strong>Important!</strong><br>
                    <a href="#" class="alert-link">Vous devez payer le prix du voyage 24<br/> heures au plus tard avant votre départ.</a>
                </div>
                <div class="d-flex justify-content-center">
                    <%-- Bouton Modifier déclenchant le modal --%>
                    <button type="button" class="btn btn-primary btn-sm me-4 edit-reservation-btn"
                            data-bs-toggle="modal"
                            data-bs-target="#editReservationModal"
                            data-idres="<%= res.getString("id_res") %>"
                            data-nomclient="<%= res.getString("nom_clients") %>"
                            data-coop="<%= res.getString("Cooperative") %>"
                            data-depart="<%= res.getString("point_depart") %>"
                            data-arriver="<%= res.getString("point_arriver") %>"
                            data-datedepart="<%= res.getString("date_depart") %>"
                            data-heuredepart="<%= res.getString("heure_depart") %>"
                            data-numplace="<%= res.getString("Num_place") %>">
                        <i class="fa fa-edit"></i> Modifier
                    </button>
                    <%-- Bouton Annuler (supprimer) --%>
                    <a href="Controlleur/delete.jsp?id_res=<%= res.getString("id_res") %>"
                       onclick="return confirm('Voulez-vous vraiment annuler votre réservation ?');"
                       class="btn btn-danger btn-sm" style="text-decoration: none; color: white; font-weight: 600; font-size: 0.9em;">
                       <i class="fas fa-times"></i> ANNULER
                    </a>
                </div>
            </div>
            <%
                    }
                    if (!hasReservations) {
            %>
            <div class="alert alert-info text-center mt-4" role="alert">
                Vous n'avez aucune réservation enregistrée.
            </div>
            <%
                    }
                } catch (SQLException e) {
                    out.println("<div class='alert alert-danger'>Erreur de base de données : " + e.getMessage() + "</div>");
                    e.printStackTrace();
                } catch (ClassNotFoundException e) {
                    out.println("<div class='alert alert-danger'>Erreur : Pilote JDBC Oracle introuvable. " + e.getMessage() + "</div>");
                    e.printStackTrace();
                } finally {
                    // Fermeture sécurisée des ressources
                    try { if (res != null) res.close(); } catch (SQLException e) { e.printStackTrace(); }
                    try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
                    try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
                }
            %>
        </div>
    </div>

    <%-- Modal de modification des réservations (placé une seule fois en dehors de la boucle) --%>
    <div class="modal fade" id="editReservationModal" tabindex="-1" aria-labelledby="editReservationModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title" id="editReservationModalLabel"><i class="fa fa-edit"></i> Modifier votre Réservation</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form id="editReservationForm" action="Controlleur/update.jsp" method="post">
                        <input type="hidden" name="id_res_edit" id="editIdRes">
                        <input type="hidden" name="user_id_edit" id="editUserId" value="<%= userId %>"> <%-- L'ID utilisateur peut être passé en hidden --%>

                        <div class="mb-3">
                            <label for="editNomClient" class="form-label">Nom du client:</label>
                            <input type="text" class="form-control" id="editNomClient" name="nom_clients_edit" required>
                        </div>
                        <div class="mb-3">
                            <label for="editCoop" class="form-label">Coopérative choisie:</label>
                            <input type="text" class="form-control" id="editCoop" name="Cooperative_edit" required>
                        </div>
                        <div class="mb-3">
                            <label for="editDepart" class="form-label">Départ:</label>
                            <input type="text" class="form-control" id="editDepart" name="point_depart_edit" required>
                        </div>
                        <div class="mb-3">
                            <label for="editArriver" class="form-label">Destination:</label>
                            <input type="text" class="form-control" id="editArriver" name="point_arriver_edit" required>
                        </div>
                        <div class="mb-3">
                            <label for="editDateDepart" class="form-label">Date du départ:</label>
                            <input type="date" class="form-control" id="editDateDepart" name="date_depart_edit" required>
                        </div>
                        <div class="mb-3">
                            <label for="editHeureDepart" class="form-label">Heure du départ:</label>
                            <input type="time" class="form-control" id="editHeureDepart" name="heure_depart_edit" required>
                        </div>
                        <div class="mb-3">
                            <label for="editNumPlace" class="form-label">Place N°:</label>
                            <input type="text" class="form-control" id="editNumPlace" name="Num_place_edit" required>
                        </div>

                        <div class="d-grid gap-2">
                             <button type="submit" class="btn btn-success mt-3">Enregistrer les modifications</button>
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
                </div>
            </div>
        </div>
    </div>

    <%-- Script JavaScript pour gérer le pré-remplissage du modal --%>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            var editReservationModal = document.getElementById('editReservationModal');
            editReservationModal.addEventListener('show.bs.modal', function (event) {
                // Le bouton qui a déclenché le modal
                var button = event.relatedTarget;

                // Extraire les informations des attributs data-* du bouton
                var idres = button.getAttribute('data-idres');
                var nomClient = button.getAttribute('data-nomclient');
                var coop = button.getAttribute('data-coop');
                var depart = button.getAttribute('data-depart');
                var arriver = button.getAttribute('data-arriver');
                var dateDepart = button.getAttribute('data-datedepart');
                var heureDepart = button.getAttribute('data-heuredepart');
                var numPlace = button.getAttribute('data-numplace');

                // Récupérer les éléments du formulaire à l'intérieur du modal
                var modalIdResInput = editReservationModal.querySelector('#editIdRes');
                var modalNomClientInput = editReservationModal.querySelector('#editNomClient');
                var modalCoopInput = editReservationModal.querySelector('#editCoop');
                var modalDepartInput = editReservationModal.querySelector('#editDepart');
                var modalArriverInput = editReservationModal.querySelector('#editArriver');
                var modalDateDepartInput = editReservationModal.querySelector('#editDateDepart');
                var modalHeureDepartInput = editReservationModal.querySelector('#editHeureDepart');
                var modalNumPlaceInput = editReservationModal.querySelector('#editNumPlace');

                // Remplir les champs du formulaire du modal avec les données récupérées
                modalIdResInput.value = idres;
                modalNomClientInput.value = nomClient;
                modalCoopInput.value = coop;
                modalDepartInput.value = depart;
                modalArriverInput.value = arriver;
                modalDateDepartInput.value = dateDepart; // Input type="date"
                modalHeureDepartInput.value = heureDepart; // Input type="time"
                modalNumPlaceInput.value = numPlace;
            });
        });
    </script>
</body>
</html>