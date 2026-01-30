<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.SQLException"%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Suppression Coopérative</title>
</head>
<body>
    <%
        // Récupération du paramètre 'listes_id'
        String idCoop = request.getParameter("listes_id"); // CORRIGÉ : 'listes_id' au lieu de 'listest_id'

        if (idCoop != null && !idCoop.isEmpty()) {
            int ident = -1;
            try {
                ident = Integer.parseInt(idCoop); // Conversion de l'ID en entier
            } catch (NumberFormatException e) {
                out.println("<p style='color: red;'>Erreur : L'ID de la coopérative n'est pas un nombre valide.</p>");
                e.printStackTrace();
                return; // Arrêter l'exécution si l'ID est invalide
            }

            Connection conn = null;
            PreparedStatement dstmt = null;

            try {
                // Chargement du pilote JDBC
                Class.forName("oracle.jdbc.driver.OracleDriver");
                // Connexion à la base de données
                conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "system", "sedera27");

                // Préparation de la requête de suppression sécurisée (PreparedStatement)
                String suppression = "DELETE FROM listes_cooperative WHERE listes_id =?";
                dstmt = conn.prepareStatement(suppression);
                dstmt.setInt(1, ident);

                // Exécution de la requête
                int rowsDelete = dstmt.executeUpdate();

                if (rowsDelete > 0) {
                    // Redirection en cas de succès
                    response.sendRedirect("../AddCoop.jsp?success=CooperativeDeleted");
                } else {
                    // Si aucune ligne n'a été affectée, l'ID n'a probablement pas été trouvé
                    out.println("<p style='color:red;'>Aucune suppression effectuée. L'ID pourrait ne pas exister.</p>");
                }
            } catch (SQLException e) {
                // Gestion des erreurs SQL
                out.println("<p style='color: red;'>Erreur de base de données : " + e.getMessage() + "</p>");
                e.printStackTrace();
            } catch (ClassNotFoundException e) {
                // Gestion de l'erreur si le pilote JDBC est introuvable
                out.println("<p style='color: red;'>Erreur : Pilote JDBC Oracle introuvable. " + e.getMessage() + "</p>");
                e.printStackTrace();
            } finally {
                // Fermeture sécurisée des ressources
                try { if (dstmt != null) dstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
                try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        } else {
            // Message si l'ID est manquant ou non valide
            out.println("<p style='color: orange;'>ID de coopérative manquant ou non valide pour la suppression.</p>");
        }
    %>
</body>
</html>