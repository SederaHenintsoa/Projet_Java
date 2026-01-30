import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.text.ParseException; // Ajouté pour les exceptions d'analyse de date/heure
import java.text.SimpleDateFormat; // Ajouté pour le formatage de date/heure
import java.util.Calendar; // Ajouté pour gérer les composants de date et d'heure
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.sql.Date;
import java.sql.Timestamp;

@WebServlet("/Reservation")
public class Reservation extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
            String clients_name = request.getParameter("nom_clients");
            String Cooperative = request.getParameter("Cooperative");
            String point_depart = request.getParameter("point_depart"); 
            String point_arriver = request.getParameter("point_arriver");
            String date_res = request.getParameter("date_depart"); // La chaîne de date du formulaire
            String heure_res = request.getParameter("heure_depart"); // La chaîne d'heure du formulaire
            String Num_place = request.getParameter("Num_place");
            String id_client = request.getParameter("user_id");
            Connection conn = null;
            
        try{
            conn = DBConnection.connexion(); 
            
            // --- Prépare la date pour la colonne 'date_depart' (format attendu "YYYY-MM-DD") ---
            java.sql.Date sqlDateDepart = null;
            if (date_res != null && !date_res.isEmpty()) {
                SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
                java.util.Date parsedDate = dateFormat.parse(date_res);
                sqlDateDepart = new java.sql.Date(parsedDate.getTime());
            }
            
            java.sql.Timestamp sqlHeureDepart = null;
            if (heure_res != null && !heure_res.isEmpty()) {
                SimpleDateFormat timeFormat = new SimpleDateFormat("HH:mm"); // Format attendu "HH:MM" (ex: "14:30")
                
                // Obtient une instance de Calendar initialisée à la date/heure actuelle
                Calendar cal = Calendar.getInstance();
                
                // Analyse la chaîne d'heure
                java.util.Date parsedTime = timeFormat.parse(heure_res);
                
                // Définit l'heure et la minute à partir de l'heure analysée dans le Calendar
                cal.set(Calendar.HOUR_OF_DAY, parsedTime.getHours()); // Utilise getHours() (déprécié, mais simple pour HH:MM)
                cal.set(Calendar.MINUTE, parsedTime.getMinutes());
                cal.set(Calendar.SECOND, 0);      // Efface les secondes
                cal.set(Calendar.MILLISECOND, 0); // Efface les millisecondes
                
                sqlHeureDepart = new java.sql.Timestamp(cal.getTimeInMillis()); // Convertit en SQL Timestamp
            }
//             Integer place = null; // Utilisez Integer pour permettre la valeur null
//             if (Num_place != null && !Num_place.isEmpty()) {
//                try {
//                    place = Integer.parseInt(Num_place); // Convertit la chaîne en entier
//                } catch (NumberFormatException e) {
//                    // Gérer l'erreur si Num_place n'est pas un nombre valide
//                    response.getWriter().println("Erreur : Le numéro de place n'est pas valide. Veuillez entrer un nombre.");
//                    return; // Arrête l'exécution de la servlet
//                }
//            }
//             
//            Integer user_id = null; // Utilisé pour stocker l'ID converti
//            if (id_client != null && !id_client.isEmpty()) {
//                try {
//                    user_id = Integer.parseInt(id_client); // Convertit la chaîne en entier
//                } catch (NumberFormatException e) {
//                    // Gérer l'erreur si user_id n'est pas un nombre valide
//                    response.getWriter().println("Erreur : L'ID utilisateur n'est pas valide. Veuillez entrer un nombre.");
//                    return; // Arrête l'exécution de la servlet
//                }
//            }
            String insert_res = "INSERT INTO listes_reservation(nom_clients, Cooperative, point_depart, point_arriver, date_depart, heure_depart, Num_place, user_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement stmt = conn.prepareStatement(insert_res);
            
            stmt.setString(1, clients_name);
            stmt.setString(2, Cooperative);
            stmt.setString(3, point_depart); 
            stmt.setString(4, point_arriver);
            stmt.setDate(5, sqlDateDepart);     
            stmt.setTimestamp(6, sqlHeureDepart);
            stmt.setString(7, Num_place); 
            stmt.setString(8, id_client);
            
            int rowsInserted = stmt.executeUpdate();
            
            if(rowsInserted > 0){
                response.sendRedirect("MenuPage/Resultat.jsp?reservation=Effectuer");
            } else {
                 response.getWriter().println("Erreur : Aucune ligne insérée.");
            }
            stmt.close();
        } catch(SQLException e){
            response.getWriter().println("Erreur de base de données lors de l'insertion : " + e.getMessage());
        } catch(ClassNotFoundException e){
            response.getWriter().println("Erreur : Le pilote JDBC Oracle est introuvable.");
        } catch(ParseException e){
            response.getWriter().println("Erreur de format de date ou d'heure : " + e.getMessage() + ". Veuillez vérifier que la date est au format AAAA-MM-JJ et l'heure au format HH:MM.");
        } catch(IOException e){ // Capture toute autre exception inattendue
            response.getWriter().println("Une erreur inattendue est survenue : " + e.getMessage());
        } finally {
            // Ferme toujours la connexion dans un bloc finally pour s'assurer qu'elle est libérée
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    System.err.println("Erreur lors de la fermeture de la connexion : " + e.getMessage());
                }
            }
        }
    }
}