<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.SQLException"%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Mise à jour Coopérative</title>
</head>
<body>
    <%
        // Récupérer les paramètres du formulaire de modification (via le modal)
        String idCoopStr = request.getParameter("listes_id_edit");
        String newCoopName = request.getParameter("Cooperative_edit");
        String newCoopEmail = request.getParameter("email_edit");

        // Valider que tous les champs nécessaires sont présents
        if (idCoopStr != null && !idCoopStr.isEmpty() &&
            newCoopName != null && !newCoopName.isEmpty() &&
            newCoopEmail != null && !newCoopEmail.isEmpty()) {

            int idCoop = -1;
            try {
                idCoop = Integer.parseInt(idCoopStr); // Convertir l'ID en entier
            } catch (NumberFormatException e) {
                out.println("<p style='color: red;'>Erreur : L'ID de la coopérative n'est pas un nombre valide.</p>");
                e.printStackTrace();
                return; // Arrêter l'exécution si l'ID est invalide
            }

            Connection conn = null;
            PreparedStatement pstmt = null;

            try {
                // Chargement du pilote JDBC Oracle
                Class.forName("oracle.jdbc.driver.OracleDriver");
                // Connexion à la base de données
                conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "system", "sedera27");

                // Requête SQL pour la mise à jour (PreparedStatement pour la sécurité)
                String updateSql = "UPDATE listes_cooperative SET Cooperative = ?, email = ? WHERE listes_id = ?";
                pstmt = conn.prepareStatement(updateSql);
                pstmt.setString(1, newCoopName);
                pstmt.setString(2, newCoopEmail);
                pstmt.setInt(3, idCoop);

                // Exécution de la requête de mise à jour
                int rowsAffected = pstmt.executeUpdate();

                if (rowsAffected > 0) {
                    // Redirection vers la page d'affichage avec un message de succès
                    response.sendRedirect("../AddCoop.jsp?success=CooperativeUpdated");
                } else {
                    // Si aucune ligne n'est affectée, l'ID n'a pas été trouvé ou les données étaient identiques
                    out.println("<p style='color: red;'>Aucune coopérative mise à jour. L'ID pourrait ne pas exister ou les données n'ont pas changé.</p>");
                }

            } catch (SQLException e) {
                // Gérer les erreurs SQL
                out.println("<p style='color: red;'>Erreur de base de données : " + e.getMessage() + "</p>");
                e.printStackTrace();
            } catch (ClassNotFoundException e) {
                // Gérer l'erreur si le pilote JDBC est introuvable
                out.println("<p style='color: red;'>Erreur : Pilote JDBC Oracle introuvable. " + e.getMessage() + "</p>");
                e.printStackTrace();
            } finally {
                // Fermeture sécurisée des ressources
                try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
                try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        } else {
            // Message si des paramètres sont manquants ou non valides
            out.println("<p style='color: red;'>Erreur : Tous les champs de modification sont obligatoires ou des données sont manquantes.</p>");
        }
    %>
</body>
</html>