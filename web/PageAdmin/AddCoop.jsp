<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.io.PrintWriter"%>

<%
    // Vérification de la session admin
    HttpSession sess = request.getSession();
    if (sess == null || sess.getAttribute("nom_admin") == null) {
        response.sendRedirect("../Admin.jsp?error=No users!");
        return; // Important pour arrêter l'exécution de la JSP après la redirection
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Gestion des Coopératives</title>
    <link rel="stylesheet" href="../bootstrap-5.3.2-dist/css/bootstrap.min.css"/>
    <link rel="stylesheet" href="../fontawesome-free-6.5.1-web/css/all.min.css"/>
    <link rel="icon" href="../fontawesome-free-6.5.1-web/svgs/brands/500px.svg">
</head>
<body class="bg-secondary">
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
                <div class="d-flex">
                    <button type="button" class="btn btn-secondary btn-sm me-3">
                        <a style="text-decoration: none; color: wheat" href="AdminAccueil.jsp?user_id=<%=request.getParameter("user_id") != null ? request.getParameter("user_id") : ""%>">Menu Principal</a>
                    </button>
                    <form action="../logout" method="post">
                        <button type="submit" class="btn btn-danger btn-sm"><i class="fas fa-sign-out-alt"></i> Déconnexion</button>
                    </form>
                </div>
            </div>
        </div>
    </nav>

    <div class="container mt-3">
        <h2 class="text-center">Espace Ajout des nouvelles Coopératives</h2>
        <p class="text-center">Veuillez remplir le formulaire pour ajouter des nouvelles Coopératives</p>
        <form action="../RegistreCoop" method="post" class="mb-2">
            <div class="row g-5 align-items-end">
                <div class="col-md-5">
                    <label for="coopName" class="form-label">Nom du Coopérative</label>
                    <input type="text" id="coopName" placeholder="ex: Soatrans" name="Cooperative" class="form-control" required>
                </div>
                <div class="col-md-5">
                    <label for="coopEmail" class="form-label">Email</label>
                    <input type="email" id="coopEmail" placeholder="ex: Coop@gmail.com" name="email" class="form-control" required>
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-success w-100"
                            onclick="return confirm('Voulez-vous ajouter ce Coopérative ?');">
                        <i class="fa fa-plus"></i> Ajouter
                    </button>
                </div>
            </div>
        </form>
    </div>

    <hr class="border-light mx-auto my-4" style="width: 80%;">

    <div class="container mt-3">
        <h2 class="text-center">Affichage des Coopératives</h2>
        <div class="table-responsive">
            <table class="table table-light table-hover mt-3">
                <thead class="table table-secondary">
                    <tr>
                        <th>ID Coopérative</th>
                        <th>Nom Coopérative</th>
                        <th>Email</th>
                        <th class="text-center">Options</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection conn = null;
                        Statement stmt = null;
                        ResultSet rs = null;
                        try {
                            // Chargement du pilote JDBC Oracle
                            Class.forName("oracle.jdbc.driver.OracleDriver");

                            // Connexion à la base de données
                            conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "system", "sedera27");

                            // Préparation et exécution de la requête SQL
                            String listes = "SELECT * FROM listes_cooperative ORDER BY listes_id DESC";
                            stmt = conn.createStatement();
                            rs = stmt.executeQuery(listes);

                            // Affichage des données dans le tableau
                            while (rs.next()) {
                    %>
                    <tr>
                        <td><%=rs.getString("listes_id")%></td>
                        <td><%=rs.getString("Cooperative")%></td>
                        <td><%=rs.getString("email")%></td>
                        <td class="text-center">
                            <%-- Bouton "Modifier" qui déclenche le modal --%>
                            <button type="button" class="btn btn-primary btn-sm me-2"
                                    data-bs-toggle="modal"
                                    data-bs-target="#editCoopModal"
                                    data-id="<%=rs.getString("listes_id")%>"
                                    data-name="<%=rs.getString("Cooperative")%>"
                                    data-email="<%=rs.getString("email")%>">
                                <i class="fa fa-edit"></i> Modifier
                            </button>

                            <%-- Bouton "Supprimer" --%>
                            <a class="btn btn-danger btn-sm"
                               href="Modif_suppr/DeleteCoop.jsp?listes_id=<%=rs.getString("listes_id")%>"
                               onclick="return confirm('Voulez-vous vraiment supprimer cette Coopérative ?');"
                               style="text-decoration: none; color:white">
                                <i class="fas fa-trash"></i> Supprimer
                            </a>
                        </td>
                    </tr>
                    <%
                            }
                        } catch (SQLException e) {
                            out.println("<div class='alert alert-danger'>Erreur de base de données : " + e.getMessage() + "</div>");
                            e.printStackTrace(); // Pour le débogage dans les logs du serveur
                        } catch (ClassNotFoundException e) {
                            out.println("<div class='alert alert-danger'>Erreur : Pilote JDBC Oracle introuvable. " + e.getMessage() + "</div>");
                            e.printStackTrace();
                        } finally {
                            // Fermeture des ressources
                            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
                            try { if (stmt != null) stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
                            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>

    <%-- Modal de modification (placé ici, en dehors de toute boucle) --%>
    <div class="modal fade" id="editCoopModal" tabindex="-1" aria-labelledby="editCoopModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title" id="editCoopModalLabel"><i class="fa fa-edit"></i> Modifier la Coopérative</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form id="editCoopForm" action="Modif_suppr/UpdateCoop.jsp" method="post">
                        <input type="hidden" name="listes_id_edit" id="editCoopId">
                        <div class="mb-3">
                            <label for="editCoopName" class="form-label">Nom de la Coopérative</label>
                            <input type="text" class="form-control" id="editCoopName" name="Cooperative_edit" required>
                        </div>
                        <div class="mb-3">
                            <label for="editCoopEmail" class="form-label">Email</label>
                            <input type="email" class="form-control" id="editCoopEmail" name="email_edit" required>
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

    <%-- Script JavaScript pour gérer le modal et les données --%>
    <script src="../bootstrap-5.3.2-dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            var editCoopModal = document.getElementById('editCoopModal');
            editCoopModal.addEventListener('show.bs.modal', function (event) {
                // Le bouton qui a déclenché le modal
                var button = event.relatedTarget;

                // Extraire les informations des attributs data-* du bouton
                var id = button.getAttribute('data-id');
                var name = button.getAttribute('data-name');
                var email = button.getAttribute('data-email');

                // Récupérer les éléments du formulaire à l'intérieur du modal
                var modalIdInput = editCoopModal.querySelector('#editCoopId');
                var modalNameInput = editCoopModal.querySelector('#editCoopName');
                var modalEmailInput = editCoopModal.querySelector('#editCoopEmail');

                // Remplir les champs du formulaire du modal avec les données récupérées
                modalIdInput.value = id;
                modalNameInput.value = name;
                modalEmailInput.value = email;
            });
        });
    </script>
</body>
</html>