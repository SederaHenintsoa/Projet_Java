import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.annotation.WebServlet;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/Registration")
public class Registration extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {

        // Encodage des caractères
        req.setCharacterEncoding("UTF-8");

        String name = req.getParameter("name");
        String user_name = req.getParameter("user_name");
        String user_pass = req.getParameter("user_pass");
        String categorie = req.getParameter("option");
        String user_mobile = req.getParameter("user_mobile");

        // Cryptage du mot de passe avec BCrypt
        String hashedPassword = BCrypt.hashpw(user_pass, BCrypt.gensalt());

        try {
            // Chargement du driver Oracle (doit être AVANT la connexion)
            Class.forName("oracle.jdbc.driver.OracleDriver");

            try (
                Connection conn = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:XE", "system", "sedera27");
                PreparedStatement stmt = conn.prepareStatement(
                    "INSERT INTO clients(name, user_name, user_pass, categorie, user_mobile) VALUES (?, ?, ?, ?, ?)")
            ) {
                // Remplissage des paramètres SQL
                stmt.setString(1, name);
                stmt.setString(2, user_name);
                stmt.setString(3, hashedPassword); // Stocke le hash
                stmt.setString(4, categorie);
                stmt.setString(5, user_mobile);

                int rowsInserted = stmt.executeUpdate();
                if (rowsInserted > 0) {
                    res.sendRedirect("MenuPage/login.jsp?success=Compte créé avec succès !");
                } else {
                    res.sendRedirect("signup.jsp?error=Erreur lors de la création du compte.");
                }
            }
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            res.sendRedirect("signup.jsp?error=Pilote Oracle introuvable.");
        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("signup.jsp?error=Erreur technique lors de l'inscription."+e.getMessage());
        }
    }
}
