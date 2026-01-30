import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/Account_Admin")
public class Account_Admin extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String DB_USER = "system";
    private static final String DB_PASS = "sedera27";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String nom_admin = req.getParameter("nom_admin");
        String pass_admin = req.getParameter("pass_admin");

        // Basic validation for empty fields
        if (nom_admin == null || pass_admin == null || nom_admin.isEmpty() || pass_admin.isEmpty()) {
            req.setAttribute("errorMessage", "Nom d'utilisateur ou mot de passe vide.");
            res.sendRedirect("PageAdmin/Admin.jsp");
            return;
        }

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            // Register the Oracle JDBC driver
            Class.forName("oracle.jdbc.driver.OracleDriver");

            // Establish the database connection
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // Hash the password before storing it
            String hashedPassword = BCrypt.hashpw(pass_admin, BCrypt.gensalt());

            // --- SQL INSERT statement for Oracle ---
            // Assuming your table 'adminpage' has columns 'nom_admin' and 'pass_admin'
            String insertSql = "INSERT INTO adminpage (nom_admin, pass_admin) VALUES (?, ?)";
            stmt = conn.prepareStatement(insertSql);

            // Set the parameters for the PreparedStatement
            stmt.setString(1, nom_admin);
            stmt.setString(2, hashedPassword);

            // Execute the INSERT statement
            int rowsAffected = stmt.executeUpdate();

            if (rowsAffected > 0) {
                // User insertion successful
                HttpSession session = req.getSession();
                session.setAttribute("nom_admin", nom_admin); // Set session attribute upon successful creation
                res.sendRedirect("PageAdmin/Admin.jsp?successMessage=Compte créé avec succès!");
            } else {
                // User insertion failed (e.g., no rows affected)
                req.setAttribute("errorMessage", "Échec de la création du compte.");
                res.sendRedirect("PageAdmin/secret.jsp");
            }

        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            throw new ServletException("Erreur de pilote JDBC Oracle : " + e.getMessage());
        } catch (SQLException e) {
            e.printStackTrace();
            // Handle specific SQL exceptions if needed, e.g., unique constraint violation
            // Error code 1 is for unique constraint violation in Oracle
            if (e.getErrorCode() == 1) {
                req.setAttribute("errorMessage", "Le nom d'utilisateur existe déjà. Veuillez en choisir un autre.");
                res.sendRedirect("PageAdmin/Admin.jsp");
            } else {
                throw new ServletException("Erreur de base de données : " + e.getMessage());
            }
        } finally {
            // Close resources in a finally block to ensure they are always closed
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}