import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateClients")
public class UpdateClients extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    // Récupération des paramètres depuis le formulaire
            String name = request.getParameter("name");
            String user_name = request.getParameter("user_name");
            String categorie = request.getParameter("categorie");
            String user_mobile = request.getParameter("user_mobile");
            String user_id = request.getParameter("user_id");

            Connection conn = null;

        if (name != null && user_name != null && categorie != null && user_mobile != null ) {
            try {
          
               conn = DBConnection.connexion();
                String modif = "UPDATE Clients SET name = ?, user_name = ?, categorie = ?, user_mobile = ? WHERE user_id = ?";
                PreparedStatement stmt = conn.prepareStatement(modif);

                stmt.setString(1, name);
                stmt.setString(2, user_name);
                stmt.setString(3, categorie);
                stmt.setString(4, user_mobile);
                stmt.setString(5, user_id); // 

                int rowsUpdate = stmt.executeUpdate();

                if (rowsUpdate > 0) {
                    response.sendRedirect("PageAdmin/listesClient.jsp?Mise a jour effectuee");
                } else {
                    response.sendRedirect("PageAdmin/Modif_suppr/Edit.jsp?Erreur=modif");
                }

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("PageAdmin/Modif_suppr/Edit.jsp?Erreur=exception");
            } finally {
                try {
                    if (conn != null) conn.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        } else {
            response.sendRedirect("PageAdmin/Modif_suppr/Edit.jsp?Erreur=parametres_manquants");
        }
        
    }
}
