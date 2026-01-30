import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.sql.Date;       // Pour DATE_DEPART
import java.sql.Timestamp;  // Pour HEURE_DEPART

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateReservation")
public class UpdateReservation extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String clients_name_str = request.getParameter("nom_clients");
        String Cooperative_str = request.getParameter("Cooperative");
        String point_depart_str = request.getParameter("point_depart");
        String point_arriver_str = request.getParameter("point_arriver");
        String date_res_str = request.getParameter("date_depart");
        String heure_res_str = request.getParameter("heure_depart");
        String Num_place_str = request.getParameter("Num_place"); // Garder comme String
        String id_client_str = request.getParameter("user_id");
        String id_res_str = request.getParameter("id_res");

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            // --- Étape 1: Validation des paramètres ---
            if (clients_name_str == null || clients_name_str.trim().isEmpty() ||
                Cooperative_str == null || Cooperative_str.trim().isEmpty() ||
                point_depart_str == null || point_depart_str.trim().isEmpty() ||
                point_arriver_str == null || point_arriver_str.trim().isEmpty() ||
                date_res_str == null || date_res_str.trim().isEmpty() ||
                heure_res_str == null || heure_res_str.trim().isEmpty() ||
                Num_place_str == null || Num_place_str.trim().isEmpty() ||
                id_client_str == null || id_client_str.trim().isEmpty() ||
                id_res_str == null || id_res_str.trim().isEmpty()) {

                response.sendRedirect(request.getContextPath() + "/PageAdmin/Modif_suppr/EditRes.jsp?Erreur=parametres_manquants");
                return;
            }

            // --- Étape 2: Conversion des types (robustesse et conformité à la BDD) ---

            // id_client est NUMBER
            int id_client = Integer.parseInt(id_client_str.trim());
            // id_res est NUMBER (clé primaire)
            int id_res = Integer.parseInt(id_res_str.trim());

            // DATE_DEPART est DATE
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd"); // Format de l'input type="date"
            java.util.Date parsedDate = dateFormat.parse(date_res_str.trim());
            Date sqlDate = new Date(parsedDate.getTime()); // Convertir en java.sql.Date

            // HEURE_DEPART est TIMESTAMP (6)
            // L'input type="time" renvoie généralement "HH:MM"
            SimpleDateFormat timeFormat = new SimpleDateFormat("HH:mm");
            java.util.Date parsedTime = timeFormat.parse(heure_res_str.trim());
            // Pour un TIMESTAMP, il est préférable de combiner la date et l'heure en un seul Timestamp
            // Si HEURE_DEPART est juste pour l'heure, un TIMESTAMP prendra aussi la date par défaut (01-JAN-1970).
            // Si vous voulez que la colonne HEURE_DEPART ait la date de DATE_DEPART,
            // vous devrez ajuster pour inclure l'année, mois, jour.
            // Pour l'instant, je vais créer un Timestamp basé sur l'heure, avec la date par défaut (1970-01-01).
            // Si vous voulez que HEURE_DEPART ait la même date que DATE_DEPART mais une heure spécifique,
            // il faudrait combiner les deux (voir commentaire plus bas si nécessaire).
            Timestamp sqlTime = new Timestamp(parsedTime.getTime());


            // --- Étape 3: Établir la connexion à la base de données ---
            conn = DBConnection.connexion();

            if (conn == null) {
                response.sendRedirect(request.getContextPath() + "/PageAdmin/Modif_suppr/EditRes.jsp?Erreur=connexion_echouee");
                return;
            }

            // --- Étape 4: Préparer la requête SQL de mise à jour ---
            String modif = "UPDATE Listes_reservation SET nom_clients = ?, Cooperative = ?, "
                         + "point_depart = ?, point_arriver = ?, date_depart = ?, heure_depart = ?, "
                         + "Num_place = ?, user_id = ? WHERE id_res = ?";
            stmt = conn.prepareStatement(modif);

            // --- Étape 5: Lier les valeurs aux paramètres de la requête ---
            stmt.setString(1, clients_name_str.trim());
            stmt.setString(2, Cooperative_str.trim());
            stmt.setString(3, point_depart_str.trim());
            stmt.setString(4, point_arriver_str.trim());
            stmt.setDate(5, sqlDate);         // Pour DATE_DEPART (type DATE)
            stmt.setTimestamp(6, sqlTime);    // Pour HEURE_DEPART (type TIMESTAMP)
            stmt.setString(7, Num_place_str.trim()); // Pour NUM_PLACE (type VARCHAR2)
            stmt.setInt(8, id_client);        // Pour USER_ID (type NUMBER)
            stmt.setInt(9, id_res);           // Pour ID_RES (clause WHERE)

            // --- Étape 6: Exécuter la mise à jour ---
            int rowsUpdate = stmt.executeUpdate();

            // --- Étape 7: Gérer le résultat de la mise à jour ---
            if (rowsUpdate > 0) {
                response.sendRedirect(request.getContextPath() + "/PageAdmin/ReservationRecent.jsp?Mise_a_jour_effectuee=true");
            } else {
                response.sendRedirect(request.getContextPath() + "/PageAdmin/Modif_suppr/EditRes.jsp?Erreur=non_trouve");
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/PageAdmin/Modif_suppr/EditRes.jsp?Erreur=format_nombre_invalide");
        } catch (ParseException e) {
            e.printStackTrace();
            // L'erreur ORA-01861 devrait maintenant être transformée en ParseException si les formats ne collent pas
            response.sendRedirect(request.getContextPath() + "/PageAdmin/Modif_suppr/EditRes.jsp?Erreur=format_date_heure_invalide&detail=" + e.getMessage());
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/PageAdmin/Modif_suppr/EditRes.jsp?Erreur=sql_exception&detail=" + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/PageAdmin/Modif_suppr/EditRes.jsp?Erreur=exception_generale&detail=" + e.getMessage());
        } finally {
            // --- Étape 8: Fermer les ressources ---
            if (stmt != null) {
                try {
                    stmt.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}