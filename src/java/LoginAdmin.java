import java.io.IOException;
import java.io.PrintWriter;
import java.sql.PreparedStatement;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.ResultSet;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/LoginAdmin")
public class LoginAdmin extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String DB_USER = "system";
    private static final String DB_PASS = "sedera27";
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String nom_admin = req.getParameter("nom_admin");
        String pass_admin = req.getParameter("pass_admin");
        
        // Input validation
        if (nom_admin == null || pass_admin == null || nom_admin.isEmpty() || pass_admin.isEmpty()) {
            req.setAttribute("errorMessage", "Veuillez saisir un nom d'utilisateur et un mot de passe.");
            RequestDispatcher rd = req.getRequestDispatcher("PageAdmin/Admin.jsp");
            rd.forward(req, res);
            return;
        }
        
        // Load Oracle JDBC Driver
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
        } catch (ClassNotFoundException e) {
            // Log the exception for debugging purposes
            System.err.println("Driver Oracle introuvable: " + e.getMessage());
            throw new ServletException("Erreur de configuration: Driver Oracle introuvable.", e);
        }

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            String sql = "SELECT id_admin, pass_admin FROM adminpage WHERE nom_admin = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, nom_admin);
            rs = stmt.executeQuery();

            if (rs.next()) {
                // Retrieve the hashed password and admin ID from the database
                String storedHash = rs.getString("pass_admin"); // Make sure this column name is correct
                String adminId = rs.getString("id_admin");     // Make sure this column name is correct
                
                // Print the stored hash for debugging (remove in production)
                System.out.println("Stored Hash from DB: " + storedHash);

                // Use BCrypt.checkpw to securely compare the provided password with the stored hash
                if (BCrypt.checkpw(pass_admin, storedHash)) {
                    // Authentication successful
                    HttpSession session = req.getSession();
                    session.setAttribute("id_admin", adminId);     // Store admin ID in session
                    session.setAttribute("nom_admin", nom_admin); // Store admin name in session
                    System.out.println("Admin " + nom_admin + " logged in successfully."); // Log successful login
                    res.sendRedirect("PageAdmin/AdminAccueil.jsp");
                } else {
                    // Incorrect password
                    req.setAttribute("errorMessage", "Mot de passe invalide !");
                    RequestDispatcher rd = req.getRequestDispatcher("PageAdmin/Admin.jsp");
                    rd.forward(req, res);
                }
            } else {
                // Admin user not found
                req.setAttribute("errorMessage", "Nom d'utilisateur inconnu !");
                RequestDispatcher rd = req.getRequestDispatcher("PageAdmin/Admin.jsp");
                rd.forward(req, res);
            }
        } catch (SQLException e) {
            // Log the exception for debugging
            System.err.println("Erreur de base de données lors de l'authentification: " + e.getMessage());
            throw new ServletException("Erreur de base de données: Impossible de se connecter ou d'authentifier.", e);
        } finally {
            // Close resources in a finally block to ensure they are released
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                System.err.println("Erreur lors de la fermeture des ressources de la base de données: " + e.getMessage());
            }
        }
    }
}